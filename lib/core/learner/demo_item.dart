import 'package:flutter/material.dart';

/// 学习框架数据模型: 单个学习示例的描述。
///
/// 每个学习模块的入口页 (entry_page) 由一组 [DemoItem] 构成,
/// 通过 [builder] 惰性构建示例页面, 避免在路由表注册时实例化全部页面。
class DemoItem {
  /// 示例标题 (列表页与详情页 AppBar 通用)。
  final String title;

  /// 示例补充说明 (列表页副标题, 可为空)。
  final String? subtitle;

  /// 原课程集数角标, 例如 "P4"。
  final String? lesson;

  /// 惰性构建示例页面。
  final WidgetBuilder builder;

  const DemoItem({
    required this.title,
    required this.builder,
    this.subtitle,
    this.lesson,
  });
}
