import 'dart:async';

/// 控制台输出捕获运行器。
///
/// 用于把 dart_learner 中 `main() + print` 风格的控制台示例包装为 UI 页面:
/// 在自定义 [Zone] 中执行示例函数, 拦截 `print` 调用并按行收集输出,
/// 页面随后把输出展示出来 (替代终端)。
class ConsoleRunner {
  ConsoleRunner._();

  /// 运行 [demoFn] 并捕获其所有 print 输出。
  ///
  /// 返回按行拼接的输出文本; 示例抛出异常时返回错误说明而非让页面崩溃。
  /// 示例函数应是同步纯函数; 若示例内部含 await, 仅捕获首个事件循环
  /// 结束前的输出, 建议只包装同步示例。
  static String run(void Function() demoFn) {
    final buffer = StringBuffer();
    final spec = _captureSpec(buffer);
    runZoned(demoFn, zoneSpecification: spec);
    final output = buffer.toString().trimRight();
    return output.isEmpty ? '(示例无输出)' : output;
  }

  /// 运行异步示例 (async main / 含 await 的示例) 并捕获输出。
  ///
  /// 等待 [demoFn] 的 Future 完成后再额外等待 [drainWindow],
  /// 以收集即发即弃 (fire-and-forget) 回调中的 print 输出。
  /// 子 Isolate 中的 print 无法被 Zone 捕获 (输出直达真实控制台)。
  static Future<String> runAsync(
    Future<void> Function() demoFn, {
    Duration drainWindow = const Duration(milliseconds: 200),
  }) async {
    final buffer = StringBuffer();
    final spec = _captureSpec(buffer);
    await runZoned(() async {
      try {
        await demoFn();
      } catch (error) {
        buffer.writeln('⚠️ 示例执行出错: $error');
      }
    }, zoneSpecification: spec);
    // 等待 fire-and-forget 回调输出 (如网络请求 then(print))。
    await Future.delayed(drainWindow);
    final output = buffer.toString().trimRight();
    return output.isEmpty ? '(示例无输出)' : output;
  }

  static ZoneSpecification _captureSpec(StringBuffer buffer) {
    return ZoneSpecification(
      print: (self, parent, zone, line) {
        buffer.writeln(line);
        // 同步透传到控制台, 便于开发期在 IDE 中同时查看。
        parent.print(zone, line);
      },
      handleUncaughtError: (self, parent, zone, error, stackTrace) {
        buffer.writeln('⚠️ 示例执行出错: $error');
        parent.print(zone, '示例执行出错: $error\n$stackTrace');
      },
    );
  }
}
