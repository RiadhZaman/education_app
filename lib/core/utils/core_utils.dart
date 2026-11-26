import 'package:education_app/core/res/colours.dart';
import 'package:flutter/material.dart';

class CoreUtilsRz {

  CoreUtilsRz._();

  static void showSnackBarRz(BuildContext context, {required String message}) {
    ScaffoldMessenger.of(context)
      ..removeCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message, style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colours.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(15),
          ),
          margin: const EdgeInsets.all(10),
        )
      );

  }
}