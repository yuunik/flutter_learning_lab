import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';

import 'pages/custom_scroll_view_demo.dart' as custom_scroll;
import 'pages/grid_view_demo.dart' as grid_view;
import 'pages/list_view_demo.dart' as list_view;
import 'pages/notification_listener_demo.dart' as notification;
import 'pages/scroll_controller_demo.dart' as scroll_controller;

/// 模块 05: 滚动 Widget (原 _05_scroll_widgets_P11)
class ScrollWidgetsEntryPage extends StatelessWidget {
  const ScrollWidgetsEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: '滚动 Widget: ListView/GridView/Sliver',
      moduleSubtitle: 'P11',
      items: [
        DemoItem(
          title: 'ListView',
          subtitle: '默认构造 / builder / separated 三种方式与性能差异',
          builder: (_) => const list_view.ListViewDemoPage(),
        ),
        DemoItem(
          title: 'GridView',
          subtitle: 'builder / extent / count 与 SliverGridDelegate',
          builder: (_) => const grid_view.GridViewDemoPage(),
        ),
        DemoItem(
          title: 'CustomScrollView',
          subtitle: 'SliverAppBar + SliverGrid + SliverList 组合滚动',
          builder: (_) => const custom_scroll.CustomScrollViewDemoPage(),
        ),
        DemoItem(
          title: 'ScrollController',
          subtitle: '初始 offset、滚动监听、animateTo 回顶',
          builder: (_) => const scroll_controller.ScrollControllerDemoPage(),
        ),
        DemoItem(
          title: 'NotificationListener',
          subtitle: '监听滚动开始/更新/结束通知',
          builder: (_) => const notification.NotificationListenerDemoPage(),
        ),
      ],
    );
  }
}
