import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/console_runner.dart';
import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';
import 'package:flutter_learning_lab/dart_learner/shared/dart_console_page.dart';

import 'collection_types.dart' as collection;
import 'declare_variables.dart' as variables;
import 'hello_dart.dart' as hello;
import 'string_types.dart' as strings;
import 'truthy_condition.dart' as truthy;

/// 模块 01: Dart 基础语法 (原 01_Dart的基础语法_P2)
class DartBasicSyntaxEntryPage extends StatelessWidget {
  const DartBasicSyntaxEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: 'Dart 基础语法',
      moduleSubtitle: 'P2',
      items: [
        _item('Hello Dart', '第一个 Dart 程序', hello.main),
        _item('声明变量', 'var/final/const 与类型推导', variables.main),
        _item('非零即真?', 'Dart 的布尔判断规则', truthy.main),
        _item('字符串类型', '拼接、多行、\$插值、raw 字符串', strings.main),
        _item('集合类型', 'List / Set / Map', collection.main),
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
