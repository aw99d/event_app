import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_app/models/cotegery_models.dart';

class EventModel {
  String id;
  String userId;
  CotegeryModels cotegery;
  String title;
  String description;
  DateTime dateTime;

  EventModel({
    this.id = '',
    required this.userId,
    required this.cotegery,
    required this.title,
    required this.dateTime,
    required this.description,
  });

  EventModel.fromJson(Map<String, dynamic> json)
    : this(
        id: json['id'],
        userId: json['userId'],
        cotegery: CotegeryModels.Cotegerys.firstWhere(
          (cotegrty) => cotegrty.id == json['cotegeryId'],
        ),
        title: json['title'],
        description: json['description'],
        dateTime: (json['timestemp'] as Timestamp).toDate(),
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'cotegeryId': cotegery.id,
    'title': title,
    'description': description,
    'timestemp': Timestamp.fromDate(dateTime),
  };
}
