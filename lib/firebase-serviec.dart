import 'dart:ffi';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_app/models/event_model.dart';
import 'package:event_app/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseServiec {
  static CollectionReference<EventModel> getEventCollection() =>
      FirebaseFirestore.instance
          .collection('evet')
          .withConverter(
            fromFirestore:
                (dotSnpshot, _) => EventModel.fromJson(dotSnpshot.data()!),

            toFirestore: (event, _) => event.toJson(),
          );

  static CollectionReference<UserModel> getUserCollection() => FirebaseFirestore
      .instance
      .collection('user')
      .withConverter(
        fromFirestore:
            (dotSnpshot, _) => UserModel.fromJson(dotSnpshot.data()!),

        toFirestore: (user, _) => user.toJson(),
      );

  static Future<void> createEvent(EventModel event) {
    CollectionReference<EventModel> eventCollection = getEventCollection();
    DocumentReference<EventModel> doc = eventCollection.doc();
    event.id = doc.id;
    return doc.set(event);
  }

  static Future<List<EventModel>> getEvents() async {
    CollectionReference<EventModel> eventCollection = getEventCollection();
    QuerySnapshot<EventModel> querySnapshot =
        await eventCollection.orderBy('timestemp').get();
    return querySnapshot.docs.map((dotSnpshot) => dotSnpshot.data()).toList();
  }

  static Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    UserCredential credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    UserModel user = UserModel(
      id: credential.user!.uid,
      name: name,
      email: email,
      favouriteIds: [],
    );
    CollectionReference<UserModel> userCollection = getUserCollection();
    await userCollection.doc(user.id).set(user);
    return user;
  }



static Future<UserModel> login(
  {
    required String email,
    required String password,
  }
) async{
  UserCredential credential  = await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);
      CollectionReference<UserModel> userCollection = getUserCollection();
   DocumentSnapshot<UserModel> docSnapshot = await userCollection.doc(credential.user!.uid).get();
  return docSnapshot.data()!;

}

static Future<void> logout()=>FirebaseAuth.instance.signOut();



static Future<void> addEventToFavourite(String eventId) async {
CollectionReference<UserModel> userCollection = getUserCollection();
  DocumentReference<UserModel> userDoc =   userCollection.doc(FirebaseAuth.instance.currentUser!.uid);
  userDoc.update(
    {
      'favouriteIds': FieldValue.arrayUnion([eventId]),
    }
  );
}

static Future<void> removeEventToFavourite(String eventId) async {
CollectionReference<UserModel> userCollection = getUserCollection();
  DocumentReference<UserModel> userDoc =   userCollection.doc(FirebaseAuth.instance.currentUser!.uid);
  userDoc.update(
    {
      'favouriteIds': FieldValue.arrayRemove([eventId]),
    }
  );
}


static Future<void> updateEvent(EventModel event) async {

  CollectionReference<EventModel> eventCollection = getEventCollection();
  DocumentReference<EventModel> doc = eventCollection.doc(event.id);
  return doc.set(event); 
}

static Future<void> deleteEvent(String eventId) async {
  CollectionReference<EventModel> eventCollection = getEventCollection();
  DocumentReference<EventModel> doc = eventCollection.doc(eventId);
  return doc.delete();
}



}
