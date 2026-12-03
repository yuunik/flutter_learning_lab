// 学习示例: 保留课程原始代码 (含未使用变量等教学痕迹), 忽略相关 lint。
// ignore_for_file: unused_local_variable, unused_field, unused_element, dead_null_aware_expression, body_might_complete_normally_catch_error

main(List<String> args) {
  /// 1. 列表 List: [];
  List nameList = ["abc", "cba", "nab", "nab"];

  /// 2. 集合 Set: {}
  var movieSet = {"星际穿越", "大话西游", "盗梦空间"};
  nameList = Set.from(nameList).toList();
  print(nameList);

  /// 3. 映射 Map
  var info = {"name": "why", "age": 18};
}
