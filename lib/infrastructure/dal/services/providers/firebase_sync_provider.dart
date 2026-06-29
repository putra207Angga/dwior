import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:dwior/domain/main.domains.dart';

class FirebaseSyncProvider implements CloudProvider {
  FirebaseFirestore get _firestore {
    try {
      return FirebaseFirestore.instance;
    } catch (e) {
      debugPrint('Firestore not available: $e');
      rethrow;
    }
  }

  @override
  String get name => 'Firebase Firestore';

  @override
  Future<void> syncAll(Map<String, List<dynamic>> data) async {
    final batch = _firestore.batch();

    data.forEach((collection, items) {
      for (var item in items) {
        final docRef = _firestore.collection(collection).doc(item['id']);
        batch.set(docRef, item, SetOptions(merge: true));
      }
    });

    await batch.commit();
  }

  @override
  Future<void> uploadCollection(String collection, List<dynamic> data) async {
    // Firestore batch limit is 500 operations. We'll use 450 to be safe.
    const int batchLimit = 450;

    for (var i = 0; i < data.length; i += batchLimit) {
      final batch = _firestore.batch();
      final end = (i + batchLimit < data.length) ? i + batchLimit : data.length;
      final chunk = data.sublist(i, end);

      for (var item in chunk) {
        final docRef = _firestore.collection(collection).doc(item['id']);
        batch.set(docRef, item, SetOptions(merge: true));
      }

      await batch.commit();
    }
  }

  @override
  Future<List<dynamic>> downloadCollection(String collection) async {
    final snapshot = await _firestore.collection(collection).get();
    return snapshot.docs.map((doc) => doc.data()).toList();
  }

  @override
  Future<bool> testConnection() async {
    try {
      // Check if Firebase is even initialized
      if (Firebase.apps.isEmpty) return false;
      await _firestore.collection('config').doc('status').get();
      return true;
    } catch (_) {
      return false;
    }
  }
}

class NoOpCloudProvider implements CloudProvider {
  @override
  String get name => 'Tidak Aktif';

  @override
  Future<void> syncAll(Map<String, List<dynamic>> data) async {}

  @override
  Future<void> uploadCollection(String collection, List<dynamic> data) async {}

  @override
  Future<List<dynamic>> downloadCollection(String collection) async => [];

  @override
  Future<bool> testConnection() async => true;
}
