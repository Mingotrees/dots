import '../../domain/entities/leaderboard_entry.dart';

abstract class SocialsState {
  const SocialsState();
}

class SocialsInitial extends SocialsState {
  const SocialsInitial();
}

class SocialsLoading extends SocialsState {
  const SocialsLoading();
}

class SocialsLoaded extends SocialsState {
  final List<LeaderboardEntry> leaderboard;
  final LeaderboardEntry currentUser;
  final int friendsCount;

  const SocialsLoaded({
    required this.leaderboard,
    required this.currentUser,
    required this.friendsCount,
  });
}

class SocialsError extends SocialsState {
  final String message;

  const SocialsError(this.message);
}
