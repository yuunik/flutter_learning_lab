import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';

import 'pages/button_widget_demo.dart' as button;
import 'pages/image_widget_demo.dart' as image;
import 'pages/lifecycle_demo.dart' as lifecycle;
import 'pages/text_widget_demo.dart' as text;

/// 模块 03: 基础 Widget (原 _03_basic_widgets_P6)
class BasicWidgetsEntryPage extends StatelessWidget {
  const BasicWidgetsEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: '基础 Widget: 生命周期/文本/按钮/图片',
      moduleSubtitle: 'P6',
      items: [
        DemoItem(
          title: 'StatefulWidget 生命周期细节',
          subtitle: 'constructor → createState → initState → build → dispose',
          builder: (_) => const lifecycle.LifecycleDemoPage(),
        ),
        DemoItem(
          title: '文本 Widget',
          subtitle: 'Text 与 Text.rich 富文本混排',
          builder: (_) => const text.TextWidgetDemoPage(),
        ),
        DemoItem(
          title: '按钮 Widget',
          subtitle: 'ElevatedButton / TextButton / OutlinedButton / 自定义',
          builder: (_) => const button.ButtonWidgetDemoPage(),
        ),
        DemoItem(
          title: '图片 Widget',
          subtitle: 'Image.asset 与 NetworkImage 属性调优',
          builder: (_) => const image.ImageWidgetDemoPage(),
        ),
      ],
    );
  }
}
