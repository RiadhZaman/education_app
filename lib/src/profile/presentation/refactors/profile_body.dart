import 'package:education_app/core/common/app/providers/user_provider.dart';
import 'package:education_app/core/res/colours.dart';
import 'package:education_app/core/res/iconly_riz/iconly_light.dart';
import 'package:education_app/src/profile/presentation/widgets/user_info_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileBodyRz extends StatelessWidget {
  const ProfileBodyRz({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: ( _, provider, __ ) {

        final user = provider.user;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [

                Expanded(
                  child: UserInfoCard(
                    infoTitle: 'Courses',
                    infoValue: user!.enrolledCourseIds!.length.toString(),
                    infoThemeColor: Colours.physicsTileColor,
                    infoIcon: const Icon(IconlyLight.document, color: Color(0xFF767DFF),size: 24,),
                  ),
                ),

                const SizedBox(width: 20,),

                Expanded(
                  child: UserInfoCard(
                    infoTitle: 'Score',
                    infoValue: user.points.toString(),
                    infoThemeColor: Colours.languageTileColor,
                    infoIcon: const Icon(IconlyLight.chart, size: 24,),
                  ),
                ),

              ],
            ),

            const SizedBox(height: 20,),

            Row(
              children: [

                Expanded(
                  child: UserInfoCard(
                      infoTitle: 'Followers',
                      infoValue: user.followers!.length.toString(),
                      infoThemeColor: Colours.biologyTileColor,
                      infoIcon: const Icon(IconlyLight.user_1, color: Color(0xFF56AEFF), size: 24,),
                  ),
                ),

                const SizedBox(width: 20,),

                Expanded(
                  child: UserInfoCard(
                    infoTitle: 'Following',
                    infoValue: user.following!.length.toString(),
                    infoThemeColor: Colours.chemistryTileColor,
                    infoIcon: const Icon(IconlyLight.user, color: Color(0xFFFF84AA), size: 24,),
                  ),
                ),

              ],
            ),
          ],
        );
      }
    );
  }
}
