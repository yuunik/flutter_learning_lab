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
import 'package:flutter_learning_lab/ui/pages/learning_center/learning_center_page.dart';
import 'package:flutter_learning_lab/ui/pages/main/main_page.dart';
import 'package:flutter_learning_lab/ui/pages/meal/meal_page.dart';
import 'package:flutter_learning_lab/core/model/category_model.dart';

/// 全局命名路由表。
///
/// 学习中心为首页; 模块入口页与美食 app 主页静态注册;
/// 示例级页面由各模块入口页通过 Navigator.push 直构进入 (无需命名路由)。
class AppRouter {
  static const initialRoute = LearningCenterPage.routeName;

  static final Map<String, WidgetBuilder> routes = {
    // ── 应用级 ──
    LearningCenterPage.routeName: (context) => const LearningCenterPage(),
    MainPage.routeName: (context) => const MainPage(),

    // ── Dart 基础模块 ──
    '/dart/basic-syntax': (context) => const DartBasicSyntaxEntryPage(),
    '/dart/functions': (context) => const DartFunctionsEntryPage(),
    '/dart/operators': (context) => const DartOperatorsEntryPage(),
    '/dart/oop': (context) => const DartOopEntryPage(),
    '/dart/libraries': (context) => const DartLibrariesEntryPage(),
    '/dart/async': (context) => const DartAsyncEntryPage(),

    // ── Flutter 组件模块 ──
    '/flutter/hello': (context) => const HelloFlutterEntryPage(),
    '/flutter/widget-basics': (context) => const WidgetBasicsEntryPage(),
    '/flutter/basic-widgets': (context) => const BasicWidgetsEntryPage(),
    '/flutter/layout-widgets': (context) => const LayoutWidgetsEntryPage(),
    '/flutter/scroll-widgets': (context) => const ScrollWidgetsEntryPage(),
    '/flutter/widget-keys': (context) => const WidgetKeysEntryPage(),
    '/flutter/state-management': (context) => const StateManagementEntryPage(),
    '/flutter/event-handling': (context) => const EventHandlingEntryPage(),
    '/flutter/router-navigation': (context) => const RouterNavigationEntryPage(),
    '/flutter/animation': (context) => const AnimationEntryPage(),

    // ── 实战与 Playground ──
    '/practice/douban-demo': (context) => const DoubanDemoEntryPage(),
    '/playground/memory-leak': (context) => const MemoryLeakDemoPage(),
    '/playground/pull-to-refresh': (context) => const PullToRefreshDemoPage(),
  };

  static RouteFactory? generateRouter = (settings) {
    switch (settings.name) {
      case MealPage.routeName:
        final category = settings.arguments as CategoryModel?;
        if (category != null) {
          return MaterialPageRoute(
            builder: (context) => const MealPage(),
            settings: settings,
          );
        }
        return null;
      default:
        return null;
    }
  };

  static RouteFactory? unknownRoute = (settings) {
    return null;
  };
}
