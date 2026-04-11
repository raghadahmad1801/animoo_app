import 'package:animoo_app/core/resources/color_manager.dart';
import 'package:animoo_app/core/resources/font_size.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class AppRichText extends StatelessWidget {
  const AppRichText({
    super.key,
    required this.text1,
    required this.text2,
    this.onTap,
  });
  final String text1;
  final String text2;
  final GestureTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(fontSize: FontSize.f14, fontFamily: "Poppins"),
        children: [
          TextSpan(
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: ColorManager.kgrey4,
            ),
            text: text1,
          ),
          TextSpan(
            recognizer: TapGestureRecognizer()..onTap = onTap,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: ColorManager.kgreen,
              decoration: TextDecoration.underline,
            ),
            text: text2,
          ),
        ],
      ),
    );
  }
}
