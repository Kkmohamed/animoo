import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/height_manager.dart';
import 'package:animoo/core/widgets/custom_required_field.dart';
import 'package:animoo/core/widgets/custom_required_password_field.dart';
import 'package:animoo/core/widgets/spacing/vertical_space.dart';
import 'package:animoo/view/signup/widget/required_rules_for_password_sign_up_page.dart';
import 'package:flutter/material.dart';

import '../../../core/resources/consts_values.dart';
import '../../../core/widgets/custom_select_image_widget.dart';

class SignUpForm extends StatelessWidget {
  const new({
    super.key,
    required this.formKey,
    required this.onPressedAtEye,
    required this.visible,
  });
  final GlobalKey<FormState> formKey;
  final void Function()? onPressedAtEye;
  final bool visible;
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomRequiredField(
            title: ConstsValuesManager.firstName,
            hintText: ConstsValuesManager.enterYourFirstName,
            controller: TextEditingController(),
          ),
          VerticalSpace(height: HeightManager.h16),
          CustomRequiredField(
            title: ConstsValuesManager.lastName,
            hintText: ConstsValuesManager.enterYourLastName,
            controller: TextEditingController(),
          ),
          VerticalSpace(height: HeightManager.h16),
          CustomRequiredField(
            title: ConstsValuesManager.email,
            hintText: ConstsValuesManager.enterYourEmailAddress,
            controller: TextEditingController(),
          ),
          VerticalSpace(height: HeightManager.h16),
          CustomRequiredField(
            title: ConstsValuesManager.phone,
            hintText: ConstsValuesManager.enterYourPhone,
            controller: TextEditingController(),
          ),
          VerticalSpace(height: HeightManager.h16),
          CustomRequiredPasswordField(
            onPressedAtEye: () {},
            visible: true,
            title: ConstsValuesManager.password,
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
          Text(
            ConstsValuesManager.uploadImageForYourProfile,
            style: TextStyle(
              color: ColorsManager.kGreyColor,
              fontSize: FontsSizeManager.s16,
              fontFamily: FontsManager.poppinsFontFamily,
              fontWeight: FontWeight.w400,
            ),
          ),
          VerticalSpace(height: HeightManager.h8),
          CustomSelectImageWidget(),
          VerticalSpace(height: HeightManager.h28),
        ],
      ),
    );
  }
}
