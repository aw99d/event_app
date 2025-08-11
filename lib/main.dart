import 'package:event_app/app_them.dart';
import 'package:event_app/auth/login.dart';
import 'package:event_app/auth/rigester.dart';
import 'package:event_app/home_screen.dart';
import 'package:event_app/providers/evenrs_providers.dart';
import 'package:event_app/providers/user_provider.dart';
import 'package:event_app/tabs/event-screen/create_event_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => EvenrsProviders()..getEvents()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: EventApp(),
    ),
  );
}

class EventApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        HomeScreen.routeName: (context) => HomeScreen(),
        LoginScreen.routeName: (context) => LoginScreen(),
        RigisterScreen.routeName: (context) => RigisterScreen(),
        CreateEventScreen.routeName: (context) => CreateEventScreen(),
      },
      initialRoute: LoginScreen.routeName,
      theme: AppThem.lightTheme,
      darkTheme: AppThem.darkTheme,
      themeMode: ThemeMode.light,
    );
  }
}
