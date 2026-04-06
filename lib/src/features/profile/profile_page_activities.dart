import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfilePageActivities extends StatelessWidget {
  final bool isLoading;

  const ProfilePageActivities({super.key, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    const horizontalPadding = 30.0;
    const headerSize = 27.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Text(
            'People You May Know',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: headerSize,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const Gap(10),
        Skeletonizer(
          enabled: isLoading,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Gap(20),
                _pymk('Django', '12 mutual Friends'),
                _pymk('Candie', '3 mutual Friends'),
                _pymk('Shultz', '1 mutual Friend'),
                _pymk('DerricK', '2 mutual Friends'),
                const Gap(10),
              ],
            ),
          ),
        ),
        const Gap(20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Skeletonizer(
            enabled: isLoading,
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Activities',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: headerSize,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                _activityTab(
                  'Joelyne',
                  'is tripping! Catch them before it gets worse! 🚨',
                  'today',
                ),
                _activityTab(
                  'MingoTreeSmoker',
                  'Has overtaken you in the leaderboards! 👈',
                  '1 day ago',
                ),
                _activityTab(
                  'NoNegaTiveVibes',
                  'Has started locking in! 🔥',
                  '1 day ago',
                ),
                _activityTab(
                  'Sample A',
                  'Text length a: short 🤣',
                  '30 days ago',
                ),
                _activityTab(
                  'Sample B',
                  'Text length b: mecha long enough 🤏',
                  '30 days ago',
                ),
                _activityTab(
                  'Sample C',
                  'Text length c: too long for something, like why bro? 😔',
                  '30 days ago',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

Widget _activityTab(String username, String content, String date) {
  return Container(
    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
    height: 105,
    width: double.infinity,
    decoration: BoxDecoration(
      color: Color.fromRGBO(0, 0, 0, 0.4),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.2),
          spreadRadius: 2,
          blurRadius: 5,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 10,
      children: [
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color: Colors.pink,
          ),
        ),
        Container(
          width: 175,
          padding: EdgeInsets.only(top: 12),
          child: Column(
            spacing: 2,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                username,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight(700),
                ),
              ),
              SizedBox(
                height: 36,
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      content,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 50,
          padding: EdgeInsets.only(top: 17),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                date,
                style: GoogleFonts.inter(
                  color: Colors.white.withValues(alpha: 0.5),
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _pymk(String name, String mutualCount) {
  return Container(
    height: 210,
    width: 175,
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
    decoration: BoxDecoration(
      color: Colors.black.withValues(alpha: 0.3),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.2),
          spreadRadius: 2,
          blurRadius: 5,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 10,
      children: [
        Container(
          height: 65,
          width: 65,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(33),
          ),
        ),
        Column(
          spacing: 2,
          children: [
            Text(
              name,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight(700),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  mutualCount,
                  style: GoogleFonts.inter(color: Colors.white, fontSize: 11),
                ),

                // temporary mutual friends avatar
                Row(
                  spacing: 1,
                  children: [
                    Container(
                      height: 10,
                      width: 10,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    Container(
                      height: 10,
                      width: 10,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    Container(
                      height: 10,
                      width: 10,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        Container(
          height: 35,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Add Friend',
                style: GoogleFonts.inter(
                  color: Colors.black,
                  fontSize: 15,
                  fontWeight: FontWeight(800),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

// Stacked Avatars for Mutual Friends (implement later after masabtan boss)

// class StackedAvatars extends StatelessWidget {
//   final List<String> imageUrls; // network image URLs
//   final double avatarSize;
//   final double overlap;
//   final int maxVisible;

//   const StackedAvatars({
//     super.key,
//     required this.imageUrls,
//     this.avatarSize = 24,
//     this.overlap = 8,
//     this.maxVisible = 3,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final visible = imageUrls.take(maxVisible).toList();
//     final totalWidth = avatarSize + (visible.length - 1) * (avatarSize - overlap);

//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         SizedBox(
//           width: totalWidth,
//           height: avatarSize,
//           child: Stack(
//             children: List.generate(visible.length, (i) {
//               return Positioned(
//                 left: i * (avatarSize - overlap),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     border: Border.all(color: Colors.white, width: 1.5),
//                   ),
//                   child: CircleAvatar(
//                     radius: avatarSize / 2,
//                     backgroundImage: NetworkImage(visible[i]),
//                   ),
//                 ),
//               );
//             }),
//           ),
//         ),
//         const SizedBox(width: 6),
//         const Text(
//           '2 mutual friends',
//           style: TextStyle(fontSize: 13, color: Colors.grey),
//         ),
//       ],
//     );
//   }
// }
