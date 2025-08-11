import 'package:event_app/firebase-serviec.dart';
import 'package:event_app/models/user_model.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class UserProvider  with ChangeNotifier{
  UserModel? currentUser;

  void updateUserCurrent(UserModel? user){
    currentUser = user;
    notifyListeners();
  }

bool checkEvent(String eventId){
  return currentUser!.favouriteIds.contains(eventId) ;

}
  void updateFovourite(String eventId){
    FirebaseServiec.addEventToFavourite(eventId);
    currentUser!.favouriteIds.add(eventId);
    notifyListeners();
  }
  void removeFovourite(String eventId){
    FirebaseServiec.removeEventToFavourite(eventId);
    currentUser!.favouriteIds.remove(eventId) ;
    notifyListeners();
  }








}