import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';
import 'package:flutter_learning_lab/flutter_learner/11_douban_demo/app.dart';

/// 模块 11: 豆瓣仿写实战 (原 _practice_douban_demo_P13_P14)
///
/// 完整的工程化小 app: core(apis/services/util) + ui/pages + widgets,
/// 数据来自豆瓣 API, JSON 序列化生成物位于 generated/ 目录。
class DoubanDemoEntryPage extends StatelessWidget {
  const DoubanDemoEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: '豆瓣仿写实战',
      moduleSubtitle: 'P13-P14',
      items: [
        DemoItem(
          title: '启动豆瓣 App',
          subtitle: '首页 / 影片详情 / 小组件 (StarRating / DashedLine / RpmBar)',
          builder: (_) => const DouBanApp(),
        ),
      ],
    );
  }
}
