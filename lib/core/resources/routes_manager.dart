import 'package:animoo/core/widgets/unknown_route_page.dart';
import 'package:animoo/view/login/screen/login_page.dart';
import 'package:animoo/view/signup/screen/signup_page.dart';
import 'package:flutter/material.dart';

class RoutesManager {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    Widget widget;
    switch (settings.name) {
      case RoutesName.loginPage:
        widget = LoginPage();
        break;
      case RoutesName.signupPage:
        widget = SignupPage();
      default:
        widget = UnknownRoutePage();
    }
    return MaterialPageRoute(builder: (context) => widget, settings: settings);
  }
}

class RoutesName {
  static const String loginPage = '/';
  static const String signupPage = '/signup';
}
