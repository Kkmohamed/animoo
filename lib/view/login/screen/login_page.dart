import 'package:animoo/core/resources/consts_values.dart';
import 'package:animoo/core/resources/height_manager.dart';
import 'package:animoo/core/resources/padding_manager.dart';
import 'package:animoo/core/widgets/app_logo_and_title_widget.dart';
import 'package:animoo/core/widgets/buttons/app_button.dart';
import 'package:animoo/core/widgets/spacing/vertical_space.dart';
import 'package:animoo/view/login/widgets/bottom_nav_bar_login_page.dart';
import 'package:animoo/view/login/widgets/forget_password_login.dart';
import 'package:animoo/view/login/widgets/login_form.dart';
import 'package:animoo/view/login/widgets/title_login_page.dart';
import 'package:flutter/material.dart';

import '../../../core/resources/routes_manager.dart';

class LoginPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            width: double.infinity,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: PaddingManager.pw18),
              child: Column(
                children: [
                  AppLogoAndTitleidget(),
                  VerticalSpace(height: HeightManager.h9_15),
                  TitleLoginPage(),
                  LoginForm(
                    onPressedAtEye: () {},
                    formKey: GlobalKey(),
                    visible: false,
                  ),
                  ForgetPasswordLogin(
                    onPressedAtForgetPassword: () {
                      Navigator.pushNamed(context, RoutesName.forgetPassword);
                    },
                  ),
                  VerticalSpace(height: HeightManager.h61),
                  AppButton(onPressed: () {}, text: ConstsValuesManager.login),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBarLoginPage(
        onPressedAtSignUp: () {
          Navigator.pushNamed(context, RoutesName.signupPage);
        },
      ),
    );
  }
}
