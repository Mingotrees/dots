import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_profile_statistics.dart';
import 'profile_statistics_state.dart';

class ProfileStatisticsCubit extends Cubit<ProfileStatisticsState> {
  final GetProfileStatistics getProfileStatistics;

  ProfileStatisticsCubit({required this.getProfileStatistics})
    : super(const ProfileStatisticsState());

  Future<void> load() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    try {
      final statistics = await getProfileStatistics();

      emit(state.copyWith(isLoading: false, statistics: statistics));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}
