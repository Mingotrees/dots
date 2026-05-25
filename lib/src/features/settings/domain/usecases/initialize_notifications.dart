import '../repositories/notification_repository.dart';

class InitializeNotifications {
  final NotificationRepository _repository;

  InitializeNotifications(this._repository);

  Future<void> call(String uid) {
    return _repository.initialize(uid);
  }
}
