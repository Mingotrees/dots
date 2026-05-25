import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/authentication/authentication.dart';
import 'package:dots/src/features/profile/domain/entities/entities.dart';
import 'package:dots/src/features/profile/domain/usecases/usecases.dart';
import 'package:dots/src/features/profile/presentation/bloc/bloc.dart';
import 'package:dots/src/features/profile/presentation/cubit/cubit.dart';
import 'package:dots/src/features/profile/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../socials/domain/usecases/send_friend_request.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ProfileTabBloc>(
          create: (_) => ProfileTabBloc()..add(ProfileInitialLoadRequested()),
        ),
        BlocProvider<ProfileStatisticsCubit>(
          create: (context) => ProfileStatisticsCubit(
            getProfileStatistics: context.read<GetProfileStatistics>(),
          )..load(),
        ),
        BlocProvider<ProfileActivitiesCubit>(
          create: (context) => ProfileActivitiesCubit(
            getProfileActivities: context.read<GetProfileActivities>(),
            getPeopleYouMayKnow: context.read<GetPeopleYouMayKnow>(),
            sendFriendRequest: context.read<SendFriendRequest>(),
          )..load(),
        ),
        BlocProvider<ProfileFriendsCubit>(
          create: (context) => ProfileFriendsCubit(
            getFriendRequests: context.read<GetFriendRequests>(),
            getFriends: context.read<GetFriends>(),
            acceptRequestUseCase: context.read<AcceptRequest>(),
            rejectRequestUseCase: context.read<RejectRequest>(),
            removeFriendUseCase: context.read<RemoveFriend>(),
          )..load(),
        ),
      ],
      child: const _ProfilePageView(),
    );
  }
}

class _ProfilePageView extends StatelessWidget {
  const _ProfilePageView();
  @override
  Widget build(BuildContext context) {
    return AppGradientBackground(
      child:  Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: BlocBuilder<UserProfileCubit, UserProfileState>(
            builder: (context, userProfileState) {
              if (userProfileState is UserProfileLoading) {
                return _buildPageSkeleton();
              }
              if (userProfileState is UserProfileError) {
                return Center(
                  child: Text(
                    userProfileState.message,
                    style: const TextStyle(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                );
              }
              if (userProfileState is! UserProfileLoaded) {
                return _buildPageSkeleton();
              }
              final profile = userProfileState.profile;
              return BlocBuilder<ProfileTabBloc, ProfileTabState>(
                builder: (context, tabState) {
                  if (tabState.isLoading) {
                    return _buildPageSkeleton(selectedTab: tabState.selectedTab);
                  }
                  return Column(
                    children: [
                      const Gap(24),
                      BlocBuilder<ProfileFriendsCubit, ProfileFriendsState>(
                        builder: (context, friendsState) {
                          final friendCount = friendsState.errorMessage == null
                              ? friendsState.friends.length
                              : profile.friendsCount;
                          final friendsText =
                              '$friendCount ${friendCount == 1 ? 'friend' : 'friends'}';
                          return ProfileHeader(
                            name: profile.username,
                            friendsText: friendsText,
                            avatarUrl: profile.profilePic,
                            onEditProfileTap: () => context.push('/settings/username'),
                            onSettingsTap: () => context.push('/settings'),
                          );
                        },
                      ),
                      const Gap(24),
                      ProfileTabBar(
                        selectedTab: tabState.selectedTab,
                        onTabSelected: (tab) {
                          context.read<ProfileTabBloc>().add(
                            ProfileTabChanged(tab),
                          );
                        },
                      ),
                      const Gap(24),
                      Expanded(child: _buildSelectedTab(context, tabState)),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSelectedTab(BuildContext context, ProfileTabState tabState) {
    if (tabState.selectedTab == ProfileTab.activities) {
      return BlocBuilder<ProfileActivitiesCubit, ProfileActivitiesState>(
        builder: (context, activitiesState) {
          if (activitiesState.isLoading) {
            return _buildTabSkeleton(ProfileTab.activities);
          }
          if (activitiesState.errorMessage != null) {
            return Center(
              child: Text(
                activitiesState.errorMessage!,
                style: const TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
              ),
            );
          }
          return SingleChildScrollView(
            child: ProfilePageActivities(
              activities: activitiesState.activities,
              suggestions: activitiesState.suggestions,
              isLoading: activitiesState.isLoading,
              sendingRequestIds: activitiesState.sendingRequestIds,
              sentRequestIds: activitiesState.sentRequestIds,
              onAddFriend: (uid) =>
                  context.read<ProfileActivitiesCubit>().addFriend(uid),
            ),
          );
        },
      );
    }
    if (tabState.selectedTab == ProfileTab.statistics) {
      return BlocBuilder<ProfileStatisticsCubit, ProfileStatisticsState>(
        builder: (context, statisticsState) {
          if (statisticsState.isLoading) {
            return _buildTabSkeleton(ProfileTab.statistics);
          }
          if (statisticsState.errorMessage != null) {
            return Center(
              child: Text(
                statisticsState.errorMessage!,
                style: const TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
              ),
            );
          }
          final statistics = statisticsState.statistics;
          return SingleChildScrollView(
            child: ProfilePageStatistics(
              totalHours: (statistics.totalStudyTimeMinutes / 60).round(),
              currentStreak: statistics.currentStreak,
              longestStreak: statistics.longestStreak,
              completedSessions: statistics.completedSessions,
            ),
          );
        },
      );
    }
    return BlocBuilder<ProfileFriendsCubit, ProfileFriendsState>(
      builder: (context, friendsState) {
        if (friendsState.isLoading) {
          return _buildTabSkeleton(ProfileTab.friends);
        }
        if (friendsState.errorMessage != null) {
          return Center(
            child: Text(
              friendsState.errorMessage!,
              style: const TextStyle(color: Colors.white),
              textAlign: TextAlign.center,
            ),
          );
        }
        return SingleChildScrollView(
          child: ProfilePageFriends(
            isLoading: friendsState.isLoading,
            requests: friendsState.requests
                .map(
                  (r) => FriendRequestUiModel(
                    uid: r.uid,
                    name: r.username,
                    subtitle: '${r.mutualCount} mutual friends',
                    timeAgo: r.timeAgoText,
                    avatarUrl: r.profilePic,
                  ),
                )
                .toList(),
            friends: friendsState.friends
                .map(
                  (f) => FriendUiModel(
                    uid: f.uid,
                    name: f.username,
                    subtitle: '',
                    avatarUrl: f.profilePic,
                  ),
                )
                .toList(),
            onAcceptRequest: (uid) {
              context.read<ProfileFriendsCubit>().acceptRequest(uid);
            },
            onRejectRequest: (uid) {
              context.read<ProfileFriendsCubit>().rejectRequest(uid);
            },
            onRemoveFriend: (uid) {
              context.read<ProfileFriendsCubit>().removeFriend(uid);
            },
          ),
        );
      },
    );
  }

  Widget _buildPageSkeleton({ProfileTab? selectedTab}) {
    return Skeletonizer(
      enabled: true,
      child: Column(
        children: [
          const Gap(24),
          const ProfileHeader(
            name: 'Loading',
            friendsText: '0 friends',
            avatarUrl: '',
          ),
          const Gap(24),
          ProfileTabBar(
            selectedTab: selectedTab ?? ProfileTab.activities,
            onTabSelected: (_) {},
          ),
          const Gap(24),
          Expanded(
            child: _buildTabSkeleton(selectedTab ?? ProfileTab.activities),
          ),
        ],
      ),
    );
  }

  Widget _buildTabSkeleton(ProfileTab tab) {
    if (tab == ProfileTab.statistics) {
      return Skeletonizer(
        enabled: true,
        child: SingleChildScrollView(
          child: ProfilePageStatistics(
            totalHours: 99,
            currentStreak: 12,
            longestStreak: 32,
            completedSessions: 120,
          ),
        ),
      );
    }

    if (tab == ProfileTab.friends) {
      return SingleChildScrollView(
        child: ProfilePageFriends(
          isLoading: true,
          requests: const [
            FriendRequestUiModel(
              uid: 'loading-1',
              name: 'Loading',
              subtitle: 'Friend request',
              timeAgo: 'Just now',
              avatarUrl: '',
            ),
            FriendRequestUiModel(
              uid: 'loading-2',
              name: 'Loading',
              subtitle: 'Friend request',
              timeAgo: 'Just now',
              avatarUrl: '',
            ),
          ],
          friends: const [
            FriendUiModel(
              uid: 'loading-3',
              name: 'Loading',
              subtitle: '0 mutual friends',
              avatarUrl: '',
            ),
            FriendUiModel(
              uid: 'loading-4',
              name: 'Loading',
              subtitle: '0 mutual friends',
              avatarUrl: '',
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      child: ProfilePageActivities(
        isLoading: true,
        activities: [
          ProfileActivity(
            id: 'loading-1',
            title: 'Loading',
            description: 'Loading activity',
            type: 'study',
            createdAt: null,
          ),
          ProfileActivity(
            id: 'loading-2',
            title: 'Loading',
            description: 'Loading activity',
            type: 'study',
            createdAt: null,
          ),
        ],
        suggestions: [
          SuggestedUser(
            uid: 'loading-3',
            username: 'Loading',
            profilePic: '',
            mutualCount: 2,
          ),
          SuggestedUser(
            uid: 'loading-4',
            username: 'Loading',
            profilePic: '',
            mutualCount: 2,
          ),
        ],
      ),
    );
  }
}
