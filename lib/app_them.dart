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
scaffoldBackgroundColor: backgroundLight,
appBarTheme: AppBarTheme(
  backgroundColor: backgroundLight,
  centerTitle: true,
  foregroundColor: primaryColor,
  titleTextStyle: TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: primaryColor
  )
),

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
  ),

  inputDecorationTheme: InputDecorationTheme(
    hintStyle: TextStyle(
      fontSize:  16 ,
      fontWeight: FontWeight.w500,
      color: gray,
      
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(width: 1 , color: primaryColor),
      borderRadius: BorderRadius.circular(16)
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(width: 1, color:primaryColor)
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(width: 1, color: red)
    ),
     focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(width: 1, color: red)
    ),
    
  ),

elevatedButtonTheme: ElevatedButtonThemeData(
  style: ElevatedButton.styleFrom(
    backgroundColor: primaryColor,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))
  ),
),

textButtonTheme: TextButtonThemeData(
  style: TextButton.styleFrom(
    foregroundColor: primaryColor,
    textStyle: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      fontStyle: FontStyle.italic,
      decoration: TextDecoration.underline
    )
  )
),

textTheme: TextTheme(
  labelLarge: TextStyle(
     fontSize: 20,
     fontWeight: FontWeight.w500,
     color:wihte
  ),
    titleMedium: TextStyle(
     fontSize: 16,
     fontWeight: FontWeight.w500,
     color:black
  ),
  headlineMedium: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: wihte
  ),
  titleSmall: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: wihte
  )
)

  );

  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: backgroundDark,
    
appBarTheme: AppBarTheme(
  backgroundColor: backgroundDark,
  centerTitle: true,
  foregroundColor: primaryColor,
  titleTextStyle: TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: primaryColor
  )
),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: backgroundDark,
      selectedItemColor: wihte,
      unselectedItemColor: wihte,
  
      type: BottomNavigationBarType.fixed,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: backgroundDark,
      foregroundColor: wihte,
      shape: CircleBorder(
        side: BorderSide(color: wihte, width: 5),
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    hintStyle: TextStyle(
      fontSize:  16 ,
      fontWeight: FontWeight.w500,
      color: wihte,
      
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(width: 1 , color: primaryColor),
      borderRadius: BorderRadius.circular(16)
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(width: 1, color:primaryColor)
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(width: 1, color: red)
    ),
     focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(width: 1, color: red)
    ),
    
  ),

elevatedButtonTheme: ElevatedButtonThemeData(
  style: ElevatedButton.styleFrom(
    backgroundColor: primaryColor,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))
  ),
),

textButtonTheme: TextButtonThemeData(
  style: TextButton.styleFrom(
    foregroundColor: primaryColor,
    textStyle: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      fontStyle: FontStyle.italic,
      decoration: TextDecoration.underline
    )
  )
),

textTheme: TextTheme(
  labelLarge: TextStyle(
     fontSize: 20,
     fontWeight: FontWeight.w500,
     color:wihte
  ),
    titleMedium: TextStyle(
     fontSize: 16,
     fontWeight: FontWeight.w500,
     color: wihte,
  ),
  headlineMedium: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: wihte
  ),
  titleSmall: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: wihte
  )
)
  );
    
}