import '../repositories/streak_repository.dart';

class ValidateStreakOnAppOpen {
  final StreakRepository _repository;

  const ValidateStreakOnAppOpen(this._repository);

  Future<void> call({DateTime? now}) async {
    await _repository.validateStreakOnAppOpen(now: now);
  }
}
