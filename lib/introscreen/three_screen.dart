import 'package:event_app/app_them.dart';
import 'package:event_app/providers/setiings_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class ThreeScreen extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
        SetiingsProviders settingsProviders = Provider.of<SetiingsProviders>(
      context, listen: false,
    );
    TextTheme textTheme = Theme.of(context).textTheme;
    double heightSize = MediaQuery.of(context).size.height;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            settingsProviders.isDarkMode ?
                'assets/image/intro_three_dark.png' :
            
            'assets/image/introthree.png' ,
            height: heightSize * 0.5,
            fit: BoxFit.contain,
          ),
          SizedBox(height: 20),
          Text(
            'Effortless Event Planning',
            style: textTheme.labelLarge?.copyWith(
              color: AppThem.primaryColor,
            ),
          ),
          SizedBox(height: 20),
          Text("Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we’ve got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.",
            style: textTheme.titleMedium!.copyWith(
              color: settingsProviders.isDarkMode ? AppThem.wihte : AppThem.black,
              fontSize: 18
              ))
        ],
      ),
    );
  }
}