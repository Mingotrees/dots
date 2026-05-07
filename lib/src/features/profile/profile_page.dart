import 'package:dots/src/common_widgets/common_widgets.dart';
import 'package:dots/src/features/profile/presentation/presentation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileTabBloc()..add(const ProfileInitialLoadRequested()),
      child: const _ProfilePageView(),
    );
  }
}

class _ProfilePageView extends StatelessWidget {
  const _ProfilePageView();

  @override
  Widget build(BuildContext context) {
    const horizontalPadding = 30.0;

    return BlocBuilder<ProfileTabBloc, ProfileTabState>(
      builder: (context, state) {
        if (state.isLoading) {
          return Scaffold(
            body: AppGradientBackground(
              backgroundType: 2,
              child: Skeletonizer(
                enabled: true,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const Gap(96),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: horizontalPadding,
                        ),
                        child: Container(
                          height: 520,
                          decoration: BoxDecoration(
                            color: const Color(0xff000F22),
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }

        return Scaffold(
          body: AppGradientBackground(
            backgroundType: 2,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(96),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 74,
                          width: 74,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                        const Gap(16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'John Doe',
                                style: GoogleFonts.inter(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const Gap(4),
                              Row(
                                children: [
                                  Text(
                                    '12 followers',
                                    style: GoogleFonts.inter(
                                      color: const Color.fromRGBO(
                                        255,
                                        255,
                                        255,
                                        0.85,
                                      ),
                                      fontSize: 13,
                                    ),
                                  ),
                                  const Gap(8),
                                  Text(
                                    '·',
                                    style: GoogleFonts.inter(
                                      color: const Color.fromRGBO(
                                        255,
                                        255,
                                        255,
                                        0.85,
                                      ),
                                    ),
                                  ),
                                  const Gap(8),
                                  Text(
                                    '3 following',
                                    style: GoogleFonts.inter(
                                      color: const Color.fromRGBO(
                                        255,
                                        255,
                                        255,
                                        0.85,
                                      ),
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Gap(30),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: SizedBox(
                      height: 34,
                      child: Stack(
                        children: [
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: Container(
                              height: 1,
                              color: const Color.fromRGBO(
                                255,
                                255,
                                255,
                                0.5,
                              ),
                            ),
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              _profileTab(
                                context,
                                'Activities',
                                tab: ProfileTab.activities,
                                isActive:
                                    state.selectedTab == ProfileTab.activities,
                              ),
                              const Gap(20),
                              Transform.translate(
                                offset: const Offset(0, 1),
                                child: _profileTab(
                                  context,
                                  'Statistics',
                                  tab: ProfileTab.statistics,
                                  isActive:
                                      state.selectedTab ==
                                      ProfileTab.statistics,
                                ),
                              ),
                              const Gap(20),
                              _profileTab(
                                context,
                                'Friends',
                                tab: ProfileTab.friends,
                                isActive:
                                    state.selectedTab == ProfileTab.friends,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Gap(20),
                  IndexedStack(
                    index: state.selectedTab.index,
                    children: [
                      ProfilePageActivities(isLoading: false),
                      ProfilePageStatistics(isLoading: false),
                      ProfilePageFriends(isLoading: false),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

Widget _profileTab(
  BuildContext context,
  String label, {
  required ProfileTab tab,
  required bool isActive,
}) {
  return GestureDetector(
    onTap: () => context.read<ProfileTabBloc>().add(ProfileTabChanged(tab)),
    child: Container(
      padding: const EdgeInsets.only(bottom: 12),
      decoration: isActive
          ? const BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.white, width: 1)),
            )
          : null,
      child: Text(
        label,
        style: GoogleFonts.inter(
          color: isActive
              ? Colors.white
              : const Color.fromRGBO(255, 255, 255, 0.5),
          fontSize: 14,
          fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
    ),
  );
}
