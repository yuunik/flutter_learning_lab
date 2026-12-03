// 学习示例: 保留课程原始代码 (含未使用变量等教学痕迹), 忽略相关 lint。
// ignore_for_file: unused_local_variable, unused_field, unused_element, dead_null_aware_expression, body_might_complete_normally_catch_error

main(List<String> args) {
  /// 1. ??=
  /// 当原来的变量有值时, 那么 ??= 不执行
  /// 原来的变量为 null 时, 那么将值赋值给这个变量
  var name = "zhangsan";
  name ??= "lisi";
  print(name);

  /// 2. ??
  /// ?? 前面的数据有值时, 那么就使用  ?? 前面的数据
  /// ?? 前面的数据为 null 时, 那么就使用后面的值
  var name2 = "chorria";
  var temp = name2 ?? "lilei";
  print(temp);
}