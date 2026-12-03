import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/console_runner.dart';

/// Dart 控制台示例通用展示页。
///
/// 进入页面时通过 [ConsoleRunner] 执行示例函数一次并缓存输出,
/// 以等宽字体展示 print 结果, 支持手动重新运行。
/// 传入 [isConsoleRunnable] 为 false 的示例 (Flutter 形态) 不走本页。
class DartConsolePage extends StatefulWidget {
  /// 页面标题 (AppBar)。
  final String title;

  /// 运行示例并返回捕获的输出文本 (统一走异步签名, 同步示例直接返回)。
  final Future<String> Function() run;

  /// 是否显示重新运行按钮 (含阻塞 UI 的 sleep 示例建议关闭)。
  final bool allowRerun;

  const DartConsolePage({
    super.key,
    required this.title,
    required this.run,
    this.allowRerun = true,
  });

  @override
  State<DartConsolePage> createState() => _DartConsolePageState();
}

class _DartConsolePageState extends State<DartConsolePage> {
  String? _output;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _execute();
  }

  Future<void> _execute() async {
    setState(() => _running = true);
    try {
      final output = await widget.run();
      if (!mounted) return;
      setState(() {
        _output = output;
        _running = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _output = '⚠️ 示例执行出错: $error';
        _running = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(widget.title), centerTitle: true),
      floatingActionButton: widget.allowRerun && !_running
          ? FloatingActionButton(
              onPressed: _execute,
              child: const Icon(Icons.refresh),
            )
          : null,
      body: _running
          ? const Center(child: CircularProgressIndicator())
          : _output == null
          ? const Center(child: Text('暂无输出'))
          : Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.brightness == Brightness.dark
                    ? const Color(0xFF1E1E1E)
                    : const Color(0xFFF6F8FA),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: theme.dividerColor),
              ),
              child: SingleChildScrollView(
                child: Text(
                  _output!,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 13.5,
                    height: 1.5,
                    color: theme.brightness == Brightness.dark
                        ? const Color(0xFFD4D4D4)
                        : const Color(0xFF24292E),
                  ),
                ),
              ),
            ),
    );
  }
}
