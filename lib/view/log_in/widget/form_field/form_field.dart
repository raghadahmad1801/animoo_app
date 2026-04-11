import 'package:animoo_app/core/resources/color_manager.dart';
import 'package:animoo_app/core/resources/const_value.dart';
import 'package:animoo_app/core/resources/font_size.dart';
import 'package:animoo_app/core/resources/spacing_value.dart';
import 'package:animoo_app/core/shared_widget/app_input_field/app_field.dart';
import 'package:animoo_app/core/shared_widget/text/app_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CustomFields extends StatelessWidget {
  const CustomFields({
    super.key,
    required this.formState,
    this.visible = true,
    required this.onPressedEye,
  });

  final GlobalKey<FormState> formState;
  final bool visible;
  final VoidCallback? onPressedEye;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formState,
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: AppText(
              label: ConstValue.email,
              fontSize: FontSize.f16,

              color: ColorManager.kgrey,
            ),
          ),

          Gap(SpacingValue.h6),

          AppField(
            validator: (value) {
              if (value.trim.isEmty || value == null) {
                return ConstValue.errorMsg;
              }
              return null;
            },
            hintText: ConstValue.hintEmail,
            controller: TextEditingController(),
          ),

          Gap(SpacingValue.h20),

          Align(
            alignment: Alignment.topLeft,
            child: AppText(
              label: ConstValue.password,
              fontSize: FontSize.f16,

              color: ColorManager.kgrey,
            ),
          ),

          Gap(SpacingValue.h6),

          AppField(
            suffixIcon: IconButton(
              onPressed: onPressedEye,
              icon: visible
                  ? Icon(
                      CupertinoIcons.eye,
                      color: ColorManager.kgrey3,
                      size: SpacingValue.w20,
                    )
                  : Icon(
                      CupertinoIcons.eye_slash,
                      color: ColorManager.kgrey3,
                      size: SpacingValue.w20,
                    ),
            ),

            obscureText: visible,
            hintText: ConstValue.hintPassword,
            validator: (value) {
              if (value.trim.isEmty || value == null) {
                return ConstValue.errorMsg;
              }
              return null;
            },

            controller: TextEditingController(),
          ),
        ],
      ),
    );
  }
}
