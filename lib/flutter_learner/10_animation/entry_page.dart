import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';

import 'pages/animated_builder_demo.dart' as animated_builder;
import 'pages/animated_widget_demo_v1.dart' as animated_widget_v1;
import 'pages/animated_widget_demo_v2.dart' as animated_widget_v2;
import 'pages/animation_controller_demo.dart' as controller;
import 'pages/curved_animation_demo.dart' as curved;
import 'pages/hero_animation_demo.dart' as hero;
import 'pages/pause_resume_by_flag_demo.dart' as pause_flag;
import 'pages/pause_resume_by_status_demo.dart' as pause_status;
import 'pages/route_transition_demo.dart' as route_transition;
import 'pages/staggered_add_listener_demo.dart' as staggered_listener;
import 'pages/staggered_builder_demo.dart' as staggered_builder;
import 'pages/staggered_final_demo.dart' as staggered_final;
import 'pages/status_listener_demo.dart' as status_listener;

/// 模块 10: 动画系统 (原 _10_animation_P18)
class AnimationEntryPage extends StatelessWidget {
  const AnimationEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: '动画系统: Controller/Animated/交织/Hero',
      moduleSubtitle: 'P18',
      items: [
        DemoItem(
          title: 'AnimationController 基础',
          subtitle: 'vsync / forward / addListener + setState',
          builder: (_) => const controller.MyApp(),
        ),
        DemoItem(
          title: 'CurvedAnimation 与 Tween',
          subtitle: '速度曲线与 value 范围',
          builder: (_) => const curved.MyApp(),
        ),
        DemoItem(
          title: 'addStatusListener 无限往返',
          subtitle: 'completed/reversed 状态监听',
          builder: (_) => const status_listener.MyApp(),
        ),
        DemoItem(
          title: '暂停与恢复 (方案一)',
          subtitle: '_isForward 布尔记录播放方向',
          builder: (_) => const pause_flag.MyApp(),
        ),
        DemoItem(
          title: '暂停与恢复 (方案二)',
          subtitle: '直接读取 controller.status',
          builder: (_) => const pause_status.MyApp(),
        ),
        DemoItem(
          title: 'AnimatedWidget 封装 (v1)',
          subtitle: '去掉 addListener/setState',
          builder: (_) => const animated_widget_v1.MyApp(),
        ),
        DemoItem(
          title: 'AnimatedWidget 封装 (v2)',
          subtitle: 'listenable 变体与重复 build 缺点',
          builder: (_) => const animated_widget_v2.MyApp(),
        ),
        DemoItem(
          title: 'AnimatedBuilder',
          subtitle: 'builder 局部重建, 解决重复 build',
          builder: (_) => const animated_builder.MyApp(),
        ),
        DemoItem(
          title: '交织动画 (addListener 版)',
          subtitle: 'size/color/opacity/rotation 四路 Tween',
          builder: (_) => const staggered_listener.MyApp(),
        ),
        DemoItem(
          title: '交织动画 (AnimatedBuilder 版)',
          subtitle: '交织动画改用 builder 局部重建',
          builder: (_) => const staggered_builder.MyApp(),
        ),
        DemoItem(
          title: '交织动画 (最终版)',
          subtitle: 'animate(curvedAnimation) 整合',
          builder: (_) => const staggered_final.MyApp(),
        ),
        DemoItem(
          title: '路由页面转场动画',
          subtitle: 'fullscreenDialog 与 PageRouteBuilder+FadeTransition',
          builder: (_) => const route_transition.MyApp(),
        ),
        DemoItem(
          title: 'Hero 动画',
          subtitle: 'GridView + Hero(tag) 图片预览',
          builder: (_) => const hero.MyApp(),
        ),
      ],
    );
  }
}
