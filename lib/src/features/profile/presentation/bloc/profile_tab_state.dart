import 'package:equatable/equatable.dart';

enum ProfileTab { activities, statistics, friends }

class ProfileTabState extends Equatable {
  final ProfileTab selectedTab;
  final bool isLoading;

  const ProfileTabState({
    this.selectedTab = ProfileTab.activities,
    this.isLoading = true,
  });

  ProfileTabState copyWith({ProfileTab? selectedTab, bool? isLoading}) {
    return ProfileTabState(
      selectedTab: selectedTab ?? this.selectedTab,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [selectedTab, isLoading];
}
