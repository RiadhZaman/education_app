import 'package:education_app/core/common/widgets/input_field.dart';
import 'package:education_app/core/res/iconly_riz/iconly_light.dart';
import 'package:flutter/material.dart';

class SignUpFormWidget extends StatefulWidget {
  const SignUpFormWidget({
    required this.fullNameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.formKey,
    super.key});

  final TextEditingController fullNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final GlobalKey<FormState> formKey;

  @override
  State<SignUpFormWidget> createState() => _SignUpFormWidgetState();
}

class _SignUpFormWidgetState extends State<SignUpFormWidget> {

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,

        child: Column(
          children: [
            InputFieldRz(
              controller: widget.fullNameController,
              hintText: 'Full Name',
              keyboardType: TextInputType.name,
            ),

            const SizedBox(height: 25,),

            InputFieldRz(
              controller: widget.emailController,
              hintText: 'Email Address',
              keyboardType: TextInputType.emailAddress,
            ),

            const SizedBox(height: 25,),

            InputFieldRz(
              controller: widget.passwordController,
              hintText: 'Password',
              keyboardType: TextInputType.visiblePassword,
              obscureText: obscurePassword,
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                }, 
                icon: Icon( obscurePassword ? IconlyLight.show : IconlyLight.hide,
                  color: Colors.grey,
                ),
              ),
            ),

            const SizedBox(height: 25,),

            InputFieldRz(
              controller: widget.confirmPasswordController,
              overrideValidator: true,
              validator: (passValue) {
                if (passValue != widget.passwordController.text) {
                  return 'Passwords Don\'t Match!';
                }
                return null;
              },
              hintText: 'Confirm Password',
              keyboardType: TextInputType.visiblePassword,
              obscureText: obscureConfirmPassword,
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    obscureConfirmPassword = !obscureConfirmPassword;
                  });
                },
                icon: Icon( obscureConfirmPassword ? IconlyLight.show : IconlyLight.hide,
                color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
    );
  }
}
