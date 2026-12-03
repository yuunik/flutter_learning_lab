import 'package:flutter/material.dart';

import 'demo_item.dart';

/// 学习模块通用入口脚手架。
///
/// 所有学习模块的 entry_page 复用本页面: 顶部 AppBar 展示模块名与课程集数
/// 副标题, 列表项为序号圆标 + 示例标题 + 可选说明, 点击进入对应示例。
class DemoListPage extends StatelessWidget {
  /// 模块名称, 显示在 AppBar 标题。
  final String moduleTitle;

  /// 模块副标题, 如知识点摘要或原课程集数 (P4)。
  final String? moduleSubtitle;

  /// 本模块全部示例。
  final List<DemoItem> items;

  const DemoListPage({
    super.key,
    required this.moduleTitle,
    required this.items,
    this.moduleSubtitle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(moduleTitle),
        actions: [
          if (moduleSubtitle != null)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Text(
                  moduleSubtitle!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
        ],
      ),
      body: ListView.separated(
        itemCount: items.length,
        separatorBuilder: (_, __) => const Divider(height: 1, indent: 56),
        itemBuilder: (context, index) {
          final item = items[index];
          return _DemoListTile(
            index: index,
            item: item,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: item.builder,
                settings: RouteSettings(name: item.title),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _DemoListTile extends StatelessWidget {
  final int index;
  final DemoItem item;
  final VoidCallback onTap;

  const _DemoListTile({
    required this.index,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: CircleAvatar(
        radius: 16,
        backgroundColor: colorScheme.primaryContainer,
        child: Text(
          '${index + 1}',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: colorScheme.onPrimaryContainer,
          ),
        ),
      ),
      title: Text(
        item.title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      subtitle: item.subtitle == null
          ? null
          : Text(item.subtitle!, style: theme.textTheme.bodySmall),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (item.lesson != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                item.lesson!,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSecondaryContainer,
                ),
              ),
            ),
          const SizedBox(width: 4),
          Icon(Icons.chevron_right, color: theme.hintColor),
        ],
      ),
      onTap: onTap,
    );
  }
}
