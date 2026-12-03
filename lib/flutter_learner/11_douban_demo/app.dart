import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/flutter_learner/11_douban_demo/ui/pages/main/main_page.dart';

class DouBanApp extends StatelessWidget {
  const DouBanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Padding(padding: const EdgeInsets.all(8.0), child: MainPage()),
      theme: ThemeData(
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
        appBarTheme: AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.green.shade400,
          // 设置标题文本样式
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          selectedItemColor: Colors.green.shade400,
        ),
      ),
    );
  }
}
