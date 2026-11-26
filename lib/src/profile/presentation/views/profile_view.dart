import 'package:education_app/core/common/widgets/gradient_background.dart';
import 'package:education_app/core/res/media_resources.dart';
import 'package:education_app/src/profile/presentation/refactors/profile_body.dart';
import 'package:education_app/src/profile/presentation/refactors/profile_header.dart';
import 'package:education_app/src/profile/presentation/widgets/profile_app_bar.dart';
import 'package:flutter/material.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      appBar: const ProfileAppBarRz(),
      body: GradientBackgroundRz(
        image: MediaResources.commonBackground,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: const [
            ProfileHeaderRz(),
            SizedBox(height: 20,),
            ProfileBodyRz(),
          ],
        ),
      ),
    );
  }
}

