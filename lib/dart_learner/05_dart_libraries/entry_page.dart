import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/console_runner.dart';
import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';
import 'package:flutter_learning_lab/dart_learner/shared/dart_console_page.dart';

import 'use_custom_library.dart' as custom;
import 'use_system_library.dart' as system;
import 'use_third_party_library.dart' as third_party;

/// 模块 05: Dart 库的使用 (原 05_Dart中库的使用_P3)
class DartLibrariesEntryPage extends StatelessWidget {
  const DartLibrariesEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: 'Dart 库的使用',
      moduleSubtitle: 'P3',
      items: [
        DemoItem(
          title: '使用系统的库',
          subtitle: 'dart:math 与内置库导入',
          builder: (_) => DartConsolePage(
            title: '使用系统的库',
            run: () async =>
                ConsoleRunner.run(() => system.main(const [])),
          ),
        ),
        DemoItem(
          title: '使用自定义库',
          subtitle: 'import / as / show / hide / export (utils 目录)',
          builder: (_) => DartConsolePage(
            title: '使用自定义库',
            run: () async =>
                ConsoleRunner.run(() => custom.main(const [])),
          ),
        ),
        DemoItem(
          title: '使用第三方库',
          subtitle: 'pubspec 声明依赖 (dio) + 网络请求演示',
          builder: (_) => DartConsolePage(
            title: '使用第三方库',
            run: () async =>
                ConsoleRunner.runAsync(() => third_party.main(const [])),
          ),
        ),
      ],
    );
  }
}
