import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';

import 'pages/global_key_demo.dart' as global_key;
import 'pages/key_case_demo.dart' as key_case;

/// 模块 06: Widget Key 与源码分析 (原 _06_source_P15)
class WidgetKeysEntryPage extends StatelessWidget {
  const WidgetKeysEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: 'Key 与 Element 复用机制',
      moduleSubtitle: 'P15',
      items: [
        DemoItem(
          title: 'ValueKey 案例解析',
          subtitle: '无 key 与有 key 的 Element 复用 diff 行为对比',
          builder: (_) => const key_case.MyApp(),
        ),
        DemoItem(
          title: 'GlobalKey 的使用',
          subtitle: '跨 Widget 直接访问 State 信息',
          builder: (_) => const global_key.MyApp(),
        ),
      ],
    );
  }
}
