import 'package:animoo/core/widgets/unknown_route_page.dart';
import 'package:animoo/view/create_new_password/screen/create_new_password_page.dart';
import 'package:animoo/view/login/screen/login_page.dart';
import 'package:animoo/view/otp_verfication_code/screen/otp_verfication_code_page.dart';
import 'package:animoo/view/signup/screen/signup_page.dart';
import 'package:flutter/material.dart';

import '../../view/forget_password/screen/forget_password_page.dart';

class RoutesManager {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    Widget widget;
    switch (settings.name) {
      case RoutesName.loginPage:
        widget = LoginPage();
        break;
      case RoutesName.signupPage:
        widget = SignupPage();
        break;
      case RoutesName.forgetPassword:
        widget = ForgetPasswordPage();
        break;

      case RoutesName.otpVerfication:
        widget = OtpVerficationPage();
        break;
      case RoutesName.createNewPassword:
        widget = CreateNewPasswordPage();
        break;

      default:
        widget = UnknownRoutePage();
    }
    return MaterialPageRoute(builder: (context) => widget, settings: settings);
  }
}

class RoutesName {
  static const String loginPage = '/';
  static const String signupPage = '/signup';
  static const String forgetPassword = '/forgetPassword';
  static const String otpVerfication = '/otpVerfication';
  static const String createNewPassword = '/createNewPassword';
}
