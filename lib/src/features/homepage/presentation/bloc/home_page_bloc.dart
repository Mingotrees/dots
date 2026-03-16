import 'package:bloc/bloc.dart';
import 'package:dots/src/features/homepage/domain/usecases/get_streak_summary.dart';
import '../../homepage.dart';

class HomePageBloc extends Bloc<HomePageEvent, HomePageState> {
  final GetStreakSummary _getStreakSummary;

  HomePageBloc(this._getStreakSummary) : super(const HomePageInitial()) {
    on<LoadStreakSummary>(_onHomeStreakLoadRequested);
  }

  Future<void> _onHomeStreakLoadRequested(
    LoadStreakSummary event,
    Emitter<HomePageState> emit,
  ) async {
    emit(const HomePageLoading());
    try {
      final summary = await _getStreakSummary();
      emit(HomePageLoaded(streakSummary: summary));
    } catch (_) {
      emit(const HomePageError());
    }
  }
}