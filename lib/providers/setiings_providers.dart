import 'package:flutter/material.dart';

class SetiingsProviders with ChangeNotifier {

  ThemeMode themeMode = ThemeMode.light;
     String languageCade = 'en'  
  ;
  bool get isDarkMode => themeMode == ThemeMode.dark;
  void changetheme(ThemeMode theme) {
    themeMode = theme;
    notifyListeners(); }



void languageCadeChange(String language){
      if (languageCade == null) return;
  languageCade = language;
  notifyListeners();
}

}