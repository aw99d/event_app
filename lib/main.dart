import 'package:event_app/app_them.dart';
import 'package:event_app/auth/login.dart';
import 'package:event_app/auth/rigester.dart';
import 'package:event_app/home_screen.dart';
import 'package:event_app/tabs/event-screen/create_event_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main(){
runApp(

 
   EventApp(), // Wrap your app

);

}


class EventApp extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        HomeScreen.routeName: (context) => HomeScreen(),
         LoginScreen.routeName :(context)=> LoginScreen(),
         RigisterScreen.routeName :(context) => RigisterScreen(),
      CreateEventScreen.routeName :(context) => CreateEventScreen()


      },
      initialRoute:  HomeScreen.routeName,
      theme: AppThem.lightTheme,
      darkTheme: AppThem.darkTheme,
      themeMode: ThemeMode.light, 
    );


  
  }
}