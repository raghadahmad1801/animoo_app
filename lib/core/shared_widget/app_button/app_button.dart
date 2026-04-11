import 'package:animoo_app/core/resources/color_manager.dart';
import 'package:animoo_app/core/resources/font_size.dart';
import 'package:animoo_app/core/resources/spacing_value.dart';
import 'package:animoo_app/core/shared_widget/text/app_text.dart';
import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  const AppButton({super.key, this.onPressed, required this.label});
  final VoidCallback? onPressed;
  final String label;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(RadiusValues.r5)),
        ),
        backgroundColor: ColorManager.kgreen,
        minimumSize: Size(SpacingValue.w342, SpacingValue.h44),
      ),
      child: AppText(
        label: label,
        fontSize: FontSize.f14,
        color: ColorManager.kwhite,
      ),
    );
  }
}
