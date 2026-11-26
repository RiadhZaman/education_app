import 'dart:async';

import 'package:education_app/core/common/app/providers/user_provider.dart';
import 'package:education_app/core/common/widgets/gradient_background.dart';
import 'package:education_app/core/common/widgets/rounded_button.dart';
import 'package:education_app/core/res/fonts.dart';
import 'package:education_app/core/res/media_resources.dart';
import 'package:education_app/core/utils/core_utils.dart';
import 'package:education_app/src/auth/data/models/user_model.dart';
import 'package:education_app/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:education_app/src/auth/presentation/views/sign_up_screen.dart';
import 'package:education_app/src/auth/presentation/widgets/sign_in_form_widget.dart';
import 'package:education_app/src/dashboard/presentation/views/dashboard_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  static const routeName = '/sign-in';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (_, state) {
          if (state is AuthError) {
            CoreUtilsRz.showSnackBarRz(context, message: state.message);
          } else if (state is SignedIn) {
            context.read<UserProvider>().initUser( state.user as LocalUserModel? );
            unawaited( Navigator.pushReplacementNamed(context, DashboardScreen.routeName) );
          }
        },
        builder: (context, state) {
          return GradientBackgroundRz(
            image: MediaResources.commonBackground,
            child: SafeArea(
              child: Center(
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(horizontal: 20,),
                  children: [
                    const Text('Easy to Learn, discover more skills.',
                      style: TextStyle(
                        fontFamily: Fonts.workSans,
                        fontWeight: FontWeight.w700,
                        fontSize: 32
                      ),
                    ),

                    const SizedBox(height: 10,),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Sing in to your Account',
                        style: TextStyle(
                            fontSize: 14,
                          ),
                        ),

                        Baseline(
                          baseline: 80,
                          baselineType: TextBaseline.alphabetic,
                          child: TextButton(
                              onPressed: () async {
                                await Navigator.pushReplacementNamed(context, SignUpScreen.routeName);
                              },
                              child: const Text('Register User?'),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10,),

                    SignInFormWidget(
                      emailController: emailController,
                      passwordController: passwordController,
                      formKey: formKey
                    ),

                    const SizedBox(height: 20,),

                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () async {
                          await Navigator.pushNamed(context, 'forgot-password');
                        },
                        child: const Text('Forgot Password?'),
                      ),
                    ),

                    const SizedBox(height: 30,),

                    if ( state is AuthLoading )
                      const Center(child: CircularProgressIndicator.adaptive(),)
                    else
                      RoundedButtonRz(
                        label: 'Sign In',
                        onPressed: () async {
                          //We need to un focus the keyboard:
                          FocusManager.instance.primaryFocus?.unfocus();
                          //If user sign out then we must reset cash:
                          await FirebaseAuth.instance.currentUser?.reload();

                          if( formKey.currentState!.validate() ) {
                            context.read<AuthBloc>().add( SignInEvent(
                                email: emailController.text.trim(),
                                password: passwordController.text.trim(),
                            ));
                          };
                        },
                    )
                  ],
                ),
              ),
            ),
          );
        }
      ),
    );
  }
}

