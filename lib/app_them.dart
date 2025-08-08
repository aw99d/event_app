import 'package:flutter/material.dart';

class AppThem {
  static Color primaryColor = const Color(0xFF5669FF);
  static Color backgroundLight = const Color(0xFFF2FEFF);
  static Color backgroundDark = const Color(0xFF101127);
  static Color black = const Color(0xFF1C1C1C);
  static Color wihte = const Color(0xFFF2FEFF);
  static Color gray = const Color(0xFF7B7B7B);
  static Color red = const Color(0xFFFF5659);
  



  static ThemeData lightTheme = ThemeData(
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: primaryColor,
      selectedItemColor: wihte,
      unselectedItemColor: wihte,
  
      type: BottomNavigationBarType.fixed,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primaryColor,
      foregroundColor: wihte,
      shape: CircleBorder(
        side: BorderSide(color: wihte, width: 5),
    ),
  )
  );

  static ThemeData darkTheme = ThemeData();
    
}