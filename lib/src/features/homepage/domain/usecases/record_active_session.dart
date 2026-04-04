import '../repositories/streak_repository.dart';

class RecordActiveSession {
  const RecordActiveSession(this._repository);

  final StreakRepository _repository;

  Future<void> call({
    required String userId,
    required DateTime activeDate,
    required int focusMinutes,
  }) {
    return _repository.recordActiveSession(
      userId: userId,
      activeDate: activeDate,
      focusMinutes: focusMinutes,
    );
  }
}
