import 'package:education_app/core/common/widgets/input_field.dart';
import 'package:education_app/core/res/iconly_riz/iconly_light.dart';
import 'package:flutter/material.dart';


class SignInFormWidget extends StatefulWidget {
  const SignInFormWidget({required this.emailController, required this.passwordController, required this.formKey, super.key});

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final GlobalKey<FormState> formKey;

  @override
  State<SignInFormWidget> createState() => _SignInFormWidgetState();
}

class _SignInFormWidgetState extends State<SignInFormWidget> {

  bool obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
        child: Column(
          children: [
            InputFieldRz(
              controller: widget.emailController,
              keyboardType: TextInputType.emailAddress,
              hintText: 'Email Address',
            ),

            const SizedBox(height: 25,),

            InputFieldRz(
              controller: widget.passwordController,
              keyboardType: TextInputType.visiblePassword,
              hintText: 'Password',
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
          ],
        ),
    );
  }
}
