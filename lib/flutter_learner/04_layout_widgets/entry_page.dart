import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';

import 'pages/icon_image_button_extension.dart' as icon_ext;
import 'pages/single_child_layout_demo.dart' as single_child;
import 'pages/stack_layout_demo.dart' as stack;
import 'pages/text_field_demo.dart' as text_field;

/// 模块 04: 布局 Widget (原 _04_layout_widgets_P8_P10)
class LayoutWidgetsEntryPage extends StatelessWidget {
  const LayoutWidgetsEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: '布局 Widget: 输入/单子/Stack/Flex',
      moduleSubtitle: 'P8-P10',
      items: [
        DemoItem(
          title: 'TextField 输入框',
          subtitle: 'controller / decoration / 表单提交',
          builder: (_) => const text_field.TextFieldDemoPage(),
        ),
        DemoItem(
          title: '单子布局 Widget',
          subtitle: 'Container 装饰 / Padding / Align',
          builder: (_) => const single_child.SingleChildLayoutDemoPage(),
        ),
        DemoItem(
          title: 'Stack 绝对定位布局',
          subtitle: 'Stack + Positioned 叠放与交互',
          builder: (_) => const stack.StackLayoutDemoPage(),
        ),
        DemoItem(
          title: 'Icon / Image / Button 扩展',
          subtitle: '字体图标 / FadeInImage / ButtonTheme',
          builder: (_) => const icon_ext.IconImageButtonExtensionPage(),
        ),
      ],
    );
  }
}
