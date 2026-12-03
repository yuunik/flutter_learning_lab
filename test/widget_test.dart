// 学习中心首页冒烟测试。
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_learning_lab/app.dart';
import 'package:flutter_learning_lab/ui/pages/learning_center/module_registry.dart';

void main() {
  testWidgets('App 启动后学习中心可滚动到全部分组与模块', (WidgetTester tester) async {
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    // ListView 惰性构建: 逐组滚动到可见后断言分组标题与模块卡片
    for (final group in ModuleRegistry.groups) {
      await tester.scrollUntilVisible(
        find.text(group.name),
        400,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(find.text(group.name), findsOneWidget);
      for (final module in group.modules) {
        expect(find.text(module.title), findsOneWidget);
      }
    }
  });
}
