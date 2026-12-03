import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/console_runner.dart';
import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';
import 'package:flutter_learning_lab/dart_learner/shared/dart_console_page.dart';

import 'assignment_operators.dart' as assignment;
import 'cascade_operators.dart' as cascade;
import 'for_loops.dart' as for_loops;

/// 模块 03: Dart 特殊运算符 (原 03_Dart特殊运算符_P2)
class DartOperatorsEntryPage extends StatelessWidget {
  const DartOperatorsEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: 'Dart 特殊运算符',
      moduleSubtitle: 'P2',
      items: [
        _item('赋值运算符', '??= 与条件赋值', assignment.main),
        _item('级联运算符', '.. 连续调用同一对象', cascade.main),
        _item('for 循环的使用', 'for-in 与集合遍历', for_loops.main),
      ],
    );
  }

  DemoItem _item(String title, String subtitle, void Function(List<String>) fn) {
    return DemoItem(
      title: title,
      subtitle: subtitle,
      builder: (_) => DartConsolePage(
        title: title,
        run: () async => ConsoleRunner.run(() => fn(const [])),
      ),
    );
  }
}
