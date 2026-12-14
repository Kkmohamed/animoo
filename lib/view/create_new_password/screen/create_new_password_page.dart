import 'package:animoo/core/resources/consts_values.dart';
import 'package:animoo/core/widgets/app_bar/simple_app_bar.dart';
import 'package:flutter/material.dart';

import '../../../core/resources/assets_values_manager.dart';
import '../../../core/resources/colors_manager.dart';
import '../../../core/resources/fonts_size_manager.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/padding_manager.dart';
import '../../../core/widgets/buttons/app_button.dart';
import '../../../core/widgets/custom_required_password_field.dart';
import '../../../core/widgets/spacing/vertical_space.dart';
import '../../signup/widget/required_rules_for_password_sign_up_page.dart';

class CreateNewPasswordPage extends StatelessWidget {
  const CreateNewPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SimpleAppBar(title: ConstsValuesManager.cancel),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(
              horizontal: PaddingManager.pw18,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ConstsValuesManager.createNewPassword,
                  style: TextStyle(
                    fontSize: FontsSizeManager.s20,
                    fontFamily: FontsManager.otamaFontFamily,
                    color: ColorsManager.kPrimaryColor,
                  ),
                ),
                VerticalSpace(height: HeightManager.h10),
                CreateNewPasswordForm(),
                VerticalSpace(height: HeightManager.h82),
                AppButton(onPressed: () {}, text: ConstsValuesManager.submit),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CreateNewPasswordForm extends StatelessWidget {
  const CreateNewPasswordForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomRequiredPasswordField(
          onPressedAtEye: () {},
          visible: true,
          title: ConstsValuesManager.newPassword,
          hintText: ConstsValuesManager.enterYourPassword,
          controller: TextEditingController(),
        ),
        VerticalSpace(height: HeightManager.h8),
        RequiredRulesForPasswordSignUpPage(),
        VerticalSpace(height: HeightManager.h16),
        CustomRequiredPasswordField(
          onPressedAtEye: () {},
          visible: true,
          title: ConstsValuesManager.confirmPassword,
          hintText: ConstsValuesManager.enterYourPassword,
          controller: TextEditingController(),
        ),
        VerticalSpace(height: HeightManager.h16),
      ],
    );
  }
}
