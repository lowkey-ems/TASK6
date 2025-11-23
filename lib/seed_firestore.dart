// ignore_for_file: non_constant_identifier_names, avoid_print

import 'dart:convert';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

Future<void> main(dynamic DefaultFirebaseOptions) async {
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Read JSON file
  final file = File('scripts/seed_data.json');
  final jsonString = await file.readAsString();
  final Map<String, dynamic> seedData = json.decode(jsonString);

  // Seed each collection
  for (final collection in seedData.keys) {
    final List<dynamic> documents = seedData[collection];
    for (final doc in documents) {
      await FirebaseFirestore.instance.collection(collection).add(doc);
      if (kDebugMode) {
        print('Seeded $collection: $doc');
      }
    }
  }

  print('Firestore seeding complete.');
}