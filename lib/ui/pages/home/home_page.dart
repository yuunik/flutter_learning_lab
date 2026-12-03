import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/core/utils/json_parse.dart';
import 'package:flutter_learning_lab/ui/pages/home/home_content.dart';

class HomePage extends StatelessWidget {
  static const routeName = "/main";

  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    JsonParseUtil.getCategoryList();
    return Scaffold(
      appBar: AppBar(title: const Text("Homepage")),
      body: const HomeContent(),
    );
  }
}
