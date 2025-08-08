import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CotegeryModels {
  String id;
  String name;
  IconData icon;
  String imageName;


  CotegeryModels({required this.icon , required this.id , required this.imageName , required this.name});

   static List<CotegeryModels> Cotegerys = [
    CotegeryModels(icon: Icons.access_alarm_rounded, id: '1', imageName: 'sport', name: 'Spory'),
    CotegeryModels(icon: Icons.accessibility_new_rounded, id: '2', imageName: 'birthday', name: 'Birthday'),
    CotegeryModels(icon: Icons.meeting_room, id: '3', imageName: 'meeting', name: 'Meeting'),
    CotegeryModels(icon: Icons.games_outlined, id: '4', imageName: 'gaming', name: 'Gaming'),
    CotegeryModels(icon: Icons.ev_station_sharp, id: '5', imageName: 'eating', name: 'Eating'),
    CotegeryModels(icon: Icons.holiday_village_sharp, id: '6', imageName: 'Holoday', name: 'Holoday'),
    CotegeryModels(icon: Icons.accessibility_rounded, id: '7', imageName: 'Exhibition', name: 'Exhibition'),
    CotegeryModels(icon: Icons.work, id: '8', imageName: 'workshap', name: 'WorkShap'),
    CotegeryModels(icon: Icons.menu_book_outlined, id: '9', imageName: 'bookclub', name: 'BookClub'),
   ];
}  