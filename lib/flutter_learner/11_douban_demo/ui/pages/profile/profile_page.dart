import 'package:flutter/material.dart';

import 'package:flutter_learning_lab/flutter_learner/11_douban_demo/ui/pages/profile/profile_content_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("我的")),
      body: ProfileContentPage(),
    );
  }
}
