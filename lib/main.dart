import 'package:event_app/app_them.dart';
import 'package:event_app/auth/login.dart';
import 'package:event_app/auth/rigester.dart';
import 'package:event_app/home_screen.dart';
import 'package:event_app/providers/evenrs_providers.dart';
import 'package:event_app/providers/setiings_providers.dart';
import 'package:event_app/providers/user_provider.dart';
import 'package:event_app/tabs/event-screen/create_event_screen.dart';
import 'package:event_app/tabs/event-screen/update_event.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => EvenrsProviders()..getEvents()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => SetiingsProviders()),
    
      ],
      child: EventApp(),
    ),
  );
}

class EventApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SetiingsProviders settingsProviders = Provider.of<SetiingsProviders>(
      context,
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        HomeScreen.routeName: (context) => HomeScreen(),
        LoginScreen.routeName: (context) => LoginScreen(),
        RigisterScreen.routeName: (context) => RigisterScreen(),
        CreateEventScreen.routeName: (context) => CreateEventScreen(),
        UpdateEvent.routeName: (context) => UpdateEvent(),
      },
      initialRoute: LoginScreen.routeName,
      theme: AppThem.lightTheme,
      darkTheme: AppThem.darkTheme,
      themeMode: settingsProviders.themeMode,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(settingsProviders.languageCade),
    );
  }
}
