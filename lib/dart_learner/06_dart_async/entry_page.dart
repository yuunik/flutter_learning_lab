import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/console_runner.dart';
import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';
import 'package:flutter_learning_lab/dart_learner/06_dart_async/dio_request_demo.dart';
import 'package:flutter_learning_lab/dart_learner/06_dart_async/isolate_compute_demo.dart';
import 'package:flutter_learning_lab/dart_learner/shared/dart_console_page.dart';

import 'await_async_practice.dart' as await_practice;
import 'await_async_usage.dart' as await_usage;
import 'future_basics.dart' as future_basics;
import 'future_chaining.dart' as chaining;
import 'future_other_apis.dart' as other_apis;
import 'isolate_communication.dart' as isolate_comm;
import 'isolate_spawn.dart' as isolate_spawn;

/// 模块 06: Dart 异步操作 (原 06_Dart中异步操作_P12)
class DartAsyncEntryPage extends StatelessWidget {
  const DartAsyncEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: 'Dart 异步操作',
      moduleSubtitle: 'P12',
      items: [
        DemoItem(
          title: '对 Future 的认识',
          subtitle: '同步阻塞 vs 异步调度 (含 sleep, 运行时会短暂卡顿)',
          builder: (_) => DartConsolePage(
            title: '对 Future 的认识',
            allowRerun: false,
            run: () async =>
                ConsoleRunner.runAsync(() => future_basics.main(const [])),
          ),
        ),
        DemoItem(
          title: 'Future 的链式调用',
          subtitle: 'then/catchError/whenComplete (含 sleep)',
          builder: (_) => DartConsolePage(
            title: 'Future 的链式调用',
            allowRerun: false,
            run: () async =>
                ConsoleRunner.runAsync(() => chaining.main(const [])),
          ),
        ),
        DemoItem(
          title: 'Future 的其他 API',
          subtitle: 'value / error / delayed / kDebugMode',
          builder: (_) => DartConsolePage(
            title: 'Future 的其他 API',
            run: () async =>
                ConsoleRunner.runAsync(() => other_apis.main(const [])),
          ),
        ),
        DemoItem(
          title: 'await async 的使用',
          subtitle: '用同步写法处理异步逻辑',
          builder: (_) => DartConsolePage(
            title: 'await async 的使用',
            run: () async =>
                ConsoleRunner.runAsync(() => await_usage.main(const [])),
          ),
        ),
        DemoItem(
          title: 'await async 的练习',
          subtitle: '多个异步任务的顺序执行',
          builder: (_) => DartConsolePage(
            title: 'await async 的练习',
            run: () async =>
                ConsoleRunner.runAsync(() => await_practice.main(const [])),
          ),
        ),
        DemoItem(
          title: '创建 Isolate',
          subtitle: 'Isolate.spawn (子 isolate 的 print 直达控制台)',
          builder: (_) => DartConsolePage(
            title: '创建 Isolate',
            run: () async =>
                ConsoleRunner.runAsync(() => isolate_spawn.main(const [])),
          ),
        ),
        DemoItem(
          title: 'Isolate 之间的通信',
          subtitle: 'SendPort / ReceivePort 消息传递',
          builder: (_) => DartConsolePage(
            title: 'Isolate 之间的通信',
            run: () async =>
                ConsoleRunner.runAsync(() => isolate_comm.main(const [])),
          ),
        ),
        DemoItem(
          title: 'Isolate 与 Compute',
          subtitle: 'compute 后台计算 + UI 展示 (Flutter 页面)',
          builder: (_) => const IsolateComputeDemoPage(),
        ),
        DemoItem(
          title: '封装 DIO 网络请求',
          subtitle: 'compute + Dio 封装的真实请求演示',
          builder: (_) => const DioRequestDemoPage(),
        ),
      ],
    );
  }
}
