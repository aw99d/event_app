import 'package:event_app/app_them.dart';
import 'package:event_app/providers/setiings_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class TwoScreen extends StatelessWidget {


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
                'assets/image/intro_one_dark.png' :
            
            'assets/image/introone.png' ,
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
          SizedBox(height: 20),
          Text("Dive into a world of events crafted to fit your unique interests. Whether you're into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.",
            style: textTheme.titleMedium!.copyWith(
              color: settingsProviders.isDarkMode ? AppThem.wihte : AppThem.black,
              fontSize: 18
              ))
        ],
      ),
    );
  }
}