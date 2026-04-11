import 'package:animoo_app/core/shared_widget/un_known_page/un_known_page.dart';
import 'package:animoo_app/view/forget_password/screen/forget_password_page.dart';
import 'package:animoo_app/view/log_in/screen/log_in_page.dart';
import 'package:animoo_app/view/sign_up/screen/sign_up_page.dart';
import 'package:flutter/material.dart';

class RoutesManager {
  static Route onGenerateRoute(RouteSettings settings) {
    Widget widget;

    switch (settings.name) {
      case RoutesName.kLogIn:
        widget = LogInPage();
      case RoutesName.kSignUp:
        widget = SignUpPage();
        case RoutesName.kForgetPassword:
        widget = ForgetPasswordPage();
      default:
        widget = UnKnownPage();
    }

    return MaterialPageRoute(builder: (context) => widget, settings: settings);
  }
}

class RoutesName {
  static const String kLogIn = "/";
  static const String kSignUp = "/SignUpPage";
  static const String kForgetPassword= "/ForgetPasswordPage";
}
