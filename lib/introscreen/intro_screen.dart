import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:event_app/app_them.dart';
import 'package:event_app/auth/login.dart';
import 'package:event_app/introscreen/one_screen.dart';

import 'package:event_app/providers/setiings_providers.dart';
import 'package:event_app/widgets/defualt_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class IntroScreen extends StatefulWidget {
  static const String routeName = 'intro';

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  List<Language> languages = [
    Language(code: 'en', languageName: 'Englash'),
    Language(code: 'ar', languageName: 'العربية'),
  ];
  @override
  Widget build(BuildContext context) {
    SetiingsProviders settingsProviders = Provider.of<SetiingsProviders>(
      context,
    );
    double widthSize = MediaQuery.of(context).size.width;
    double heightSize = MediaQuery.of(context).size.height;
    TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Column(
          children: [
            Image.asset('assets/image/intro_logo.png'),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(
                  settingsProviders.isDarkMode
                      ? 'assets/image/intro_one_dark.png'
                      : 'assets/image/introone.png',
                  height: heightSize * 0.5,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 20),
                Text(
                  'Personalize Your Experience',
                  style: textTheme.labelLarge?.copyWith(
                    color: AppThem.primaryColor,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style.',
                  style: textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 7,
                ),
                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Language',
                      style: textTheme.labelLarge!.copyWith(
                        color: AppThem.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    DropdownButton(
                      value: settingsProviders.languageCade ?? 'en',
                      items:
                          languages
                              .map(
                                (Language) => DropdownMenuItem(
                                  value: Language.code,
                                  child: Text(
                                    Language.languageName,
                                    style: textTheme.titleMedium?.copyWith(
                                      color: AppThem.primaryColor,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                      onChanged: (languageCade) {
                        if (languageCade == null) return;
                        settingsProviders.languageCadeChange(languageCade);
                      },
                      borderRadius: BorderRadius.circular(16),
                      underline: SizedBox(),
                      iconEnabledColor: AppThem.primaryColor,
                    ),
                  ],
                ),
                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Them',
                      style: textTheme.titleLarge!.copyWith(
                        color: AppThem.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    AnimatedToggleSwitch<int>.size(
                      current: settingsProviders.isDarkMode ? 1 : 0,
                      values: const [0, 1],
                      style: ToggleStyle(
                        borderColor: const Color.fromARGB(0, 59, 2, 2),
                        borderRadius: BorderRadius.circular(10.0),
                        indicatorColor:
                            settingsProviders.isDarkMode
                                ? AppThem.backgroundDark
                                : Colors.amberAccent,
                      ),
                      iconBuilder: (val) {
                        return SvgPicture.asset(
                          val == 0
                              ? 'assets/icons/Sun.svg'
                              : 'assets/icons/Moon.svg',
                          width: 24,
                          height: 24,
                        );
                      },
                      onChanged: (i) {
                        settingsProviders.changetheme(
                          i == 1 ? ThemeMode.dark : ThemeMode.light,
                        );
                        setState(() {});
                      },
                    ),
                  ],
                ),
                SizedBox(height: 40),
                DefualtElevatedButton(
                  label: 'Start Now',
                  onPressed: () async {
                    SharedPreferences prefs =
                        await SharedPreferences.getInstance();
                    await prefs.setBool('intro_seen', true);
                    Navigator.of(context).pushReplacementNamed(OneScreen.routeName);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Language {
  String code;
  String languageName;

  Language({required this.code, required this.languageName});
}
