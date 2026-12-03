import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/dart_learner/06_dart_async/service/http_request.dart';

// 计算总数 (必须是顶层函数, compute 才能在独立 Isolate 中调用)
int getTotal(int count) {
  int sum = 0;
  for (int i = 0; i < count; i++) {
    sum += i;
  }
  return sum;
}

/// 封装 DIO 网络请求: compute 后台计算 + Dio 封装的 HTTP 请求演示。
class DioRequestDemoPage extends StatefulWidget {
  const DioRequestDemoPage({super.key});

  @override
  State<DioRequestDemoPage> createState() => _DioRequestDemoPageState();
}

class _DioRequestDemoPageState extends State<DioRequestDemoPage> {
  int _sum = 0;
  String _response = '点击右下角按钮发送 POST 请求';

  @override
  void initState() {
    super.initState();

    /// compute 函数可以将计算任务放到独立的 Isolate (隔离线程)中执行避免阻塞 UI 线程.
    getMyIsolateSpare();
  }

  // compute
  Future<void> getMyIsolateSpare() async {
    final result = await compute(getTotal, 100);
    setState(() {
      _sum = result;
    });
  }

  // 发送网络请求
  Future<void> _sendRequest() async {
    setState(() => _response = '请求中...');
    final res = await HttpRequest.send("/post", method: "POST");
    setState(() {
      _response = '本次的 post 请求数据为: \n$res';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("封装 DIO 网络请求"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16,
          children: [
            Text("当前的Compute运算结果为: $_sum"),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(_response),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _sendRequest,
        child: const Icon(Icons.cloud_upload),
      ),
    );
  }
}
