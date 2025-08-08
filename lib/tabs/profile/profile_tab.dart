import 'dart:ffi';

import 'package:event_app/app_them.dart';
import 'package:event_app/tabs/profile/profile_header.dart';
import 'package:flutter/material.dart';

class ProfileTab extends StatelessWidget {
  List<Language> languages = [
    Language(code: 'En', languageName: 'Englash'),
    Language(code: 'Ar', languageName: 'العربية'),
  ];

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProfileHeader(),
        SizedBox(height: 24),

        Padding(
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
                      color: AppThem.black,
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
                  value: 'En',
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
                  onChanged: (value) {},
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
                      color: AppThem.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Switch(value: true, onChanged: (value){} ,
                  activeTrackColor: AppThem.primaryColor,
                  
                  ),
                ],
              ),

              SizedBox(height: 16),
            ],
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
