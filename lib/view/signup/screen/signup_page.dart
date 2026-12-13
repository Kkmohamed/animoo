import 'package:animoo/view/signup/widget/sign_up_form.dart';
import 'package:flutter/material.dart';

import '../../../core/resources/consts_values.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/padding_manager.dart';
import '../../../core/widgets/app_logo_and_title_widget.dart';
import '../../../core/widgets/buttons/app_button.dart';
import '../../../core/widgets/spacing/vertical_space.dart';
import '../widget/bottom_nav_bar_sign_up_page.dart';
import '../widget/sign_up_title.dart';

class SignupPage extends StatelessWidget {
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
                  TitleSignUp(),
                  SignUpForm(
                    formKey: GlobalKey(),
                    onPressedAtEye: () {},
                    visible: true,
                  ),
                  AppButton(onPressed: () {}, text: ConstsValuesManager.signUp),
                  VerticalSpace(height: HeightManager.h8),
                  BottomNavBarSignUpPage(
                    onPressedAtLogin: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  VerticalSpace(height: HeightManager.h20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
