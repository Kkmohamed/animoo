import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/border_radius_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/height_manager.dart';
import 'package:animoo/core/resources/padding_manager.dart';
import 'package:animoo/core/widgets/spacing/vertical_space.dart';
import 'package:animoo/view/signup/widget/password_field_sign_up_page.dart';
import 'package:animoo/view/signup/widget/phone_field_sign_up_page.dart';
import 'package:animoo/view/signup/widget/required_rules_for_password_sign_up_page.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

import '../../../core/resources/consts_values.dart';
import 'confirm_password_field_sign_up_page.dart';
import 'email_field_sign_up_page.dart';
import 'first_name_field_sign_up_page.dart';
import 'last_name_field_sign_up_page.dart';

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
          FirstNameFieldSignUpPage(),
          LastNameFieldSignUpPage(),
          EmailFieldSignUpPage(),
          PhoneFieldSignUpPage(),
          PasswordFieldSignUpPage(
            onPressedAtEye: onPressedAtEye,
            visible: visible,
          ),
          RequiredRulesForPasswordSignUpPage(),
          ConfirmPasswordFieldSignUpPage(
            onPressedAtEye: onPressedAtEye,
            visible: visible,
          ),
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
          SizedBox(
            width: double.infinity,
            child: DottedBorder(
              options: RoundedRectDottedBorderOptions(
                padding: EdgeInsets.symmetric(
                  vertical: PaddingManager.ph67,
                  horizontal: PaddingManager.pw20,
                ),
                radius: Radius.circular(BorderRadiusManager.br10),
                color: ColorsManager.kPrimaryColor,
              ),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.image,
                      color: ColorsManager.kPrimaryColor,
                      size: FontsSizeManager.s28,
                    ),
                    VerticalSpace(height: HeightManager.h16),
                    Text(
                      ConstsValuesManager.selectfile,
                      style: TextStyle(
                        fontSize: FontsSizeManager.s16,
                        fontWeight: FontWeight.w500,
                        fontFamily: FontsManager.poppinsFontFamily,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          VerticalSpace(height: HeightManager.h28),
        ],
      ),
    );
  }
}
