import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../domain/entities/leaderboard_entry.dart';
import 'socials_header.dart';
import 'socials_podium.dart';
import 'socials_rank_list.dart';
import 'socials_you_card.dart';

class SocialsLoadedView extends StatelessWidget {
  final List<LeaderboardEntry> leaderboard;
  final LeaderboardEntry currentUser;

  const SocialsLoadedView({
    super.key,
    required this.leaderboard,
    required this.currentUser,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 110),
      children: [
        const SocialsHeader(),
        const Gap(26),
        SocialsPodium(topThree: leaderboard.take(3).toList()),
        const Gap(22),
        SocialsYouCard(user: currentUser),
        const Gap(26),
        SocialsRankList(entries: leaderboard.skip(3).toList()),
      ],
    );
  }
}
