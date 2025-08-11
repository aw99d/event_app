import 'package:flutter/material.dart';

class SetiingsProviders with ChangeNotifier {

  ThemeMode themeMode = ThemeMode.dark;
  bool get isDarkMode => themeMode == ThemeMode.dark;
  void changetheme(ThemeMode theme) {
    themeMode = theme;
    notifyListeners(); }
}