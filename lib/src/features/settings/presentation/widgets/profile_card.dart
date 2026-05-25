import 'package:dots/src/features/authentication/presentation/bloc/user_profile_cubit.dart';
import 'package:dots/src/features/authentication/presentation/bloc/user_profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'card_container.dart';
import 'profile_row.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CardContainer(
      child: BlocBuilder<UserProfileCubit, UserProfileState>(
        builder: (context, state) {
          if (state is UserProfileLoaded) {
            final profile = state.profile;
            return ProfileRow(
              name: profile.username,
              avatarUrl: profile.profilePic,
            );
          }

          return const ProfileRow(
            name: 'Loading',
            avatarUrl: '',
          );
        },
      ),
    );
  }
}
