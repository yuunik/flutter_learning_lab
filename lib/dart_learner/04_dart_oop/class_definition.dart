// 学习示例: 保留课程原始代码 (含未使用变量等教学痕迹), 忽略相关 lint。
// ignore_for_file: unused_local_variable, unused_field, unused_element, dead_null_aware_expression, body_might_complete_normally_catch_error

main(List<String> args) {
  final p = Person("yuunik", 18);
}

class Person {
  late String name;
  late int age;

  /// 构造器完整写法
  // Person(String name, int age) {
  //   this.name = name;
  //   this.age = age;
  // }

  /// 构造器语法糖
  Person(this.name, this.age);
}