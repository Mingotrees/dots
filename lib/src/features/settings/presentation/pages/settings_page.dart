import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/authentication/authentication.dart';
import 'package:dots/src/features/authentication/presentation/bloc/user_profile_cubit.dart';
import 'package:dots/src/features/authentication/presentation/bloc/user_profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../domain/usecases/get_settings_preferences.dart';
import '../../domain/usecases/initialize_notifications.dart';
import '../../domain/usecases/update_push_notifications.dart';
import '../../domain/usecases/update_settings_preferences.dart';
import '../../domain/usecases/update_weekly_summary.dart';
import '../cubit/settings_cubit.dart';
import '../cubit/settings_state.dart';
import '../widgets/card_container.dart';
import '../widgets/logout_button.dart';
import '../widgets/nav_tile.dart';
import '../widgets/profile_card.dart';
import '../widgets/section_label.dart';
import '../widgets/settings_header.dart';
import '../widgets/show_coming_soon.dart';
import '../widgets/toggle_tile.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SettingsCubit(
        getSettingsPreferences: context.read<GetSettingsPreferences>(),
        updateSettingsPreferences: context.read<UpdateSettingsPreferences>(),
        initializeNotifications: context.read<InitializeNotifications>(),
        updatePushNotifications: context.read<UpdatePushNotifications>(),
        updateWeeklySummary: context.read<UpdateWeeklySummary>(),
      )..load(),
      child: const _SettingsView(),
    );
  }
}

class _SettingsView extends StatelessWidget {
  const _SettingsView();

  @override
  Widget build(BuildContext context) {
    return AppGradientBackground(
      backgroundType: 2,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: BlocBuilder<SettingsCubit, SettingsState>(
            builder: (context, state) {
              final userState = context.read<UserProfileCubit>().state;
              final uid = userState is UserProfileLoaded
                  ? userState.profile.uid
                  : null;

              if (uid != null) {
                context.read<SettingsCubit>().initializeForUser(uid);
              }

              return ListView(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 120),
                children: [
                  SettingsHeader(onBack: () => context.pop()),
                  const Gap(20),
                  const ProfileCard(),
                  const Gap(22),
                  const SectionLabel(text: 'NOTIFICATIONS'),
                  const Gap(10),
                  CardContainer(
                    child: Column(
                      children: [
                        ToggleTile(
                          icon: Icons.notifications_none,
                          title: 'Push Notifications',
                          value: state.preferences.pushNotifications,
                          onChanged: (value) {
                            if (uid == null) return;
                            context
                                .read<SettingsCubit>()
                                .setPushNotifications(uid, value);
                          },
                        ),
                        const Divider(height: 1, color: Color(0xFF1C2E4F)),
                        ToggleTile(
                          icon: Icons.mail_outline,
                          title: 'Weekly Performance Summary',
                          value: state.preferences.weeklySummary,
                          onChanged: (value) {
                            if (uid == null) return;
                            context
                                .read<SettingsCubit>()
                                .setWeeklySummary(uid, value);
                          },
                        ),
                      ],
                    ),
                  ),
                  const Gap(22),
                  const SectionLabel(text: 'ACCOUNT MANAGEMENT'),
                  const Gap(10),
                  CardContainer(
                    child: Column(
                      children: [
                        NavTile(
                          icon: Icons.person_outline,
                          title: 'Change Username',
                          onTap: () => context.push('/settings/username'),
                        ),
                        const Divider(height: 1, color: Color(0xFF1C2E4F)),
                        NavTile(
                          icon: Icons.lock_outline,
                          title: 'Change Password',
                          onTap: () => showComingSoon(context),
                        ),
                        const Divider(height: 1, color: Color(0xFF1C2E4F)),
                        NavTile(
                          icon: Icons.delete_outline,
                          title: 'Delete Account',
                          titleColor: const Color(0xFFFF6B6B),
                          onTap: () => showComingSoon(context),
                        ),
                      ],
                    ),
                  ),
                  const Gap(22),
                  // const SectionLabel(text: 'SUPPORT'),
                  // const Gap(10),
                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: SupportButton(
                  //         icon: Icons.help_outline,
                  //         label: 'Help Center',
                  //         onTap: () => showComingSoon(context),
                  //       ),
                  //     ),
                  //     const Gap(12),
                  //     Expanded(
                  //       child: SupportButton(
                  //         icon: Icons.support_agent,
                  //         label: 'Contact Us',
                  //         onTap: () => showComingSoon(context),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  // const Gap(18),
                  LogoutButton(
                    onTap: () {
                      context.read<AuthBloc>().add(const AuthSignOutRequested());
                    },
                  ),
                  const Gap(12),
                  Center(
                    child: Text(
                      'Version 1.0.0 • Early Release',
                      style: GoogleFonts.inter(
                        color: Colors.white.withOpacity(0.45),
                        fontSize: 11,
                      ),
                    ),
                  ),
                  if (state.errorMessage != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        state.errorMessage!,
                        style: const TextStyle(color: Colors.redAccent),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
