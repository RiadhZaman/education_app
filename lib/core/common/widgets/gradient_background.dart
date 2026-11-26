import 'package:flutter/material.dart';

class GradientBackgroundRz extends StatelessWidget {
  const GradientBackgroundRz({required this.image, required this.child, super.key,});

  final String image;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints.expand(),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        child: child
      ),
    );
  }
}