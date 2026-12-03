import 'package:flutter/material.dart';

/// [原 01_HelloWorld版本01.dart] 最简版本: 全部内容内联在 main 中,
/// 此处抽为页面 Widget 供学习中心导航查看。
class HelloWorldV1Page extends StatelessWidget {
  const HelloWorldV1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("第一个 Flutter 程序")),
      body: Center(
        child: Text(
          "Hello World",
          style: TextStyle(fontSize: 40, color: Colors.orange),
        ),
      ),
    );
  }
}
