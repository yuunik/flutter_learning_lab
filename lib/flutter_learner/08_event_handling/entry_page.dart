import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';

import 'pages/event_bus_demo.dart' as event_bus;
import 'pages/gesture_demo.dart' as gesture;

/// 模块 08: 事件处理 (原 _08_event_P17)
class EventHandlingEntryPage extends StatelessWidget {
  const EventHandlingEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: '事件处理: 手势与事件总线',
      moduleSubtitle: 'P17',
      items: [
        DemoItem(
          title: '指针与手势事件',
          subtitle: 'GestureDetector 竞争 / IgnorePointer / Listener',
          builder: (_) => const gesture.MyApp(),
        ),
        DemoItem(
          title: '消息的发布与订阅',
          subtitle: 'EventBus 全局事件总线 fire / on',
          builder: (_) => const event_bus.MyApp(),
        ),
      ],
    );
  }
}
