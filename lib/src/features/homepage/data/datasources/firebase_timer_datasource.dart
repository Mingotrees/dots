import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:dots/src/features/homepage/data/datasources/timer_datasource.dart';
import 'package:dots/src/features/homepage/data/models/timer_model.dart';

class FirebaseTimerDatasource implements TimerDatasource {
  final FirebaseFirestore _firestore;
  final fb.FirebaseAuth _auth;

  FirebaseTimerDatasource({FirebaseFirestore? firestore, fb.FirebaseAuth? auth})
    : _firestore = firestore ?? FirebaseFirestore.instance,
      _auth = auth ?? fb.FirebaseAuth.instance;

  String? get _uid => _auth.currentUser?.uid;

  CollectionReference<Map<String, dynamic>> get _timerRoot =>
      _firestore.collection('timers');

  DocumentReference<Map<String, dynamic>> _userDoc(String userId) =>
      _timerRoot.doc(userId);

  CollectionReference<Map<String, dynamic>> _timersRef(String userId) =>
      _userDoc(userId).collection('items');

  Future<void> _ensureDefaultFocusTimer(String userId) async {
    final userRef = _userDoc(userId);
    final userSnapshot = await userRef.get();
    final userData = userSnapshot.data();
    final alreadySeeded = (userData?['timerSeeded'] ?? false) as bool;
    if (alreadySeeded) return;

    final ref = _timersRef(userId);
    final existing = await ref.limit(1).get();
    if (existing.docs.isNotEmpty) {
      await userRef.set({'timerSeeded': true}, SetOptions(merge: true));
      return;
    }

    final now = DateTime.now();
    const focusId = 'focus_default';
    final focusTimer = TimerModel(
      id: focusId,
      title: 'Focus',
      durationSeconds: 1800,
      colorHex: 0xFF4CAF50,
      isDefault: true,
      createdAt: now,
      updatedAt: now,
    );

    await _firestore.runTransaction((tx) async {
      tx.set(ref.doc(focusId), focusTimer.toMap(), SetOptions(merge: true));
      tx.set(userRef, {'timerSeeded': true}, SetOptions(merge: true));
    });
  }

  @override
  Future<void> deleteTimer(String timerId) async {
    final userId = _uid;
    if (userId == null || timerId.isEmpty) return;

    await _timersRef(userId).doc(timerId).delete();
  }

  @override
  Future<List<TimerModel>> getTimers() async {
    final userId = _uid;
    if (userId == null) return const [];

    await _ensureDefaultFocusTimer(userId);

    final snapshot = await _timersRef(userId).orderBy('updatedAt').get();

    final timers =
        snapshot.docs
            .map((doc) => TimerModel.fromMap(doc.data(), fallbackId: doc.id))
            .toList()
          ..sort((a, b) {
            if (a.isDefault != b.isDefault) {
              return a.isDefault ? -1 : 1;
            }
            return b.updatedAt.compareTo(a.updatedAt);
          });

    return timers;
  }

  @override
  Future<void> setDefaultTimer(String timerId) async {
    final userId = _uid;
    if (userId == null || timerId.isEmpty) return;

    final ref = _timersRef(userId);
    final now = DateTime.now();

    await _firestore.runTransaction((tx) async {
      final currentDefault = await ref
          .where('isDefault', isEqualTo: true)
          .get();
      for (final doc in currentDefault.docs) {
        if (doc.id == timerId) continue;
        tx.set(doc.reference, {
          'isDefault': false,
          'updatedAt': Timestamp.fromDate(now),
        }, SetOptions(merge: true));
      }

      tx.set(ref.doc(timerId), {
        'isDefault': true,
        'updatedAt': Timestamp.fromDate(now),
      }, SetOptions(merge: true));
    });
  }

  @override
  Future<void> upsertTimer(TimerModel timer) async {
    final userId = _uid;
    if (userId == null) return;

    final now = DateTime.now();
    final docId = timer.id.isEmpty ? _timersRef(userId).doc().id : timer.id;
    final payload = {
      ...timer.toMap(),
      'id': docId,
      'createdAt': Timestamp.fromDate(timer.createdAt),
      'updatedAt': Timestamp.fromDate(now),
    };

    await _timersRef(userId).doc(docId).set(payload, SetOptions(merge: true));
  }

  @override
  Future<void> unsetDefaultTimer(String timerId) async {
    final userId = _uid;
    if (userId == null || timerId.isEmpty) return;

    await _timersRef(userId).doc(timerId).set({
      'isDefault': false,
      'updatedAt': Timestamp.fromDate(DateTime.now()),
    }, SetOptions(merge: true));
  }
}
