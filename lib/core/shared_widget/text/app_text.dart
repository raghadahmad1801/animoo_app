import 'package:flutter/material.dart';

class AppText extends StatelessWidget {
  const AppText({
    super.key,
    required this.label,
    required this.fontSize,
    this.fontFamily,
    this.fontWeight,
    required this.color,
    this.decoration,
  });
  final String label;
  final double fontSize;
  final String? fontFamily;
  final FontWeight? fontWeight;
  final Color color;
  final TextDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      maxLines: 1,
      style: TextStyle(
        fontSize: fontSize,
        fontFamily: fontFamily ?? "Poppins",
        fontWeight: fontWeight ?? FontWeight.normal,
        color: color,

        decoration: decoration ?? TextDecoration.none,
      ),
    );
  }
}
