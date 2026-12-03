import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';

import 'pages/stateful_widget_demo.dart' as stateful;
import 'pages/stateless_widget_demo.dart' as stateless;

/// 模块 02: StatelessWidget 与 StatefulWidget (原 _02_stateless_stateful_widget_P5)
class WidgetBasicsEntryPage extends StatelessWidget {
  const WidgetBasicsEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: 'Widget 基础: 有状态与无状态',
      moduleSubtitle: 'P5',
      items: [
        DemoItem(
          title: 'StatelessWidget 综合案例',
          subtitle: '商品列表: 纯展示 Widget + 参数传递',
          builder: (_) => const stateless.StatelessWidgetDemoPage(),
        ),
        DemoItem(
          title: 'StatefulWidget 综合使用',
          subtitle: '计数器: setState 与 widget.msg 的使用',
          builder: (_) => const stateful.StatefulWidgetDemoPage(),
        ),
      ],
    );
  }
}
