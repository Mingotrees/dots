import '../repositories/notification_repository.dart';

class UpdateWeeklySummary {
  final NotificationRepository _repository;

  UpdateWeeklySummary(this._repository);

  Future<void> call(String uid, bool enabled) {
    return _repository.setWeeklySummaryEnabled(uid, enabled);
  }
}
