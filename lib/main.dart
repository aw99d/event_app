import 'package:event_app/app_them.dart';
import 'package:event_app/auth/login.dart';
import 'package:event_app/auth/rigester.dart';
import 'package:event_app/home_screen.dart';
import 'package:event_app/introscreen/intro_screen.dart';
import 'package:event_app/introscreen/one_screen.dart';
import 'package:event_app/providers/evenrs_providers.dart';
import 'package:event_app/providers/setiings_providers.dart';
import 'package:event_app/providers/user_provider.dart';
import 'package:event_app/tabs/event-screen/create_event_screen.dart';
import 'package:event_app/tabs/event-screen/update_event.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool seenIntro =
      prefs.getBool('intro_seen') ?? false; 

  await Firebase.initializeApp();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => EvenrsProviders()..getEvents()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => SetiingsProviders()),
      ],
      child: EventApp(seenIntro: seenIntro),
    ),
  );
}

class EventApp extends StatefulWidget {
  final bool seenIntro;
  const EventApp({required this.seenIntro, super.key});

  @override
  State<EventApp> createState() => _EventAppState();
}

class _EventAppState extends State<EventApp> {
  @override
  Widget build(BuildContext context) {
    SetiingsProviders settingsProviders = Provider.of<SetiingsProviders>(
      context,
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (_) => IntroScreen(),
        HomeScreen.routeName: (context) => HomeScreen(),
        LoginScreen.routeName: (context) => LoginScreen(),
        RigisterScreen.routeName: (context) => RigisterScreen(),
        CreateEventScreen.routeName: (context) => CreateEventScreen(),
        UpdateEvent.routeName: (context) => UpdateEvent(),
        OneScreen.routeName: (context) => OneScreen(),
      },
      initialRoute: widget.seenIntro ? LoginScreen.routeName :  '/',

      theme: AppThem.lightTheme,
      darkTheme: AppThem.darkTheme,
      themeMode: settingsProviders.themeMode,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(settingsProviders.languageCade),
    );
  }
}
