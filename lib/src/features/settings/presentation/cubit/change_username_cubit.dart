import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots/src/features/authentication/domain/usecases/check_username_availability.dart';
import 'package:dots/src/features/authentication/domain/usecases/update_username.dart';

import 'change_username_state.dart';

class ChangeUsernameCubit extends Cubit<ChangeUsernameState> {
  final UpdateUsername updateUsername;
  final CheckUsernameAvailability checkUsernameAvailability;

  ChangeUsernameCubit({
    required this.updateUsername,
    required this.checkUsernameAvailability,
  })
      : super(const ChangeUsernameState());

  Future<void> submit({required String uid, required String username}) async {
    emit(state.copyWith(isSaving: true, errorMessage: null, didSave: false));

    try {
      final isAvailable = await checkUsernameAvailability(username);
      if (!isAvailable) {
        emit(
          state.copyWith(
            isSaving: false,
            errorMessage: 'Username already taken.',
          ),
        );
        return;
      }
      await updateUsername(uid: uid, username: username);
      emit(state.copyWith(isSaving: false, didSave: true));
    } catch (e) {
      emit(state.copyWith(isSaving: false, errorMessage: e.toString()));
    }
  }
}
