import 'package:event_app/app_them.dart';

import 'package:event_app/nav_bar_icons.dart';
import 'package:event_app/tabs/event-screen/create_event_screen.dart';

import 'package:event_app/tabs/home/home_tab.dart';
import 'package:event_app/tabs/love/love_tab.dart';

import 'package:event_app/tabs/map_tab.dart';

import 'package:event_app/tabs/profile/profile_tab.dart';

import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currunetIndex = 0;
List<Widget> tabs = [
  HomeTab(),
  MapTab(),
  LoveTab(),
  ProfileTab(),

];

 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[currunetIndex],
      bottomNavigationBar: BottomAppBar(
    
        shape: CircularNotchedRectangle(),
        notchMargin: 5,
        color: AppThem.primaryColor,
        padding: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child: BottomNavigationBar(
          currentIndex: currunetIndex,
          onTap: (index){
            if(currunetIndex == index) return;
            currunetIndex = index;

            setState(() {
              
            });
        
          },
          elevation: 0,
          items: [
            BottomNavigationBarItem(
              icon: NavBarIcons(imageName: 'home'),
              activeIcon: NavBarIcons(imageName: 'home_active'),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: NavBarIcons(imageName: 'map'),
              activeIcon: NavBarIcons(imageName: ',map_active'),
              label: 'Map'),
                BottomNavigationBarItem(
              icon: NavBarIcons(imageName: 'heart'),
              activeIcon: NavBarIcons(imageName: ',heart_active'),
              label: 'Heart',),
               BottomNavigationBarItem(
              icon: NavBarIcons(imageName: 'user'),
              activeIcon: NavBarIcons(imageName: ',user_active'),
              label: 'User',),
              
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(CreateEventScreen.routeName);
        },
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
