import 'dart:async';

import 'package:education_app/core/common/widgets/popup_item.dart';
import 'package:education_app/core/extensions/context_extension.dart';
import 'package:education_app/core/res/colours.dart';
import 'package:education_app/core/res/iconly_riz/iconly_light.dart';
import 'package:education_app/core/services/injection_container_main.dart';
import 'package:education_app/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:education_app/src/profile/presentation/views/edit_profile_view.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileAppBarRz extends StatelessWidget implements PreferredSizeWidget {
  const ProfileAppBarRz({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);  //From 'material.dart'.

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Account',
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 24,
        ),
      ),
      
      actions: [
        PopupMenuButton(
          offset: const Offset(0, 55),
          surfaceTintColor: CupertinoColors.white,
          icon: const Icon(Icons.more_horiz),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          itemBuilder: (context) {
            return [
              PopupMenuItem<void>(
                child: const PopupItemRz(
                  title: 'Edit Profile',
                  icon: Icon(Icons.edit_outlined, color: Colours.naturalTextColor,),
                ),
                // onTap: () => context.read<TabNavigator>().pushPage(TabItem(child: Placeholder())),
                // Or using our own extension:
                onTap: () => context.pushRz( BlocProvider<AuthBloc>(
                  //Here we need to use 'BlocProvider' for edit profile view.
                    create: (_) => serviceLocator<AuthBloc>(),
                  child: const EditProfileView(),
                )),
              ),

              PopupMenuItem<void>(
                child: const PopupItemRz(
                  title: 'Notification',
                  icon: Icon(IconlyLight.notification, color: Colours.naturalTextColor,),
                ),
                onTap: () => context.pushRz(const Placeholder()),
              ),

              PopupMenuItem<void>(
                child: const PopupItemRz(
                  title: 'Help',
                  icon: Icon(Icons.help_outline_outlined, color: Colours.naturalTextColor,),
                ),
                onTap: () => context.pushRz(const Placeholder()),
              ),

              PopupMenuItem<void>(
                padding: EdgeInsets.zero,
                height: 1,
                child: Divider(
                  height: 1,
                  indent: 16,   // Space before start.
                  endIndent: 16,  // Space after end.
                  color: Colors.grey.shade300,
                ),
              ),

              PopupMenuItem<void>(
                child: const PopupItemRz(
                  title: 'Logout',
                  icon: Icon(Icons.logout_outlined, color: Colors.black,),
                ),
                onTap: () async {
                  //After await keyword 'context' using is conceder yellow mark by linter. So:
                  final navigator = Navigator.of(context);
                  // await serviceLocator<FirebaseAuth>().signOut();
                  await FirebaseAuth.instance.signOut();
                  // Now we push the initial route:
                  // unawaited( Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false ) );
                  // Or:
                  unawaited( navigator.pushNamedAndRemoveUntil( '/', (route) => false ) );
                },
              ),
            ];
          }
        ),
      ],
    );
  }
}
