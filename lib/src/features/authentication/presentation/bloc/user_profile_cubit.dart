import 'package:dots/src/features/authentication/domain/repositories/user_profile_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'user_profile_state.dart';

class UserProfileCubit extends Cubit<UserProfileState> {
  final UserProfileRepository _repo;

  UserProfileCubit(this._repo) : super(const UserProfileInitial());

  Future<void> loadProfile(String uid) async {
      emit(const UserProfileLoading());
      try {
        final profile = await _repo.readUserProfile(uid);
        if (profile == null) {
          emit(const UserProfileError('Profile not found'));
          return;
        }
        emit(UserProfileLoaded(profile));
      } catch (_) {
        emit(const UserProfileError('Failed to load profile'));
      }
    }

  void clearProfile() => emit(const UserProfileInitial());
}