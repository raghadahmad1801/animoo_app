import 'package:animoo_app/core/resources/color_manager.dart';
import 'package:animoo_app/core/resources/const_value.dart';
import 'package:animoo_app/core/resources/font_size.dart';
import 'package:animoo_app/core/resources/spacing_value.dart';
import 'package:animoo_app/core/shared_widget/app_button/app_button.dart';
import 'package:animoo_app/core/shared_widget/rich_text/app_rich_text.dart';
import 'package:animoo_app/core/shared_widget/text/app_text.dart';
import 'package:animoo_app/view/log_in/widget/form_field/form_field.dart';
import 'package:animoo_app/view/sign_up/widget/custom_fields_sign_up/custom_fields_sign_up.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<SignUpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            left: SpacingValue.h15,
            right: SpacingValue.h15,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  "assets/images/Group28.svg",
                  width: SpacingValue.w72,
                  height: SpacingValue.h92_85,
                ),

                Gap(SpacingValue.h20),

                AppText(
                  label: ConstValue.signUp,
                  fontSize: FontSize.f38_21,
                  fontFamily: "Otama-ep",
                  color: ColorManager.kblack,
                ),

                Gap(SpacingValue.h16),
                CustomFieldsSignUp(
                  formState: GlobalKey(),
                  onPressedEye1: () {},
                  onPressedEye2: () {},
                  onPressedSignUp: () {},
                  onPressedLogIn: () {
                    Navigator.pop(context);
                  },
                ),

                //  CustomFields(formState: GlobalKey(), onPressedEye: () {}),

                //   Gap(SpacingValue.h61),

                //   AppButton(onPressed: () {}, label: ConstValue.logIn),

                //  Gap(SpacingValue.h257),

                // AppRichText(
                //   text1: ConstValue.dontHaveAccount,
                //   text2: ConstValue.signUpNow,
                //   onTap: () {},
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
