abstract class NotificationRepository {
  Future<void> initialize(String uid);
  Future<void> setPushEnabled(String uid, bool enabled);
  Future<void> setWeeklySummaryEnabled(String uid, bool enabled);
}
