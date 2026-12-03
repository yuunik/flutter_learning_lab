import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// 计算总数 (必须是顶层函数, compute 才能在独立 Isolate 中调用)
int getTotal(int count) {
  int sum = 0;
  for (int i = 0; i < count; i++) {
    sum += i;
  }
  return sum;
}

/// Isolate 与 compute: 把计算任务放到独立 Isolate, 避免阻塞 UI 线程。
///
/// compute 要求传入的函数必须是 顶层函数（top-level function） 或 静态函数（static function）,
/// 不能是实例方法或私有方法（即使你把它放在同一个类里）。
/// 这是因为 compute 会在一个新的 isolate 中运行该函数，
/// 而 isolate 之间不能共享对象引用（包括 this），
/// 也无法访问类实例的私有成员。
class IsolateComputeDemoPage extends StatefulWidget {
  const IsolateComputeDemoPage({super.key});

  @override
  State<IsolateComputeDemoPage> createState() => _IsolateComputeDemoPageState();
}

class _IsolateComputeDemoPageState extends State<IsolateComputeDemoPage> {
  int _sum = 0;
  bool _running = false;

  // compute
  Future<void> _runCompute(int count) async {
    setState(() => _running = true);
    final result = await compute(getTotal, count);
    setState(() {
      _sum = result;
      _running = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Isolate 与 Compute"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16,
          children: [
            Text("当前的Compute运算结果为: $_sum"),
            if (_running) const CircularProgressIndicator(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _running ? null : () => _runCompute(100000000),
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}
