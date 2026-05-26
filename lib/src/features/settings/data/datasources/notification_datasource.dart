import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationDatasource {
  final FirebaseFirestore _firestore;
  final FlutterLocalNotificationsPlugin _notifications;
  bool _initialized = false;

  NotificationDatasource({
    FirebaseFirestore? firestore,
    FlutterLocalNotificationsPlugin? notifications,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _notifications = notifications ?? FlutterLocalNotificationsPlugin();

  Future<void> initialize(String uid) async {
    if (_initialized) return;
    _initialized = true;
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Asia/Manila'));

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(initSettings);
    await _requestPermissions();

    await _scheduleSmartRemindersForToday(uid);
  }

  Future<void> setPushEnabled(String uid, bool enabled) async {
    await _firestore.collection('users').doc(uid).set({
      'pushEnabled': enabled,
    }, SetOptions(merge: true));

    if (enabled) {
      await _scheduleSmartRemindersForToday(uid);
    } else {
      await _notifications.cancel(_dailyReminderId);
      await _notifications.cancel(_oneDotAwayId);
      await _notifications.cancel(_noCheckInId);
    }
  }

  Future<void> setWeeklySummaryEnabled(String uid, bool enabled) async {
    await _firestore.collection('users').doc(uid).set({
      'weeklySummaryEnabled': enabled,
    }, SetOptions(merge: true));

    if (enabled) {
      await _scheduleWeeklySummary();
    } else {
      await _notifications.cancel(_weeklySummaryId);
    }
  }

  static const _dailyReminderId = 2000;
  static const _oneDotAwayId = 2001;
  static const _noCheckInId = 2002;
  static const _weeklySummaryId = 2010;

  Future<void> _requestPermissions() async {
    await _notifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
    await _notifications
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);
  }

  NotificationDetails _details() {
    const android = AndroidNotificationDetails(
      'dots_reminders',
      'Dots Reminders',
      channelDescription: 'Local reminders and summaries for Dots',
      importance: Importance.high,
      priority: Priority.high,
    );
    const ios = DarwinNotificationDetails();
    return const NotificationDetails(android: android, iOS: ios);
  }

  Future<void> _scheduleWeeklySummary() async {
    final scheduledDate = _nextWeekdayTime(DateTime.monday, 9, 0);
    await _notifications.zonedSchedule(
      _weeklySummaryId,
      'Your weekly summary',
      'See how your week went in Dots.',
      scheduledDate,
      _details(),
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
    );
  }

  Future<void> _scheduleSmartRemindersForToday(String uid) async {
    final now = tz.TZDateTime.now(tz.local);
    final reminderTime = _nextTime(20, 0);
    if (reminderTime.isBefore(now)) {
      await _notifications.cancel(_dailyReminderId);
      await _notifications.cancel(_oneDotAwayId);
      await _notifications.cancel(_noCheckInId);
      return;
    }

    final todayKey = _dateKeyFromDate(now);
    final yearMonth = _yearMonthFromDate(now);

    final tasksSnap = await _firestore
        .collection('calendar')
        .doc(uid)
        .collection('tasks')
        .where('dateKey', isEqualTo: todayKey)
        .get();

    final incomplete = tasksSnap.docs
        .where((doc) => doc.data()['isCompleted'] != true)
        .length;

    final daySnap = await _firestore
        .collection('streaks')
        .doc(uid)
        .collection('months')
        .doc(yearMonth)
        .collection('days')
        .doc(todayKey)
        .get();

    final dayData = daySnap.data() ?? <String, dynamic>{};
    final focusMinutes = (dayData['totalFocusMinutes'] ?? 0) as num;

    if (incomplete == 1) {
      await _notifications.zonedSchedule(
        _oneDotAwayId,
        'One dot away',
        "You're 1 dot away from keeping your streak alive.",
        reminderTime,
        _details(),
        androidAllowWhileIdle: true,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
      return;
    }

    if (incomplete > 0 && focusMinutes == 0) {
      await _notifications.zonedSchedule(
        _noCheckInId,
        'No check-in yet',
        "You haven't checked in today yet.",
        reminderTime,
        _details(),
        androidAllowWhileIdle: true,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
      return;
    }

    if (incomplete > 0) {
      await _notifications.zonedSchedule(
        _dailyReminderId,
        'Daily reminder',
        'Want to finish your last remaining goal?',
        reminderTime,
        _details(),
        androidAllowWhileIdle: true,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
      return;
    }

    await _notifications.cancel(_dailyReminderId);
    await _notifications.cancel(_oneDotAwayId);
    await _notifications.cancel(_noCheckInId);
  }

  tz.TZDateTime _nextTime(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  tz.TZDateTime _nextWeekdayTime(int weekday, int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    while (scheduled.weekday != weekday || scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  String _dateKeyFromDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  String _yearMonthFromDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    return '$y-$m';
  }
}
