import 'package:education_app/core/res/colours.dart';
import 'package:flutter/material.dart';

class RoundedButtonRz extends StatelessWidget {
  const RoundedButtonRz({
    required this.label,
    required this.onPressed,
    this.buttonColor,
    this.labelColor,
    super.key});

  final String label;
  final VoidCallback onPressed;
  final Color? buttonColor;
  final Color? labelColor;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor ?? Colours.primaryColor,
        foregroundColor: labelColor ?? Colors.white,
        maximumSize: const Size(double.maxFinite, 50),
      ),
        onPressed: onPressed,
        child: Text(label)
    );
  }
}
