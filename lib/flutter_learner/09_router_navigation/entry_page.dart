import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';

import 'pages/route_named_demo.dart' as route_named;
import 'pages/route_normal_demo.dart' as route_normal;

/// 模块 09: 路由导航 (原 _09_router_P17)
class RouterNavigationEntryPage extends StatelessWidget {
  const RouterNavigationEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: '路由导航: Route 与 Navigator',
      moduleSubtitle: 'P17',
      items: [
        DemoItem(
          title: '普通路由跳转',
          subtitle: 'MaterialPageRoute 直构 + push 接收返回值',
          builder: (_) => const route_normal.MyApp(),
        ),
        DemoItem(
          title: '命名路由跳转',
          subtitle: 'routes 表 / onGenerateRoute 传参 / onUnknownRoute 兜底',
          builder: (_) => const route_named.RouteNamedDemoPage(),
        ),
      ],
    );
  }
}
