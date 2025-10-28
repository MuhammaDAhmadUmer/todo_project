import 'package:class_project/models/user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

class UserProvider extends ChangeNotifier {
  UserModel _userModel = UserModel();

  void setUser(UserModel model) {
    _userModel = model;
    notifyListeners();
  }

  UserModel getUser() => _userModel;
}
