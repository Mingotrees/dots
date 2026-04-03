import 'package:equatable/equatable.dart';

import 'profile_tab_state.dart';

abstract class ProfileTabEvent extends Equatable {
  const ProfileTabEvent();

  @override
  List<Object?> get props => [];
}

class ProfileInitialLoadRequested extends ProfileTabEvent {
  const ProfileInitialLoadRequested();
}

class ProfileTabChanged extends ProfileTabEvent {
  final ProfileTab selectedTab;

  const ProfileTabChanged(this.selectedTab);

  @override
  List<Object?> get props => [selectedTab];
}
