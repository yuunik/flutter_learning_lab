import 'package:flutter/material.dart';
import 'package:flutter_learning_lab/flutter_learner/07_state_management/model/user_model.dart';

class UserViewModel extends ChangeNotifier {
  UserInfo _userInfo = UserInfo.mock();

  UserInfo get userInfo => _userInfo;

  set userInfo(UserInfo userInfo) {
    _userInfo = userInfo;
    notifyListeners();
  }
}
