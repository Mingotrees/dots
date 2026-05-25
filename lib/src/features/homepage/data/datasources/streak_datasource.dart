import 'package:dots/src/features/homepage/data/models/monthly_streak_model.dart';
import 'package:dots/src/features/homepage/data/models/streak_overview_model.dart';
import 'package:dots/src/features/homepage/domain/entities/streak_day.dart';

abstract class StreakDatasource {
	Future<List<StreakDay>> getRecentDays({required int days});

	Future<MonthlyStreakModel?> getMonth({
		required String userId,
		required String yearMonth,
	});

	Future<StreakOverviewModel> getOverview({required String userId});

	Future<void> validateStreakOnAppOpen({DateTime? now});

	Future<void> recordActiveSession({
		required String userId,
		required DateTime activeDate,
		required int focusMinutes,
	});
}


