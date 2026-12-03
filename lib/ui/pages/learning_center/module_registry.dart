import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/dart_learner/01_dart_basic_syntax/entry_page.dart';
import 'package:flutter_learning_lab/dart_learner/02_dart_functions/entry_page.dart';
import 'package:flutter_learning_lab/dart_learner/03_dart_operators/entry_page.dart';
import 'package:flutter_learning_lab/dart_learner/04_dart_oop/entry_page.dart';
import 'package:flutter_learning_lab/dart_learner/05_dart_libraries/entry_page.dart';
import 'package:flutter_learning_lab/dart_learner/06_dart_async/entry_page.dart';
import 'package:flutter_learning_lab/flutter_learner/01_hello_flutter/entry_page.dart';
import 'package:flutter_learning_lab/flutter_learner/02_widget_basics/entry_page.dart';
import 'package:flutter_learning_lab/flutter_learner/03_basic_widgets/entry_page.dart';
import 'package:flutter_learning_lab/flutter_learner/04_layout_widgets/entry_page.dart';
import 'package:flutter_learning_lab/flutter_learner/05_scroll_widgets/entry_page.dart';
import 'package:flutter_learning_lab/flutter_learner/06_widget_keys/entry_page.dart';
import 'package:flutter_learning_lab/flutter_learner/07_state_management/entry_page.dart';
import 'package:flutter_learning_lab/flutter_learner/08_event_handling/entry_page.dart';
import 'package:flutter_learning_lab/flutter_learner/09_router_navigation/entry_page.dart';
import 'package:flutter_learning_lab/flutter_learner/10_animation/entry_page.dart';
import 'package:flutter_learning_lab/flutter_learner/11_douban_demo/entry_page.dart';
import 'package:flutter_learning_lab/playground/memory_leak_demo/memory_leak_demo_page.dart';
import 'package:flutter_learning_lab/playground/pull_to_refresh_demo/pull_to_refresh_demo_page.dart';
import 'package:flutter_learning_lab/ui/pages/main/main_page.dart';

/// 学习中心的模块元数据: 每个可进入的模块入口。
class ModuleEntry {
  /// 模块标题。
  final String title;

  /// 模块副标题 (知识点摘要)。
  final String? subtitle;

  /// 右侧角标, 如原课程集数。
  final String? badge;

  /// 构建模块入口页。
  final WidgetBuilder pageBuilder;

  const ModuleEntry({
    required this.title,
    required this.pageBuilder,
    this.subtitle,
    this.badge,
  });
}

/// 学习中心的分组元数据。
class ModuleGroup {
  final String name;
  final IconData icon;
  final Color color;
  final List<ModuleEntry> modules;

  const ModuleGroup({
    required this.name,
    required this.icon,
    required this.color,
    required this.modules,
  });
}

/// 学习中心首页的数据源: 四个分组, 覆盖全部学习模块。
class ModuleRegistry {
  ModuleRegistry._();

  static final List<ModuleGroup> groups = [
    // ── Dart 基础 ─────────────────────────────────────────────
    ModuleGroup(
      name: 'Dart 基础',
      icon: Icons.terminal,
      color: const Color(0xFF027DFD),
      modules: [
        ModuleEntry(
          title: '01. Dart 基础语法',
          subtitle: '变量 / 布尔判断 / 字符串 / 集合',
          badge: 'P2',
          pageBuilder: (context) => const DartBasicSyntaxEntryPage(),
        ),
        ModuleEntry(
          title: '02. Dart 函数使用',
          subtitle: '参数传递 / 匿名函数 / 一等公民',
          badge: 'P2',
          pageBuilder: (context) => const DartFunctionsEntryPage(),
        ),
        ModuleEntry(
          title: '03. Dart 特殊运算符',
          subtitle: '赋值 / 级联 / for 循环',
          badge: 'P2',
          pageBuilder: (context) => const DartOperatorsEntryPage(),
        ),
        ModuleEntry(
          title: '04. Dart 面向对象',
          subtitle: '构造函数 / 继承 / 接口 / mixin / 枚举',
          badge: 'P2-P3',
          pageBuilder: (context) => const DartOopEntryPage(),
        ),
        ModuleEntry(
          title: '05. Dart 库的使用',
          subtitle: '系统库 / 自定义库 / 第三方库',
          badge: 'P3',
          pageBuilder: (context) => const DartLibrariesEntryPage(),
        ),
        ModuleEntry(
          title: '06. Dart 异步操作',
          subtitle: 'Future / async-await / Isolate / compute',
          badge: 'P12',
          pageBuilder: (context) => const DartAsyncEntryPage(),
        ),
      ],
    ),
    // ── Flutter 组件 ──────────────────────────────────────────
    ModuleGroup(
      name: 'Flutter 组件',
      icon: Icons.widgets,
      color: const Color(0xFF0553B1),
      modules: [
        ModuleEntry(
          title: '01. Hello Flutter',
          subtitle: 'runApp / MaterialApp / Widget 入门',
          badge: 'P4',
          pageBuilder: (context) => const HelloFlutterEntryPage(),
        ),
        ModuleEntry(
          title: '02. Widget 基础',
          subtitle: 'StatelessWidget 与 StatefulWidget',
          badge: 'P5',
          pageBuilder: (context) => const WidgetBasicsEntryPage(),
        ),
        ModuleEntry(
          title: '03. 基础 Widget',
          subtitle: '生命周期 / 文本 / 按钮 / 图片',
          badge: 'P6',
          pageBuilder: (context) => const BasicWidgetsEntryPage(),
        ),
        ModuleEntry(
          title: '04. 布局 Widget',
          subtitle: 'TextField / 单子布局 / Stack / Flex',
          badge: 'P8-P10',
          pageBuilder: (context) => const LayoutWidgetsEntryPage(),
        ),
        ModuleEntry(
          title: '05. 滚动 Widget',
          subtitle: 'ListView / GridView / Sliver / 滚动监听',
          badge: 'P11',
          pageBuilder: (context) => const ScrollWidgetsEntryPage(),
        ),
        ModuleEntry(
          title: '06. Key 与源码分析',
          subtitle: 'ValueKey / GlobalKey 与 Element 复用',
          badge: 'P15',
          pageBuilder: (context) => const WidgetKeysEntryPage(),
        ),
        ModuleEntry(
          title: '07. 状态管理',
          subtitle: 'InheritedWidget / Provider',
          badge: 'P16',
          pageBuilder: (context) => const StateManagementEntryPage(),
        ),
        ModuleEntry(
          title: '08. 事件处理',
          subtitle: '手势事件 / EventBus 发布订阅',
          badge: 'P17',
          pageBuilder: (context) => const EventHandlingEntryPage(),
        ),
        ModuleEntry(
          title: '09. 路由导航',
          subtitle: '普通路由 / 命名路由 / 参数传递',
          badge: 'P17',
          pageBuilder: (context) => const RouterNavigationEntryPage(),
        ),
        ModuleEntry(
          title: '10. 动画系统',
          subtitle: 'Controller / Animated / 交织动画 / Hero',
          badge: 'P18',
          pageBuilder: (context) => const AnimationEntryPage(),
        ),
      ],
    ),
    // ── 实战项目 ──────────────────────────────────────────────
    ModuleGroup(
      name: '实战项目',
      icon: Icons.rocket_launch,
      color: const Color(0xFFFF7B54),
      modules: [
        ModuleEntry(
          title: '美食 App',
          subtitle: '底部 Tab / 分类列表 / 美食详情 (本 App 原型)',
          pageBuilder: (context) => const MainPage(),
        ),
        ModuleEntry(
          title: '豆瓣仿写实战',
          subtitle: '首页 / 影片详情 / 自定义小组件',
          badge: 'P13-P14',
          pageBuilder: (context) => const DoubanDemoEntryPage(),
        ),
      ],
    ),
    // ── Playground ────────────────────────────────────────────
    ModuleGroup(
      name: 'Playground',
      icon: Icons.science,
      color: const Color(0xFF9B6DFF),
      modules: [
        ModuleEntry(
          title: '内存泄漏练习场',
          subtitle: '配合 DevTools Memory 定位静态引用泄漏',
          pageBuilder: (context) => const MemoryLeakDemoPage(),
        ),
        ModuleEntry(
          title: '自定义下拉刷新',
          subtitle: 'OverscrollNotification + 回弹动画',
          pageBuilder: (context) => const PullToRefreshDemoPage(),
        ),
      ],
    ),
  ];
}
