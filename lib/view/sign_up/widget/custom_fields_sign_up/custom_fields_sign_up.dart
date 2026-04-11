import 'package:animoo_app/core/resources/color_manager.dart';
import 'package:animoo_app/core/resources/const_value.dart';
import 'package:animoo_app/core/resources/font_size.dart';
import 'package:animoo_app/core/resources/spacing_value.dart';
import 'package:animoo_app/core/shared_widget/app_input_field/app_field.dart';
import 'package:animoo_app/core/shared_widget/text/app_text.dart';
import 'package:animoo_app/view/sign_up/widget/custom_password_field/custom_password_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CustomFieldsSignUp extends StatefulWidget {
  const CustomFieldsSignUp({
    super.key,
    this.visible1 = true,
  required  this.onPressedEye1,
    this.visible2 = true,
   required this.onPressedEye2,
    required this.formState,
  required  this.onPressedSignUp,
  required  this.onPressedLogIn,
  });

  final bool visible1;
  final VoidCallback? onPressedEye1;
  final bool visible2;
  final VoidCallback? onPressedEye2;
  final GlobalKey<FormState> formState;
  final VoidCallback? onPressedSignUp;
  final VoidCallback? onPressedLogIn;

  @override
  State<CustomFieldsSignUp> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<CustomFieldsSignUp> {
  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formState,
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: AppText(
              label: ConstValue.firstName,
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
            hintText: ConstValue.hintFirstName,
            controller: TextEditingController(),
          ),

          Gap(SpacingValue.h20),

          Align(
            alignment: Alignment.topLeft,
            child: AppText(
              label: ConstValue.lastName,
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
            hintText: ConstValue.hintLastName,
            controller: TextEditingController(),
          ),

          Gap(SpacingValue.h20),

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
              label: ConstValue.phone,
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
            hintText: ConstValue.hintPhone,
            controller: TextEditingController(),
          ),

          Gap(SpacingValue.h20),

          CustomPasswordField(
            visible1: widget.visible1,
            visible2: widget.visible2,
            onPressedEye1: widget.onPressedEye1,
            onPressedEye2: widget.onPressedEye2,
            onPressedSignUp: widget.onPressedSignUp,
            onPressedLogIn: widget.onPressedLogIn,
          ),
        ],
      ),
    );
  }
}
