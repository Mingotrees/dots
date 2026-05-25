import '../repositories/notification_repository.dart';

class UpdatePushNotifications {
  final NotificationRepository _repository;

  UpdatePushNotifications(this._repository);

  Future<void> call(String uid, bool enabled) {
    return _repository.setPushEnabled(uid, enabled);
  }
}
