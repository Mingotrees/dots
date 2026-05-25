import 'package:bloc/bloc.dart';
import '../../homepage.dart';

class HomePageBloc extends Bloc<HomePageEvent, HomePageState> {
  final GetStreakSummary _getStreakSummary;
  final ValidateStreakOnAppOpen _validateStreakOnAppOpen;

  HomePageBloc(
    this._getStreakSummary,
    this._validateStreakOnAppOpen,
  ) : super(const HomePageInitial()) {
    on<LoadStreakSummary>(_onHomeStreakLoadRequested);
  }

  Future<void> _onHomeStreakLoadRequested(
    LoadStreakSummary event,
    Emitter<HomePageState> emit,
  ) async {
    emit(const HomePageLoading());
    try {
      await _validateStreakOnAppOpen();
    } catch (_) {
      // Validation should not block the UI if it fails.
    }

    try {
      final summary = await _getStreakSummary();
      emit(HomePageLoaded(streakSummary: summary));
    } catch (_) {
      emit(const HomePageError());
    }
  }
}