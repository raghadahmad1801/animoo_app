import 'package:animoo_app/core/resources/color_manager.dart';
import 'package:animoo_app/core/resources/spacing_value.dart';
import 'package:flutter/material.dart';

class AppField extends StatelessWidget {
  const AppField({
    super.key,
    required this.hintText,
    this.focusNode,
    required this.controller,
    this.suffixIcon,
    this.validator,
    this.obscureText = false,
  });
  final String hintText;
  final FocusNode? focusNode;
  final TextEditingController controller;
  final Widget? suffixIcon;
  final FormFieldValidator? validator;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      obscureText: obscureText,
      obscuringCharacter: "*",
      controller: controller,
      focusNode: focusNode,
      decoration: InputDecoration(
        isDense: true,
        hintStyle: TextStyle(color: ColorManager.kgrey3),
        suffixIcon: suffixIcon,
        hintText: hintText,
        filled: true,
        fillColor: ColorManager.kLightGrey,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: SpacingValue.w1_5,
            color: ColorManager.kgrey2,
          ),
          borderRadius: BorderRadius.all(Radius.circular(RadiusValues.r10)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: SpacingValue.w1_5,
            color: ColorManager.kgreen,
          ),
          borderRadius: BorderRadius.all(Radius.circular(RadiusValues.r10)),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: SpacingValue.w1_5,
            color: ColorManager.kred,
          ),
          borderRadius: BorderRadius.all(Radius.circular(RadiusValues.r10)),
        ),
      ),
    );
  }
}
