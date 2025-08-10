import 'package:event_app/firebase-serviec.dart';
import 'package:event_app/models/cotegery_models.dart';
import 'package:event_app/models/event_model.dart';
import 'package:event_app/providers/evenrs_providers.dart';
import 'package:event_app/tabs/home/home_header.dart';
import 'package:event_app/widgets/event_item.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeTab extends StatelessWidget {


  
  
  @override
  Widget build(BuildContext context) {
  EvenrsProviders evenrsProviders =  Provider.of<EvenrsProviders>(context);

    return Column(children: [
      HomeHeader() , 

      SizedBox(height: 16,),

      
    
    Expanded(
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (_,index)=> EventItem(evenrsProviders.desplayEvents[index]),
       separatorBuilder: (_,_)=>SizedBox(height: 16,),
        itemCount: evenrsProviders.desplayEvents.length),
    )
    
    ],
    
    
    );
  }
}