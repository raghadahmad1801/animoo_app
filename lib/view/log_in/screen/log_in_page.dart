import 'package:animoo_app/core/resources/color_manager.dart';
import 'package:animoo_app/core/resources/const_value.dart';
import 'package:animoo_app/core/resources/font_size.dart';
import 'package:animoo_app/core/resources/routes_manager.dart';
import 'package:animoo_app/core/resources/spacing_value.dart';
import 'package:animoo_app/core/shared_widget/app_button/app_button.dart';
import 'package:animoo_app/core/shared_widget/app_input_field/app_field.dart';
import 'package:animoo_app/core/shared_widget/rich_text/app_rich_text.dart';
import 'package:animoo_app/core/shared_widget/text/app_text.dart';
import 'package:animoo_app/view/log_in/widget/form_field/form_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class LogInPage extends StatefulWidget {
  const LogInPage({super.key});

  @override
  State<LogInPage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<LogInPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            left: SpacingValue.h15,
            right: SpacingValue.h15,
          ),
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
                label: ConstValue.logIn,
                fontSize: FontSize.f38_21,
                fontFamily: "Otama-ep",
                color: ColorManager.kblack,
              ),

              Gap(SpacingValue.h16),

              CustomFields(formState: GlobalKey(), onPressedEye: () {}),
              Gap(SpacingValue.h6),
              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, RoutesName.kForgetPassword);
                },
                child: Padding(
                  padding: EdgeInsets.only(left: SpacingValue.h215),
                  child: AppText(
                    label: ConstValue.forgetPass,
                    fontSize: FontSize.f10,
                    color: ColorManager.kgreen,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),

              Gap(SpacingValue.h61),

              AppButton(onPressed: () {}, label: ConstValue.logIn),

              Gap(SpacingValue.h257),

              AppRichText(
                text1: ConstValue.dontHaveAccount,
                text2: ConstValue.signUpNow,
                onTap: () {
                  Navigator.pushNamed(context, RoutesName.kSignUp);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
