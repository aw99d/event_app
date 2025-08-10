import 'package:event_app/models/user_model.dart';
import 'package:flutter/material.dart';

class UserProvider  with ChangeNotifier{
  UserModel? currentUser;

  void updateUserCurrent(UserModel? user){
    currentUser = user;
    notifyListeners();
  }
}