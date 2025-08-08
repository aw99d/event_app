import 'dart:ffi';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_app/models/event_model.dart';

class FirebaseServiec {
  static CollectionReference<EventModel> getEventCollection() =>
      FirebaseFirestore.instance
          .collection('evet')
          .withConverter(
            fromFirestore:
                (dotSnpshot, _) => EventModel.fromJson(dotSnpshot.data()!),

            toFirestore: (event, _) => event.toJson(),
          );

  static  Future <void> createEvent(EventModel event) {
     CollectionReference<EventModel> eventCollection = getEventCollection();
     DocumentReference <EventModel> doc = eventCollection.doc();
     event.id = doc.id;
     return doc.set(event);
  }

  static Future<List<EventModel>> getEvents() async{
     CollectionReference<EventModel> eventCollection = getEventCollection();
     QuerySnapshot<EventModel> querySnapshot = await eventCollection.orderBy('timestemp').get();
     return querySnapshot.docs.map((dotSnpshot)=> dotSnpshot.data()).toList();

  }
}
