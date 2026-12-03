import 'package:flutter/material.dart';

import 'module_registry.dart';

/// 学习中心首页。
///
/// App 启动后的唯一首页, 按「Dart 基础 / Flutter 组件 / 实战项目 /
/// Playground」四个分组列出全部学习模块入口, 点击卡片进入模块入口页。
class LearningCenterPage extends StatelessWidget {
  static const routeName = '/learning-center';

  const LearningCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final groups = ModuleRegistry.groups;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Learning Lab 学习中心'),
        elevation: 2,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: groups.length,
        itemBuilder: (context, index) {
          return _ModuleGroupSection(
            group: groups[index],
            isLast: index == groups.length - 1,
          );
        },
      ),
    );
  }
}

class _ModuleGroupSection extends StatelessWidget {
  final ModuleGroup group;
  final bool isLast;

  const _ModuleGroupSection({required this.group, required this.isLast});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 12, 4, 8),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: group.color.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(group.icon, size: 18, color: group.color),
              ),
              const SizedBox(width: 10),
              Text(
                group.name,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Text(
                '${group.modules.length} 个模块',
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
        ...group.modules.map(
          (module) => _ModuleCard(module: module),
        ),
        SizedBox(height: isLast ? 24 : 8),
      ],
    );
  }
}

class _ModuleCard extends StatelessWidget {
  final ModuleEntry module;

  const _ModuleCard({required this.module});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 1.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => module.pageBuilder(context),
            settings: RouteSettings(name: module.title),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      module.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (module.subtitle != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        module.subtitle!,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ],
                ),
              ),
              if (module.badge != null) ...[
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    module.badge!,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ),
              ],
              const SizedBox(width: 6),
              Icon(Icons.chevron_right, color: theme.hintColor),
            ],
          ),
        ),
      ),
    );
  }
}
