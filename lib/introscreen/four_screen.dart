import 'package:event_app/app_them.dart';
import 'package:event_app/providers/setiings_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class FourScreen extends StatelessWidget {
  const FourScreen({super.key});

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
                'assets/image/intro_four_dark.png' :
            
            'assets/image/intro_four_dark.png' ,
            height: heightSize * 0.5,
            fit: BoxFit.contain,
          ),
          SizedBox(height: 20),
          Text(
            'Connect with Friends & Share Moments',
            style: textTheme.labelLarge?.copyWith(
              color: AppThem.primaryColor,
            ),
          ),
          SizedBox(height: 20),
          Text("Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.",
            style: textTheme.titleMedium!.copyWith(
              color:settingsProviders.isDarkMode ? AppThem.wihte : AppThem.black,
              fontSize: 18
              ))
        ],
      ),
    );
  }
}