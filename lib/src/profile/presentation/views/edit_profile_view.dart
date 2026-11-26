import 'dart:convert';
import 'dart:io';

import 'package:education_app/core/common/widgets/gradient_background.dart';
import 'package:education_app/core/common/widgets/nested_back_button.dart';
import 'package:education_app/core/enums/update_user_action.dart';
import 'package:education_app/core/extensions/context_extension.dart';
import 'package:education_app/core/res/media_resources.dart';
import 'package:education_app/core/utils/core_utils.dart';
import 'package:education_app/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:education_app/src/profile/presentation/widgets/edit_profile_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {

  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final bioController = TextEditingController();

  //Image:
  File? pickedImage;

  Future<void> pickImage() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);

    if(image != null) {
      setState(() {
        pickedImage = File(image.path);
      });
    }
  }

  bool get nameChanged =>
      context.currentUserRz?.fullName.trim() != fullNameController.text.trim();

  bool get emailChanged => emailController.text.isNotEmpty;

  bool get passwordChanged => newPasswordController.text.isNotEmpty;

  bool get bioChanged =>
      context.currentUserRz?.bio?.trim() != bioController.text.trim();

  bool get imageChanged => pickedImage != null;

  bool get nothingChanged => !nameChanged
      && !emailChanged && !passwordChanged
      && !bioChanged && !imageChanged;

  @override
  void initState() {
    fullNameController.text = context.currentUserRz!.fullName.trim();
    bioController.text = context.currentUserRz?.bio?.trim() ?? '';
    super.initState();
  }

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    currentPasswordController.dispose();
    newPasswordController.dispose();
    bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if( state is UserUpdated) {
          CoreUtilsRz.showSnackBarRz(context, message: 'Profile Updated Successfully.');
          context.popRz();  //It will take us previous screen.
        } else if(state is AuthError) {
          CoreUtilsRz.showSnackBarRz(context, message: state.message);
        }
      },
      builder: (context, state) {
        return Scaffold(
          extendBodyBehindAppBar: true,
          backgroundColor: Colors.white,
          appBar: AppBar(
            leading: const NestedBackButtonRz(),
            title: const Text('Edit Profile',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 25,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  if(nothingChanged) context.popRz();

                  final bloc = context.read<AuthBloc>();

                  //This condition must be place first.
                  if(passwordChanged) {
                    if(currentPasswordController.text.isEmpty) {
                      CoreUtilsRz.showSnackBarRz(context, message:'Please enter your old password');
                      return;
                    }
                    bloc.add( UpdateUserEvent(
                      action: UpdateUserAction.password,
                      userData: jsonEncode({
                        'oldPassword' : currentPasswordController.text.trim(),
                        'newPassword' : newPasswordController.text.trim()
                      }),
                    )
                    );
                  }

                  if(nameChanged) {
                    bloc.add( UpdateUserEvent(
                        action: UpdateUserAction.displayName,
                        userData: fullNameController.text.trim(),
                    )
                    );
                  }

                  if(emailChanged) {
                    bloc.add( UpdateUserEvent(
                      action: UpdateUserAction.email,
                      userData: emailController.text.trim(),
                    )
                    );
                  }

                  if(bioChanged) {
                    bloc.add( UpdateUserEvent(
                      action: UpdateUserAction.displayName,
                      userData: bioController.text.trim(),
                    )
                    );
                  }

                  if(imageChanged) {
                    bloc.add( UpdateUserEvent(
                      action: UpdateUserAction.profilePic,
                      userData: pickedImage,
                    )
                    );
                  }
                }, 
                child: state is AuthLoading
                    ? const Center(child: CircularProgressIndicator(),)
                    : StatefulBuilder(    //If 'fullNameController' change then this Text widget rebuild.
                      builder: ( context, rebuildTiggerFn ) {

                        fullNameController.addListener( () => rebuildTiggerFn( () {} ) );
                        emailController.addListener( () => rebuildTiggerFn( () {} ) );
                        currentPasswordController.addListener( () => rebuildTiggerFn( () {} ) );
                        bioController.addListener( () => rebuildTiggerFn( () {} ) );

                        return Text('Done', style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: nothingChanged ? Colors.grey : Colors.blueAccent,
                        ),);
                      },
                    ),
              ),
            ],
          ),
          body: GradientBackgroundRz(
            image: MediaResources.commonBackground,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                Builder(
                  builder: (context) {
                    final user = context.currentUserRz;
                    final userImage = user!.profilePic == null || user.profilePic!.isEmpty
                        ? null : user.profilePic;
                    return CircleAvatar(
                      radius: 50,
                      backgroundImage: pickedImage != null
                          ? FileImage(pickedImage!)
                          : userImage != null
                              ? NetworkImage(userImage)
                              : const AssetImage(MediaResources.userAvatar) as ImageProvider,
                      child: Stack(
                        alignment: AlignmentDirectional.center,
                        children: [
                          //For overlay:
                          Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.black.withAlpha(127),
                            ),
                          ),
                          
                          IconButton(
                            onPressed: pickImage,
                            icon: Icon( pickedImage != null || user.profilePic != null
                                ? Icons.edit : Icons.add_a_photo,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                const SizedBox(height: 10,),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text('We recommended an image of an 400x400',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: Color(0xFF777E90),
                    ),
                  ),
                ),

                const SizedBox(height: 30,),

                EditProfileFormRz(
                    fullNameController: fullNameController,
                    emailController: emailController,
                    currentPasswordController: currentPasswordController,
                    newPasswordController: newPasswordController,
                    bioController: bioController),
              ],
            )
          ),
        );
      },
    );
  }
}
