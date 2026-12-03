import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/console_runner.dart';
import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';
import 'package:flutter_learning_lab/dart_learner/shared/dart_console_page.dart';

import 'first_class_citizen.dart' as first_class;
import 'first_class_citizen_2.dart' as first_class_2;
import 'function_basics.dart' as basics;
import 'function_basics_2.dart' as basics_2;

/// 模块 02: Dart 函数使用 (原 02_Dart的函数使用_P2)
class DartFunctionsEntryPage extends StatelessWidget {
  const DartFunctionsEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: 'Dart 函数使用',
      moduleSubtitle: 'P2',
      items: [
        _item('函数的基本使用 (一)', '可选参数/命名参数/匿名函数', basics.main),
        _item('函数的基本使用 (二)', '箭头函数/参数默认值', basics_2.main),
        _item('函数是一等公民 (一)', '函数作为参数传递', first_class.main),
        _item('函数是一等公民 (二)', 'typedef 函数类型', first_class_2.main),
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
