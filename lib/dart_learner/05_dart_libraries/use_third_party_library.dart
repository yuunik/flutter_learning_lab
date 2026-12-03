import 'dart:convert';

import 'package:dio/dio.dart';

/// 使用第三方库: 原示例基于 http 包 (独立 CLI 包运行),
/// 现改用主项目已有的 dio 演示同样的第三方库使用方式。
/// 第三方库需要先在 pubspec.yaml 中声明依赖 (dio: ^5.8.0+1)。
Future<void> main(List<String> args) async {
  // This example uses the Google Books API to search for books about http.
  // https://developers.google.com/books/docs/overview
  var url = Uri.https('www.googleapis.com', '/books/v1/volumes', {
    'q': '{http}',
  });

  // Await the http get response, then decode the json-formatted response.
  final response = await Dio().getUri(url);
  if (response.statusCode == 200) {
    final jsonResponse = jsonDecode(response.data as String)
        as Map<String, dynamic>;
    final itemCount = jsonResponse['totalItems'];
    print('Number of books about http: $itemCount.');
  } else {
    print('Request failed with status: ${response.statusCode}.');
  }
}
