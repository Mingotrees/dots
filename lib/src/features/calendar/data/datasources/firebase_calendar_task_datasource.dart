import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:developer' as developer;
import 'package:dots/src/features/calendar/data/datasources/calendar_datasource.dart';
import 'package:dots/src/features/calendar/data/models/calendar_task_model.dart';
import 'package:dots/src/features/calendar/data/models/task_tab_model.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;

class FirebaseCalendarTaskDatasource implements CalendarDatasource {
  FirebaseCalendarTaskDatasource({
    FirebaseFirestore? firestore,
    fb.FirebaseAuth? auth,
  }) : _firestore = firestore ?? FirebaseFirestore.instance,
       _auth = auth ?? fb.FirebaseAuth.instance;

  final FirebaseFirestore _firestore;
  final fb.FirebaseAuth _auth;

  CollectionReference<Map<String, dynamic>> get _calendarRoot =>
      _firestore.collection('calendar');

  DocumentReference<Map<String, dynamic>> _userDoc(String userId) =>
      _calendarRoot.doc(userId);

  CollectionReference<Map<String, dynamic>> _tasksRef(String userId) =>
      _userDoc(userId).collection('tasks');

  CollectionReference<Map<String, dynamic>> _tabsRef(String userId) =>
      _userDoc(userId).collection('tabs');

  String _dateKey(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  String _monthKey(int year, int month) {
    final y = year.toString().padLeft(4, '0');
    final m = month.toString().padLeft(2, '0');
    return '$y-$m';
  }

  String? get _uid => _auth.currentUser?.uid;

  List<TaskTabModel> _defaultTabs(DateTime now) {
    return [
      TaskTabModel(
        id: 'all',
        tabName: 'All',
        sortOrder: 0,
        isSystem: true,
        createdAt: now,
        updatedAt: now,
      ),
      TaskTabModel(
        id: 'completed',
        tabName: 'Completed',
        sortOrder: 1,
        isSystem: true,
        createdAt: now,
        updatedAt: now,
      ),
    ];
  }

  Future<void> _ensureDefaultTabs(String userId) async {
    final now = DateTime.now();
    final defaults = _defaultTabs(now);
    final batch = _firestore.batch();

    for (final tab in defaults) {
      batch.set(
        _tabsRef(userId).doc(tab.id),
        tab.toMap(),
        SetOptions(merge: true),
      );
    }

    try {
      await batch.commit();
    } on FirebaseException catch (error, stackTrace) {
      if (error.code != 'permission-denied') rethrow;
      developer.log(
        'Skipping default tab initialization due to Firestore permission-denied.',
        name: 'FirebaseCalendarTaskDatasource',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  Map<String, dynamic> _withDocId(String docId, Map<String, dynamic>? data) {
    final map = <String, dynamic>{...(data ?? const <String, dynamic>{})};
    map['id'] = (map['id'] ?? docId) as String;
    return map;
  }

  @override
  Future<List<CalendarTaskModel>> getTasksForMonth({
    required int year,
    required int month,
  }) async {
    final userId = _uid;
    if (userId == null) return const [];

    final prefix = _monthKey(year, month);
    final snapshot = await _tasksRef(userId)
        .where('dateKey', isGreaterThanOrEqualTo: '$prefix-01')
        .where('dateKey', isLessThanOrEqualTo: '$prefix-31')
        .orderBy('dateKey')
        .get();

    return snapshot.docs
        .map((doc) => CalendarTaskModel.fromMap(_withDocId(doc.id, doc.data())))
        .toList();
  }

  @override
  Future<List<CalendarTaskModel>> getTasksForDate({
    required DateTime date,
    String? tabId,
    bool includeCompleted = true,
  }) async {
    final userId = _uid;
    if (userId == null) return const [];

    Query<Map<String, dynamic>> query = _tasksRef(
      userId,
    ).where('dateKey', isEqualTo: _dateKey(date));

    if (tabId != null && tabId.isNotEmpty && tabId != 'all') {
      query = query.where('tabId', isEqualTo: tabId);
    }

    if (!includeCompleted) {
      query = query.where('isCompleted', isEqualTo: false);
    }

    final snapshot = await query.orderBy('createdAt').get();

    return snapshot.docs
        .map((doc) => CalendarTaskModel.fromMap(_withDocId(doc.id, doc.data())))
        .toList();
  }

  @override
  Future<void> upsertTask(CalendarTaskModel task) async {
    final userId = _uid;
    if (userId == null) return;

    final now = DateTime.now();
    final payload = {
      ...task.toMap(),
      'updatedAt': Timestamp.fromDate(now),
      'createdAt': Timestamp.fromDate(task.createdAt),
    };

    await _tasksRef(userId).doc(task.id).set(payload, SetOptions(merge: true));
  }

  @override
  Future<void> deleteTask(String taskId) async {
    final userId = _uid;
    if (userId == null) return;
    await _tasksRef(userId).doc(taskId).delete();
  }

  @override
  Future<void> setTaskCompletion({
    required String taskId,
    required bool isCompleted,
  }) async {
    final userId = _uid;
    if (userId == null) return;

    await _tasksRef(userId).doc(taskId).set({
      'isCompleted': isCompleted,
      'updatedAt': Timestamp.fromDate(DateTime.now()),
    }, SetOptions(merge: true));
  }

  @override
  Future<List<TaskTabModel>> getTabs() async {
    final userId = _uid;
    if (userId == null) return const [];

    await _ensureDefaultTabs(userId);

    final snapshot = await _tabsRef(userId).orderBy('sortOrder').get();
    return snapshot.docs
        .map((doc) => TaskTabModel.fromMap(_withDocId(doc.id, doc.data())))
        .toList();
  }

  @override
  Future<void> createTab(TaskTabModel tab) async {
    final userId = _uid;
    if (userId == null) return;

    final now = DateTime.now();
    final tabId = tab.id.isEmpty ? _tabsRef(userId).doc().id : tab.id;
    final payload = {
      ...tab.toMap(),
      'id': tabId,
      'createdAt': Timestamp.fromDate(tab.createdAt ?? now),
      'updatedAt': Timestamp.fromDate(now),
    };

    await _tabsRef(userId).doc(tabId).set(payload, SetOptions(merge: true));
  }

  @override
  Future<void> deleteTab(String tabId) async {
    final userId = _uid;
    if (userId == null) return;
    await _tabsRef(userId).doc(tabId).delete();
  }

  @override
  Future<void> renameTab({
    required String fromTabId,
    required String toTabId,
  }) async {
    final userId = _uid;
    if (userId == null) return;

    final fromRef = _tabsRef(userId).doc(fromTabId);
    final fromSnap = await fromRef.get();
    if (!fromSnap.exists) return;

    final data = fromSnap.data() ?? <String, dynamic>{};
    await _tabsRef(userId).doc(toTabId).set({
      ...data,
      'id': toTabId,
      'updatedAt': Timestamp.fromDate(DateTime.now()),
    }, SetOptions(merge: true));

    if (fromTabId != toTabId) {
      await moveTasksToTab(fromTabId: fromTabId, toTabId: toTabId);
      await fromRef.delete();
    }
  }

  @override
  Future<void> moveTasksToTab({
    required String fromTabId,
    required String toTabId,
  }) async {
    final userId = _uid;
    if (userId == null || fromTabId == toTabId) return;

    final snapshot = await _tasksRef(
      userId,
    ).where('tabId', isEqualTo: fromTabId).get();
    if (snapshot.docs.isEmpty) return;

    final batches = <WriteBatch>[];
    WriteBatch batch = _firestore.batch();
    var count = 0;

    for (final doc in snapshot.docs) {
      batch.set(doc.reference, {
        'tabId': toTabId,
        'updatedAt': Timestamp.fromDate(DateTime.now()),
      }, SetOptions(merge: true));

      count += 1;
      if (count == 450) {
        batches.add(batch);
        batch = _firestore.batch();
        count = 0;
      }
    }

    if (count > 0) {
      batches.add(batch);
    }

    for (final b in batches) {
      await b.commit();
    }
  }
}
