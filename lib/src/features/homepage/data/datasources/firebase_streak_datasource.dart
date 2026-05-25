import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dots/src/features/homepage/data/models/monthly_streak_model.dart';
import 'package:dots/src/features/homepage/data/models/streak_overview_model.dart';
import 'package:dots/src/features/homepage/domain/entities/streak_day.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import './streak_datasource.dart';

class FirebaseStreakDatasource implements StreakDatasource {
  FirebaseStreakDatasource({
    FirebaseFirestore? firestore,
    fb.FirebaseAuth? auth,
  }) : _firestore = firestore ?? FirebaseFirestore.instance,
       _auth = auth ?? fb.FirebaseAuth.instance;

  final FirebaseFirestore _firestore;
  final fb.FirebaseAuth _auth;

  CollectionReference<Map<String, dynamic>> get _streaks =>
      _firestore.collection('streaks');

  DocumentReference<Map<String, dynamic>> _overviewRef(String userId) =>
      _streaks.doc(userId);

  DocumentReference<Map<String, dynamic>> _monthRef(
    String userId,
    String yearMonth,
  ) => _overviewRef(userId).collection('months').doc(yearMonth);

  DocumentReference<Map<String, dynamic>> _dayRef(
    String userId,
    String yearMonth,
    String dayKey,
  ) => _monthRef(userId, yearMonth).collection('days').doc(dayKey);

  String _yearMonth(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    return '$y-$m';
  }

  DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  String _dayKey(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return 0;
  }

  Map<TimerCategory, int> _parseCategoryMap(dynamic raw) {
    if (raw is! Map) return const {};
    final result = <TimerCategory, int>{};

    for (final cat in TimerCategory.values) {
      final key = cat.name;
      final value = raw[key];
      if (value != null) {
        result[cat] = _toInt(value);
      }
    }
    return result;
  }

  @override
  Future<List<StreakDay>> getRecentDays({required int days}) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null || days <= 0) return const [];

    final now = DateTime.now();
    final dates = List.generate(
      days,
      (i) => _dateOnly(now.subtract(Duration(days: days - 1 - i))),
    );

    final futures = dates.map((date) async {
      final ym = _yearMonth(date);
      final dk = _dayKey(date);
      final snap = await _dayRef(userId, ym, dk).get();
      final data = snap.data() ?? <String, dynamic>{};

      return StreakDay(
        date: date,
        totalFocusMinutes: _toInt(data['totalFocusMinutes']),
        minutesByCategory: _parseCategoryMap(data['minutesByCategory']),
      );
    });

    return Future.wait(futures);
  }

  @override
  Future<MonthlyStreakModel?> getMonth({
    required String userId,
    required String yearMonth,
  }) async {
    final snap = await _monthRef(userId, yearMonth).get();
    if (!snap.exists) return null;
    return MonthlyStreakModel.fromMap(snap.data() ?? <String, dynamic>{});
  }

  @override
  Future<StreakOverviewModel> getOverview({required String userId}) async {
    final snap = await _overviewRef(userId).get();
    if (!snap.exists) {
      return StreakOverviewModel(
        currentStreak: 0,
        longestStreak: 0,
        totalActiveDays: 0,
        totalFocusMinutes: 0,
        lastActiveDate: null,
        updatedAt: null,
      );
    }
    return StreakOverviewModel.fromMap(snap.data() ?? <String, dynamic>{});
  }

	@override
	Future<void> validateStreakOnAppOpen({DateTime? now}) async {
		final userId = _auth.currentUser?.uid;
		if (userId == null) return;

		final snap = await _overviewRef(userId).get();
		if (!snap.exists) return;

		final overview = StreakOverviewModel.fromMap(
			snap.data() ?? <String, dynamic>{},
		);
		final lastActive = overview.lastActiveDate;
		if (lastActive == null) return;

		final today = _dateOnly(now ?? DateTime.now());
		final lastActiveDay = _dateOnly(lastActive);
		final diffDays = today.difference(lastActiveDay).inDays;
		if (diffDays <= 1) return;

		await _overviewRef(userId).set(
			{
				'currentStreak': 0,
				'updatedAt': Timestamp.fromDate(now ?? DateTime.now()),
			},
			SetOptions(merge: true),
		);
	}

  @override
  Future<void> recordActiveSession({
    required String userId,
    required DateTime activeDate,
    required int focusMinutes,
  }) async {
    if (focusMinutes <= 0) return;

    final now = DateTime.now();
    final activeDay = _dateOnly(activeDate);
    final activeDayKey = _dayKey(activeDay);
    final ym = _yearMonth(activeDay);

    final overviewRef = _overviewRef(userId);
    final monthRef = _monthRef(userId, ym);
    final dayRef = _dayRef(userId, ym, activeDayKey);
    final statsRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('statistics')
        .doc('main');

    await _firestore.runTransaction((tx) async {
      final overviewSnap = await tx.get(overviewRef);
      final monthSnap = await tx.get(monthRef);
      final daySnap = await tx.get(dayRef);
      final statsSnap = await tx.get(statsRef);
      final statsData = statsSnap.data() ?? <String, dynamic>{};

      final overview = StreakOverviewModel.fromMap(
        overviewSnap.data() ?? <String, dynamic>{},
      );
      final month = MonthlyStreakModel.fromMap(
        monthSnap.data() ?? <String, dynamic>{},
      );

      final lastOverviewDay = overview.lastActiveDate == null
          ? null
          : _dateOnly(overview.lastActiveDate!);
      final sameOverviewDay =
          lastOverviewDay != null && _dayKey(lastOverviewDay) == activeDayKey;
      final consecutiveOverviewDay =
          lastOverviewDay != null &&
          activeDay.difference(lastOverviewDay).inDays == 1;

      final newCurrentStreak = sameOverviewDay
          ? overview.currentStreak
          : (consecutiveOverviewDay ? overview.currentStreak + 1 : 1);

      final newLongestStreak = max(overview.longestStreak, newCurrentStreak);

      final newOverview = StreakOverviewModel(
        currentStreak: newCurrentStreak,
        longestStreak: newLongestStreak,
        totalActiveDays: overview.totalActiveDays + (sameOverviewDay ? 0 : 1),
        totalFocusMinutes: overview.totalFocusMinutes + focusMinutes,
        lastActiveDate:
            overview.lastActiveDate == null ||
                activeDate.isAfter(overview.lastActiveDate!)
            ? activeDate
            : overview.lastActiveDate,
        updatedAt: now,
      );

      final lastMonthDay = month.lastActiveDate == null
          ? null
          : _dateOnly(month.lastActiveDate!);
      final sameMonthDay =
          lastMonthDay != null && _dayKey(lastMonthDay) == activeDayKey;
      final consecutiveMonthDay =
          lastMonthDay != null &&
          activeDay.difference(lastMonthDay).inDays == 1;

      final newMonth = MonthlyStreakModel(
        daysActive: month.daysActive + (sameMonthDay ? 0 : 1),
        streakCount: sameMonthDay
            ? month.streakCount
            : (consecutiveMonthDay ? month.streakCount + 1 : 1),
        lastActiveDate:
            month.lastActiveDate == null ||
                activeDate.isAfter(month.lastActiveDate!)
            ? activeDate
            : month.lastActiveDate,
      );

      final dayData = daySnap.data() ?? <String, dynamic>{};
      final existingMinutes = _toInt(dayData['totalFocusMinutes']);

      tx.set(overviewRef, {
        ...newOverview.toMap(),
        'lastActiveDayKey': activeDayKey,
      }, SetOptions(merge: true));

      tx.set(monthRef, {
        ...newMonth.toMap(),
        'updatedAt': Timestamp.fromDate(now),
      }, SetOptions(merge: true));

      tx.set(dayRef, {
        'date': Timestamp.fromDate(activeDay),
        'totalFocusMinutes': existingMinutes + focusMinutes,
        'updatedAt': Timestamp.fromDate(now),
        'minutesByCategory':
            dayData['minutesByCategory'] ?? <String, dynamic>{},
      }, SetOptions(merge: true));

      tx.set(statsRef, {
        'totalActivities': _toInt(statsData['totalActivities']) + 1,
        'totalFriends': _toInt(statsData['totalFriends']),
        'totalStudyTimeMinutes':
            _toInt(statsData['totalStudyTimeMinutes']) + focusMinutes,
        'currentStreak': newCurrentStreak,
        'longestStreak': newLongestStreak,
        'completedSessions': _toInt(statsData['completedSessions']) + 1,
        'updatedAt': Timestamp.fromDate(now),
      }, SetOptions(merge: true));
    });
  }
}

