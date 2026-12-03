import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/learner/console_runner.dart';
import 'package:flutter_learning_lab/core/learner/demo_item.dart';
import 'package:flutter_learning_lab/core/learner/demo_list_page.dart';
import 'package:flutter_learning_lab/dart_learner/shared/dart_console_page.dart';

import 'abstract_class.dart' as abstract_class;
import 'class_constructor.dart' as constructor;
import 'class_definition.dart' as definition;
import 'const_constructor.dart' as const_ctor;
import 'enums.dart' as enums;
import 'factory_constructor.dart' as factory_ctor;
import 'implicit_interface.dart' as implicit_intf;
import 'inheritance.dart' as inheritance;
import 'initializer_list.dart' as initializer;
import 'mixin_usage.dart' as mixin_usage;
import 'redirecting_constructor.dart' as redirecting;
import 'setter_getter.dart' as setter_getter;
import 'static_members.dart' as statics;

/// 模块 04: Dart 面向对象 (原 04_Dart的面向对象_P2_P3)
///
/// 注意: 本模块多个示例文件都定义了同名 class Person (字段各异),
/// 因此每个示例必须单独包装, 不能在同一文件中同时引入。
class DartOopEntryPage extends StatelessWidget {
  const DartOopEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoListPage(
      moduleTitle: 'Dart 面向对象',
      moduleSubtitle: 'P2-P3',
      items: [
        _item('类的定义', '属性 + 方法', definition.main),
        _item('类的构造函数', '默认/命名/私有构造', constructor.main),
        _item('类的初始化列表', '构造前赋值与断言', initializer.main),
        _item('重定向构造函数', 'this 转发到其他构造', redirecting.main),
        _item('常量构造函数', 'const 构造与编译期常量', const_ctor.main),
        _item('工厂构造函数', '单例/缓存的 factory', factory_ctor.main),
        _item('类的 setter 和 getter', '计算属性', setter_getter.main),
        _item('类的继承', 'extends / super / @override', inheritance.main),
        _item('抽象类的使用', 'abstract 与多态', abstract_class.main),
        _item('隐式接口', 'implements 多接口实现', implicit_intf.main),
        _item('mixin 混入的使用', 'with 混入与线性化', mixin_usage.main),
        _item('类属性和类方法', 'static 成员', statics.main),
        _item('枚举的使用', 'enum 与 values/index', enums.main),
      ],
    );
  }

  DemoItem _item(String title, String subtitle, void Function(List<String>) fn) {
    return DemoItem(
      title: title,
      subtitle: subtitle,
      builder: (_) => DartConsolePage(
        title: title,
        run: () async => ConsoleRunner.run(() => fn(const [])),
      ),
    );
  }
}
