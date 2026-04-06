import 'package:flutter_bloc/flutter_bloc.dart';

import 'profile_tab_event.dart';
import 'profile_tab_state.dart';

class ProfileTabBloc extends Bloc<ProfileTabEvent, ProfileTabState> {
  ProfileTabBloc() : super(const ProfileTabState()) {
    on<ProfileInitialLoadRequested>(_onInitialLoadRequested);
    on<ProfileTabChanged>(_onProfileTabChanged);
  }

  Future<void> _onInitialLoadRequested(
    ProfileInitialLoadRequested event,
    Emitter<ProfileTabState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    await Future<void>.delayed(const Duration(milliseconds: 800));
    emit(state.copyWith(isLoading: false));
  }

  void _onProfileTabChanged(
    ProfileTabChanged event,
    Emitter<ProfileTabState> emit,
  ) {
    emit(state.copyWith(selectedTab: event.selectedTab));
  }
}
