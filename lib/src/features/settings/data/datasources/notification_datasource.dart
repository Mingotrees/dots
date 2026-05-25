import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class NotificationDatasource {
  final FirebaseMessaging _messaging;
  final FirebaseFirestore _firestore;
  StreamSubscription<String>? _tokenSub;

  NotificationDatasource({
    FirebaseMessaging? messaging,
    FirebaseFirestore? firestore,
  })  : _messaging = messaging ?? FirebaseMessaging.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  Future<void> initialize(String uid) async {
    await _messaging.requestPermission();
    final token = await _messaging.getToken();
    if (token != null) {
      await _saveToken(uid, token);
    }

    _tokenSub ??= _messaging.onTokenRefresh.listen((newToken) {
      _saveToken(uid, newToken);
    });
  }

  Future<void> setPushEnabled(String uid, bool enabled) async {
    await _firestore.collection('users').doc(uid).set({
      'pushEnabled': enabled,
    }, SetOptions(merge: true));

    if (enabled) {
      await _messaging.subscribeToTopic('push_enabled');
    } else {
      await _messaging.unsubscribeFromTopic('push_enabled');
    }
  }

  Future<void> setWeeklySummaryEnabled(String uid, bool enabled) async {
    await _firestore.collection('users').doc(uid).set({
      'weeklySummaryEnabled': enabled,
    }, SetOptions(merge: true));

    if (enabled) {
      await _messaging.subscribeToTopic('weekly_summary');
    } else {
      await _messaging.unsubscribeFromTopic('weekly_summary');
    }
  }

  Future<void> _saveToken(String uid, String token) async {
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('tokens')
        .doc(token)
        .set({
      'createdAt': FieldValue.serverTimestamp(),
      'platform': describeEnum(defaultTargetPlatform),
    }, SetOptions(merge: true));
  }
}
