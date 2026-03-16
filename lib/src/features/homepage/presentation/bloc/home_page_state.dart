import 'package:equatable/equatable.dart';
import 'package:dots/src/features/homepage/domain/entities/streak_summary.dart';


enum StreakStatus { initial, loading, loaded, error }

abstract class HomePageState extends Equatable {
  const HomePageState();
 
  @override
  List<Object?> get props => [];
}
 
 class HomePageInitial extends HomePageState {
  const HomePageInitial();
}

class HomePageLoading extends HomePageState {
  const HomePageLoading();
}

class HomePageLoaded extends HomePageState {
  final StreakSummary streakSummary;

  const HomePageLoaded({required this.streakSummary});

  @override
  List<Object?> get props => [streakSummary];
}

class HomePageError extends HomePageState {
  const HomePageError();
}

class HomePageStreakLoaded extends HomePageState {
  final StreakSummary streakSummary;
  final StreakStatus streakStatus;

  const HomePageStreakLoaded({
    required this.streakSummary,
    required this.streakStatus,
  });

  @override
  List<Object?> get props => [streakSummary, streakStatus];
}