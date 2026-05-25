import '../../domain/repositories/notification_repository.dart';
import '../datasources/notification_datasource.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationDatasource _datasource;

  NotificationRepositoryImpl(this._datasource);

  @override
  Future<void> initialize(String uid) {
    return _datasource.initialize(uid);
  }

  @override
  Future<void> setPushEnabled(String uid, bool enabled) {
    return _datasource.setPushEnabled(uid, enabled);
  }

  @override
  Future<void> setWeeklySummaryEnabled(String uid, bool enabled) {
    return _datasource.setWeeklySummaryEnabled(uid, enabled);
  }
}
