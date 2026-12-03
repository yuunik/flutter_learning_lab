// 学习示例: 保留课程原始代码 (含未使用变量等教学痕迹), 忽略相关 lint。
// ignore_for_file: unused_local_variable, unused_field, unused_element, dead_null_aware_expression, body_might_complete_normally_catch_error

int sum1(int number1, int number2) {
  return number1 + number2;
}

int mul1(int number1, int number2) {
  return number1 * number2;
}

int mul2(int number1, int number2) {
  return number1 * number2;
}

/// _ 是区分私有和公有的一种方式
int _min(int number1, int number2) {
  return number1 > number2 ? number1 : number2;
}
