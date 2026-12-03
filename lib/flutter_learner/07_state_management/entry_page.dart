import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';

import 'pages/inherited_widget_demo.dart' as inherited;
import 'pages/provider_advance_demo.dart' as provider_advance;
import 'pages/provider_basic_demo.dart' as provider_basic;

/// 模块 07: 状态管理 (原 _07_state_P16)
class StateManagementEntryPage extends StatelessWidget {
  const StateManagementEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: '状态管理: InheritedWidget 与 Provider',
      moduleSubtitle: 'P16',
      items: [
        DemoItem(
          title: 'InheritedWidget 的使用',
          subtitle:
              'of(context) 共享数据 / updateShouldNotify / didChangeDependencies',
          builder: (_) => const inherited.MyApp(),
        ),
        DemoItem(
          title: 'Provider 基础用法',
          subtitle: 'ChangeNotifierProvider + Provider.of / Consumer / Selector',
          builder: (_) => const provider_basic.ProviderBasicDemoPage(),
        ),
        DemoItem(
          title: 'Provider 进阶用法',
          subtitle: 'MultiProvider + Consumer2 多 ViewModel 组合',
          builder: (_) => const provider_advance.ProviderAdvanceDemoPage(),
        ),
      ],
    );
  }
}
