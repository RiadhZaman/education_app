import 'package:education_app/core/common/widgets/input_field.dart';
import 'package:flutter/material.dart';

class EditProfileFormFieldRz extends StatelessWidget {
  const EditProfileFormFieldRz({
    required this.controller,
    required this.fieldTitle,
    this.hintText,
    this.readOnly = false,
    super.key, });

  final TextEditingController controller;
  final String fieldTitle;
  final String? hintText;
  final bool? readOnly;


  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Text( fieldTitle,
            style:const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),

        const SizedBox(height: 10,),

        InputFieldRz(
          controller: controller,
          hintText: hintText,
          readOnly: readOnly!,
        ),

        const SizedBox(height: 30,),
      ],
    );
  }
}
