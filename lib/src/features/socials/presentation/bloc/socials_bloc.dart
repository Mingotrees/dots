import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_leaderboard.dart';
import '../../domain/usecases/get_current_user_rank.dart';
import 'socials_event.dart';
import 'socials_state.dart';

class SocialsBloc extends Bloc<SocialsEvent, SocialsState> {
  final GetLeaderboard getLeaderboard;
  final GetCurrentUserRank getCurrentUserRank;

  SocialsBloc({required this.getLeaderboard, required this.getCurrentUserRank})
    : super(const SocialsInitial()) {
    on<LoadSocialsData>(_onLoadSocialsData);
  }

  Future<void> _onLoadSocialsData(
    LoadSocialsData event,
    Emitter<SocialsState> emit,
  ) async {
    emit(const SocialsLoading());

    try {
      final leaderboard = await getLeaderboard();
      final currentUser = await getCurrentUserRank();

      final friendsCount = leaderboard.isEmpty ? 0 : leaderboard.length - 1;

      emit(
        SocialsLoaded(
          leaderboard: leaderboard,
          currentUser: currentUser,
          friendsCount: friendsCount,
        ),
      );
    } catch (e) {
      //emit(SocialsError(message: e.toString()));
    }
  }
}
