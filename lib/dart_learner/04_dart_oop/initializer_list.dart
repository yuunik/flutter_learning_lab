// 学习示例: 保留课程原始代码 (含未使用变量等教学痕迹), 忽略相关 lint。
// ignore_for_file: unused_local_variable, unused_field, unused_element, dead_null_aware_expression, body_might_complete_normally_catch_error



main(List<String> args) {
  final person1 = Person('yuunik');
}

const temp = 20;

class Person {
  String name;
  int age;

  /// 初始化列表
  Person(this.name, {int? age}) : age = temp > 20 ? 30 : 50;
}
