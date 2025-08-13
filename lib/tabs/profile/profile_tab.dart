import 'dart:ffi';

import 'package:event_app/app_them.dart';
import 'package:event_app/auth/login.dart';
import 'package:event_app/firebase-serviec.dart';
import 'package:event_app/l10n/app_localizations.dart';
import 'package:event_app/providers/setiings_providers.dart';
import 'package:event_app/providers/user_provider.dart';
import 'package:event_app/tabs/profile/profile_header.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileTab extends StatelessWidget {
  List<Language> languages = [
    Language(code: 'en', languageName: 'Englash'),
    Language(code: 'ar', languageName: 'العربية'),
  ];

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    SetiingsProviders settingsProviders = Provider.of<SetiingsProviders>(
      context,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProfileHeader(),
        SizedBox(height: 24),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Language',
                      style: textTheme.titleLarge!.copyWith(
                        color:
                            settingsProviders.isDarkMode
                                ? AppThem.wihte
                                : AppThem.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16),

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppThem.primaryColor),
                      ),
                      child: DropdownButton(
                        value: settingsProviders.languageCade,
                        items:
                            languages
                                .map(
                                  (Language) => DropdownMenuItem(
                                    value: Language.code,
                                    child: Text(
                                      Language.languageName,
                                      style: textTheme.titleMedium!.copyWith(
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
                    ),
                  ],
                ),

                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Them',
                      style: textTheme.titleLarge!.copyWith(
                        color:
                            settingsProviders.isDarkMode
                                ? AppThem.wihte
                                : AppThem.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Switch(
                      value: settingsProviders.isDarkMode,
                      onChanged: (isDark) {
                        settingsProviders.changetheme(
                          isDark ? ThemeMode.dark : ThemeMode.light,
                        );
                      },
                      activeTrackColor: AppThem.primaryColor,
                    ),
                  ],
                ),
                Spacer(),
                InkWell(
                  onTap: () {
                    FirebaseServiec.logout().then((_) {
                      Navigator.of(context)
                          .pushReplacementNamed(LoginScreen.routeName)
                          .then(
                            (_) => Provider.of<UserProvider>(
                              context,
                              listen: false,
                            ).updateUserCurrent(null),
                          );
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.only(bottom: 40),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.logout, size: 24, color: AppThem.wihte),
                        SizedBox(width: 8),
                        Text(
                          AppLocalizations.of(context)!.logout,
                          style: textTheme.titleLarge!.copyWith(
                            color: AppThem.wihte,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class Language {
  String code;
  String languageName;

  Language({required this.code, required this.languageName});
}
