import 'package:event_app/firebase-serviec.dart';
import 'package:event_app/models/cotegery_models.dart';
import 'package:event_app/models/event_model.dart';
import 'package:flutter/material.dart';

class EvenrsProviders with ChangeNotifier {
  List<EventModel> allEvents= [];
List<EventModel> desplayEvents= [];
List<EventModel> favouriteEvents= [];


Future<void> getEvents()async{
   allEvents = await FirebaseServiec.getEvents();
   desplayEvents =allEvents;
  notifyListeners();
  }


  void fliterEvents(CotegeryModels? cotegery){
   if(cotegery == null){
desplayEvents =allEvents;
   }else{
     desplayEvents = allEvents.where((events) => events.cotegery == cotegery).toList();
   }
    notifyListeners();
  }




void filterFavouriteEvents(List<String> favIds) {

  favouriteEvents = allEvents.where((event) => favIds.contains(event.id)).toList();
  notifyListeners();
} 


} 