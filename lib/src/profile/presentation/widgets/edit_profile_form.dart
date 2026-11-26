import 'package:education_app/core/extensions/context_extension.dart';
import 'package:education_app/core/extensions/string_extension.dart';
import 'package:education_app/src/profile/presentation/widgets/edit_profile_form_field.dart';
import 'package:flutter/material.dart';

class EditProfileFormRz extends StatelessWidget {
  const EditProfileFormRz({
    required this.fullNameController,
    required this.emailController,
    required this.currentPasswordController,
    required this.newPasswordController,
    required this.bioController,
    super.key});

  final TextEditingController fullNameController;
  final TextEditingController emailController;
  final TextEditingController currentPasswordController;
  final TextEditingController newPasswordController;
  final TextEditingController bioController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EditProfileFormFieldRz(
          controller: fullNameController,
          fieldTitle: 'Full Name',
          hintText: context.currentUserRz?.fullName,
        ),

        EditProfileFormFieldRz(
          controller: emailController,
          fieldTitle: 'Email',
          hintText: context.currentUserRz?.email.obscureEmailRz,
        ),

        EditProfileFormFieldRz(
          controller: currentPasswordController,
          fieldTitle: 'Full Name',
          hintText: 'Give your current password',
        ),

        StatefulBuilder(
            builder: ( context, setMyState ) {
              currentPasswordController.addListener(() => setMyState( () {} ) );
              return EditProfileFormFieldRz(
                controller: newPasswordController,
                fieldTitle: 'Full Name',
                hintText: 'Give New password',
                readOnly: currentPasswordController.text.isEmpty,
              );
            }
        ),

        EditProfileFormFieldRz(
          controller: bioController,
          fieldTitle: 'Bio',
          hintText: context.currentUserRz?.bio,
        ),
      ],
    );
  }
}
