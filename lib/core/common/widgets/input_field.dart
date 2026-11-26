import 'package:flutter/material.dart';

class InputFieldRz extends StatelessWidget {
  const InputFieldRz({
    required this.controller,
    this.overrideValidator = false,
    this.obscureText = false,
    this.filled = false,
    this.readOnly = false,
    this.validator,
    this.filledColor ,
    this.suffixIcon,
    this.hintText,
    this.hintStyle,
    this.keyboardType,
    super.key});

  final String? Function(String?)? validator;
  final bool overrideValidator;
  final TextEditingController controller;
  final bool filled;
  final Color? filledColor;
  final bool obscureText;
  final bool readOnly;
  final Widget? suffixIcon;
  final String? hintText;
  final TextStyle? hintStyle;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: overrideValidator
          ? validator
          : (value) {
        if( value == null || value.isEmpty ) {
          return 'This field is Required.';
        }
        return validator?.call(value);
      },
      onTapOutside: (_) {
        FocusScope.of(context).unfocus();
      },
      keyboardType: keyboardType,
      obscureText: obscureText,
      readOnly: readOnly,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(90),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(90),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(90),
          borderSide: BorderSide(color: Theme.of(context).primaryColor),
        ),
        //Overwriting contentPadding helps to prevents puffy look.
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
        filled: filled,
        fillColor: filledColor,
        suffixIcon: suffixIcon,
        hintText: hintText,
        hintStyle: hintStyle ?? const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
      ),
    );
  }
}
