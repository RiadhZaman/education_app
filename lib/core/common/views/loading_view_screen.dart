import 'package:education_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class LoadingViewScreen extends StatelessWidget {
  const LoadingViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Center(
        child: CircularProgressIndicator(
          // valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).colorScheme.secondary),
          // Or
          valueColor: AlwaysStoppedAnimation<Color>(context.themeRz.colorScheme.secondary), //Here 'themeRz' comes from 'context_extension.dart' file.
        ),
      ),
    );
  }
}
