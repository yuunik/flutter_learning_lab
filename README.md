# Flutter Learning Lab

一个工程化组织的 Flutter 学习项目：App 启动即进入「学习中心」首页，按 **Dart 基础 / Flutter 组件 / 实战项目 / Playground** 四个分组列出全部学习模块入口，每个示例都可以在 App 内直接点入演示，不再需要逐文件运行。

## 快速开始

```bash
flutter pub get
flutter run          # 启动后进入「学习中心」首页
flutter test         # 学习中心冒烟测试
flutter analyze      # 0 error / 0 warning
```

可选：启动 Node.js 后端服务（美食 App 的真实数据源）：

```bash
node server.js       # http://localhost:1997
```

## 项目结构

```
lib/
├── main.dart                        # 应用入口: runApp(const App())
├── app.dart                         # MaterialApp + AppTheme + AppRouter
├── core/
│   ├── learner/                     # 学习框架共享层
│   │   ├── demo_item.dart           # DemoItem 模型（标题/说明/构建器/集数）
│   │   ├── demo_list_page.dart      # 模块入口页通用脚手架
│   │   └── console_runner.dart      # Zone 拦截 print，捕获控制台输出
│   ├── router/app_router.dart       # 命名路由表 + 带参路由
│   ├── extension/ model/ service/ utils/   # 美食 App 支撑层
├── ui/
│   ├── pages/
│   │   ├── learning_center/         # 学习中心首页（模块注册表 module_registry）
│   │   └── main/ home/ meal/ favorite/    # 美食 App（实战入口）
│   └── shared/                      # app_theme / screen_fit
├── dart_learner/                    # Dart 学习模块（6 个）
│   ├── 01_dart_basic_syntax/        # 每模块: entry_page.dart + 示例文件
│   ├── 02_dart_functions/
│   ├── 03_dart_operators/
│   ├── 04_dart_oop/
│   ├── 05_dart_libraries/           # 含 utils/ 自定义库
│   ├── 06_dart_async/               # 含 service/ Dio 封装
│   └── shared/dart_console_page.dart    # 示例输出展示页（配合 ConsoleRunner）
├── flutter_learner/                 # Flutter 学习模块（11 个）
│   ├── 01_hello_flutter/            # 每模块: entry_page.dart + pages/
│   ├── 02_widget_basics/
│   ├── 03_basic_widgets/
│   ├── 04_layout_widgets/
│   ├── 05_scroll_widgets/
│   ├── 06_widget_keys/
│   ├── 07_state_management/         # model/ view_model/ pages/
│   ├── 08_event_handling/           # util/global_event_bus.dart
│   ├── 09_router_navigation/        # page/ router/（命名路由子 App）
│   ├── 10_animation/                # 13 个动画示例 + pages/
│   └── 11_douban_demo/              # 豆瓣仿写实战（完整小工程）
├── playground/                      # 游乐场
│   ├── memory_leak_demo/            # 内存泄漏练习场（配合 DevTools Memory）
│   └── pull_to_refresh_demo/        # 自定义下拉刷新
└── (美食 App 数据) assets/images/ assets/json/
```

## 学习模块总览

App 内的导航路径：**学习中心首页 → 模块入口页（entry_page）→ 具体示例**。所有模块入口同时注册在命名路由表中（见 `core/router/app_router.dart`）。

### Dart 基础（示例经 ConsoleRunner 包装为输出展示页）

| 模块 | 目录 | 内容 | 集数 |
|---|---|---|---|
| Dart 基础语法 | `dart_learner/01_dart_basic_syntax` | 变量 / 布尔判断 / 字符串 / 集合 | P2 |
| Dart 函数使用 | `dart_learner/02_dart_functions` | 参数传递 / 匿名函数 / 一等公民 / typedef | P2 |
| Dart 特殊运算符 | `dart_learner/03_dart_operators` | 赋值 / 级联 / for 循环 | P2 |
| Dart 面向对象 | `dart_learner/04_dart_oop` | 构造函数 / 继承 / 接口 / mixin / 枚举 | P2-P3 |
| Dart 库的使用 | `dart_learner/05_dart_libraries` | 系统库 / 自定义库(show/hide/export) / 第三方库(dio) | P3 |
| Dart 异步操作 | `dart_learner/06_dart_async` | Future / async-await / Isolate / compute / Dio 封装 | P12 |

> dart_learner 的每个示例文件保留了原始 `main()`，因此依然支持 `dart run lib/dart_learner/01_dart_basic_syntax/hello_dart.dart` 单独运行；在 App 内则由包装页调用示例并通过 `ConsoleRunner` 捕获 print 输出展示。

### Flutter 组件（全部示例已页面化，App 内直接点入）

| 模块 | 目录 | 内容 | 集数 |
|---|---|---|---|
| Hello Flutter | `flutter_learner/01_hello_flutter` | runApp / MaterialApp / Widget 入门 | P4 |
| Widget 基础 | `flutter_learner/02_widget_basics` | StatelessWidget 与 StatefulWidget | P5 |
| 基础 Widget | `flutter_learner/03_basic_widgets` | 生命周期 / 文本 / 按钮 / 图片 | P6 |
| 布局 Widget | `flutter_learner/04_layout_widgets` | TextField / 单子布局 / Stack / Flex | P8-P10 |
| 滚动 Widget | `flutter_learner/05_scroll_widgets` | ListView / GridView / Sliver / 滚动监听 | P11 |
| Key 与源码分析 | `flutter_learner/06_widget_keys` | ValueKey / GlobalKey 与 Element 复用 | P15 |
| 状态管理 | `flutter_learner/07_state_management` | InheritedWidget / Provider(MultiProvider) | P16 |
| 事件处理 | `flutter_learner/08_event_handling` | 手势事件 / EventBus 发布订阅 | P17 |
| 路由导航 | `flutter_learner/09_router_navigation` | 普通路由 / 命名路由 / 参数传递 | P17 |
| 动画系统 | `flutter_learner/10_animation` | Controller / Animated / 交织动画 / Hero | P18 |

### 实战项目

| 项目 | 目录 | 说明 |
|---|---|---|
| 美食 App | `ui/pages/` + `core/` | 本 App 原型：底部 Tab / 分类列表 / 美食详情，数据来自 `server.js` |
| 豆瓣仿写 | `flutter_learner/11_douban_demo` | 完整小工程：core(apis/services/util) + ui/pages + widgets，JSON 生成物位于 `generated/` | P13-P14 |

### Playground

| 项目 | 目录 | 说明 |
|---|---|---|
| 内存泄漏练习场 | `playground/memory_leak_demo` | 静态引用泄漏演示，配合 DevTools Memory 快照对比 |
| 自定义下拉刷新 | `playground/pull_to_refresh_demo` | OverscrollNotification + Transform.translate + 回弹动画 |

## 架构说明

- **学习框架共享层**（`core/learner/`）：`DemoItem` 描述示例、`DemoListPage` 提供统一的模块入口页脚手架、`ConsoleRunner` 基于 `ZoneSpecification` 拦截 print 捕获控制台输出——所有 17 个学习模块共用同一套导航与展示约定。
- **Dart 示例包装机制**：包装页调用示例函数（保留 `main()` 签名，传入空参数），`ConsoleRunner.run`（同步）/ `ConsoleRunner.runAsync`（含 await 或 fire-and-forget 回调的示例）在自定义 Zone 中执行并按行收集输出，页面以等宽字体展示，支持重新运行。注意：子 Isolate 中的 print 直达真实控制台，无法被 Zone 捕获。
- **路由设计**：学习中心与各模块入口页使用命名路由静态注册；示例级页面由入口页通过 `Navigator.push` 直构进入（无需命名路由）；美食 App 的 `MealPage` 带参路由逻辑保持不变。
- **状态管理**：美食 App 使用 Provider / InheritedWidget；学习模块 07 内含 Provider 的完整演示。

## 学习建议

1. **基础学习路径**：按学习中心分组顺序学习，先掌握 Dart 基础再学习 Flutter
2. **实践为主**：每个示例都包含详细注释，建议仔细阅读并动手修改参数
3. **观察控制台**：Dart 示例的输出同时展示在页面与 IDE 控制台（ConsoleRunner 透传）
4. **实战项目**：完成基础学习后，深入研究豆瓣 Demo 与美食 App 的工程化组织
5. **DevTools**：Playground 的内存泄漏练习场需配合 DevTools Memory 使用

## API 接口（后端可选）

- `GET http://localhost:1997/api/getCategoryList` - 获取分类列表
- `GET http://localhost:1997/api/getMealList` - 获取餐品列表

## 许可证

本项目仅用于学习目的，不用于商业发布。
