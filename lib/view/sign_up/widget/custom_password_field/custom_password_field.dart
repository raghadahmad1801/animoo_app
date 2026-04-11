import 'package:animoo_app/core/resources/color_manager.dart';
import 'package:animoo_app/core/resources/const_value.dart';
import 'package:animoo_app/core/resources/font_size.dart';
import 'package:animoo_app/core/resources/spacing_value.dart';
import 'package:animoo_app/core/shared_widget/app_button/app_button.dart';
import 'package:animoo_app/core/shared_widget/app_input_field/app_field.dart';
import 'package:animoo_app/core/shared_widget/list_roles/custom_list_roles.dart';
import 'package:animoo_app/core/shared_widget/rich_text/app_rich_text.dart';
import 'package:animoo_app/core/shared_widget/text/app_text.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CustomPasswordField extends StatelessWidget {
  const CustomPasswordField({
    super.key,
    required this.visible1,
    this.onPressedEye1,
    required this.visible2,
    this.onPressedEye2,
    required this.onPressedSignUp,
    required this.onPressedLogIn,
  });

  final bool visible1;
  final VoidCallback? onPressedEye1;
  final bool visible2;
  final VoidCallback? onPressedEye2;
  final VoidCallback? onPressedSignUp;
  final VoidCallback? onPressedLogIn;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
            onPressed: onPressedEye1,
            icon: visible1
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

          obscureText: visible1,
          hintText: ConstValue.hintPassword,
          validator: (value) {
            if (value.trim.isEmty || value == null) {
              return ConstValue.errorMsg;
            }
            return null;
          },

          controller: TextEditingController(),
        ),

        Gap(SpacingValue.h8),

        Align(
          alignment: Alignment.topLeft,
          child: AppText(
            label: ConstValue.rolesMsg,
            fontSize: FontSize.f10,
            fontWeight: FontWeight.w700,

            color: ColorManager.kred,
          ),
        ),

        Gap(SpacingValue.h11),

        ///listgenerate
        ...CustomListRoles.customListRole(),

        Gap(SpacingValue.h16),

        Align(
          alignment: Alignment.topLeft,
          child: AppText(
            label: ConstValue.confirmPassword,
            fontSize: FontSize.f16,

            color: ColorManager.kgrey,
          ),
        ),

        Gap(SpacingValue.h6),

        AppField(
          suffixIcon: IconButton(
            onPressed: onPressedEye2,
            icon: visible2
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

          obscureText: visible2,
          hintText: ConstValue.hintPassword,
          validator: (value) {
            if (value.trim.isEmty || value == null) {
              return ConstValue.errorMsg;
            }
            return null;
          },

          controller: TextEditingController(),
        ),

        Gap(SpacingValue.h16),

        Align(
          alignment: Alignment.topLeft,
          child: AppText(
            label: ConstValue.uploadImage,
            fontSize: FontSize.f16,
            color: ColorManager.kgrey,
          ),
        ),

        Gap(SpacingValue.h8),

        DottedBorder(
          options: RoundedRectDottedBorderOptions(
            strokeWidth: 2,
            radius: Radius.circular(RadiusValues.r10),
            color: ColorManager.kgreen,
            padding: EdgeInsets.only(
              left: SpacingValue.w140,
              right: SpacingValue.w140,
              top: SpacingValue.w67,
              bottom: SpacingValue.w67,
            ),
          ),
          child: Column(
            children: [
              Icon(
                Icons.image,
                color: ColorManager.kgreen,
                size: SpacingValue.w23,
              ),
              Gap(SpacingValue.h18),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: AppText(
                  label: ConstValue.selectFile,
                  fontSize: FontSize.f14,
                  color: ColorManager.kgreen,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        // Container(
        //   width: 339,
        //   height: 200,
        //   child: AppText(
        //     label: ConstValue.selectFile,
        //     fontSize: 16,
        //     color: ColorManager.kgreen,
        //   ),
        //   decoration: BoxDecoration(
        //     color: ColorManager.kgreen,
        //     shape: BoxShape.rectangle,
        //   ),
        // ),
        Gap(SpacingValue.h28),
        AppButton(label: ConstValue.signUp, onPressed: onPressedSignUp),
        Gap(SpacingValue.h8),
        AppRichText(
          text1: ConstValue.haveAccount,
          text2: ConstValue.logIn,
          onTap: onPressedLogIn,
        ),
      ],
    );
  }
}
