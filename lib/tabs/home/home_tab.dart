import 'package:event_app/firebase-serviec.dart';
import 'package:event_app/models/cotegery_models.dart';
import 'package:event_app/models/event_model.dart';
import 'package:event_app/tabs/home/home_header.dart';
import 'package:event_app/widgets/event_item.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class HomeTab extends StatefulWidget {


  
  
  @override
  State<HomeTab> createState() => _HomeTabState();
}


class _HomeTabState extends State<HomeTab> {
   
List<EventModel> allEvents= [];
List<EventModel> desplayEvents= [];

@override
  void initState() {
    super.initState();
     getEvents();
  }

  @override
  Widget build(BuildContext context) {

    return Column(children: [
      HomeHeader(fliterEvents: fliterEvents,) , 

      SizedBox(height: 16,),

      
    
    Expanded(
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (_,index)=> EventItem(desplayEvents[index]),
       separatorBuilder: (_,_)=>SizedBox(height: 16,),
        itemCount: desplayEvents.length),
    )
    
    ],
    
    
    );
  }

    Future<void> getEvents()async{
   allEvents = await FirebaseServiec.getEvents();
   desplayEvents =allEvents;
   setState(() {
     
   });
  }


  void fliterEvents(CotegeryModels? cotegery){
   if(cotegery == null){
desplayEvents =allEvents;
   }else{
     desplayEvents = allEvents.where((events) => events.cotegery == cotegery).toList();
   }
    setState(() {
      
    });
  }
}