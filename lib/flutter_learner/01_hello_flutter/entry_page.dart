import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';

import 'pages/agreement_v1_broken.dart' as agreement_v1;
import 'pages/agreement_v2.dart' as agreement_v2;
import 'pages/hello_world_v1.dart' as hello_v1;
import 'pages/hello_world_v2.dart' as hello_v2;

/// 模块 01: Hello Flutter (原 _01_hello_flutter_P4)
///
/// Flutter 应用基础结构、runApp、StatelessWidget/StatefulWidget 入门。
class HelloFlutterEntryPage extends StatelessWidget {
  const HelloFlutterEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: 'Hello Flutter',
      moduleSubtitle: 'P4',
      items: [
        DemoItem(
          title: 'Hello World 版本 01 (内联写法)',
          subtitle: 'runApp + MaterialApp + Scaffold 最小结构',
          builder: (_) => const hello_v1.HelloWorldV1Page(),
        ),
        DemoItem(
          title: 'Hello World 版本 02 (组件化拆分)',
          subtitle: '把 UI 拆分为 Widget 类',
          builder: (_) => const hello_v2.HelloWorldPage(),
        ),
        DemoItem(
          title: '同意协议 版本 01 (错误示范)',
          subtitle: 'StatelessWidget 中定义可变状态的错误案例',
          builder: (_) => const agreement_v1.AgreementBrokenPage(),
        ),
        DemoItem(
          title: '同意协议 版本 02 (正确示范)',
          subtitle: 'StatefulWidget + setState 管理状态',
          lesson: 'P5',
          builder: (_) => const agreement_v2.AgreementPage(),
        ),
      ],
    );
  }
}
