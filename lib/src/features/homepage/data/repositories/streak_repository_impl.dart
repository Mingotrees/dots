// Swap the stub datasource below with your real local DB (Isar / sqflite / Drift)
// or remote API call — the domain layer stays untouched either way.

import '../../domain/entities/streak_day.dart';
import '../../domain/repositories/streak_repository.dart';

class StreakRepositoryImpl implements StreakRepository {
  // Inject your real datasource here via constructor
  // final StreakLocalDataSource _local;
  // StreakRepositoryImpl(this._local);

  @override
  Future<List<StreakDay>> getRecentDays({required int days}) async {
    // ── Replace with real datasource call ────────────────────────────
    // final records = await _local.fetchSessions(from: DateTime.now().subtract(Duration(days: days)));
    // return records.map(_toEntity).toList();
    // ─────────────────────────────────────────────────────────────────

    // Stub data for UI development
    final now = DateTime.now();
    final rawMinutes = [
      120, 120, 90, 45, 0, 200, 150,
      60,  0, 0,  80, 180, 30, 110,
      0, 240, 95,  0,  70, 130, 20,
      160, 0,  0,  50, 210, 90, 180,
    ];

    return List.generate(days, (i) {
      final date = now.subtract(Duration(days: days - 1 - i));
      final total = i < rawMinutes.length ? rawMinutes[i] : 0;

      // Distribute minutes across categories proportionally for the stub
      final Map<TimerCategory, int> breakdown = {};
      if (total > 0) {
        breakdown[TimerCategory.deepWork]    = (total * 0.5).round();
        breakdown[TimerCategory.shallowWork] = (total * 0.2).round();
        breakdown[TimerCategory.breakTime]   = (total * 0.2).round();
        breakdown[TimerCategory.exercise]    = (total * 0.1).round();
      }

      return StreakDay(
        date: date,
        totalFocusMinutes: total,
        minutesByCategory: breakdown,
      );
    });
  }
}