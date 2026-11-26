
import 'package:education_app/core/common/widgets/gradient_background.dart';
import 'package:education_app/core/res/media_resources.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class PageUnderConstructionScreen extends StatelessWidget {
  const PageUnderConstructionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackgroundRz(
        image: MediaResources.commonBackground,
        child: Center(
          child: Lottie.asset(MediaResources.underMaintenance, height: 250, width: 250),
        ),
      ),
    );
  }
}
