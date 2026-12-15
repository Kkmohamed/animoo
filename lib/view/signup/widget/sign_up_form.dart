import 'dart:io';

import 'package:animoo/core/functions/app_validators.dart';
import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/extensions.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/height_manager.dart';
import 'package:animoo/core/widgets/custom_required_confirm_password_field.dart';
import 'package:animoo/core/widgets/custom_required_field.dart';
import 'package:animoo/core/widgets/custom_required_password_field.dart';
import 'package:animoo/core/widgets/spacing/vertical_space.dart';
import 'package:animoo/view/signup/widget/required_rules_for_password_sign_up_page.dart';
import 'package:flutter/material.dart';

import '../../../core/enums/select_image_status.dart';
import '../../../core/resources/consts_values.dart';
import '../../../core/widgets/custom_select_image_widget.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({
    super.key,
    required this.formKey,
    required this.onPressedAtEyePassword,
    required this.visiblePassword,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.phoneController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.onPressedAtEyeConfirmPassword,
    required this.visibleConfirmPassword,
    required this.onChangedPassword,
    required this.fileImage,
    required this.onTapAtSelectImage,
    required this.selectImageStatus,
    required this.onChanged,
  });
  final GlobalKey<FormState> formKey;
  final void Function()? onPressedAtEyePassword;
  final void Function()? onPressedAtEyeConfirmPassword;
  final bool visiblePassword;
  final bool visibleConfirmPassword;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final Function(String value) onChangedPassword;
  final File? fileImage;
  final Function() onTapAtSelectImage;
  final SelectImageStatus selectImageStatus;
  final Function(String value) onChanged;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomRequiredField(
            keyboardType: TextInputType.name,
            onChanged: onChanged,
            validator: (value) {
              return AppValidators.firstNameValidator(value);
            },
            title: ConstsValuesManager.firstName,
            hintText: ConstsValuesManager.enterYourFirstName,
            controller: firstNameController,
          ),
          VerticalSpace(height: HeightManager.h16),
          CustomRequiredField(
            keyboardType: TextInputType.name,
            onChanged: onChanged,
            validator: (value) {
              return AppValidators.lastNameValidator(value);
            },
            title: ConstsValuesManager.lastName,
            hintText: ConstsValuesManager.enterYourLastName,
            controller: lastNameController,
          ),
          VerticalSpace(height: HeightManager.h16),
          CustomRequiredField(
            keyboardType: TextInputType.emailAddress,
            onChanged: onChanged,
            title: ConstsValuesManager.email,
            hintText: ConstsValuesManager.enterYourEmailAddress,
            controller: emailController,
            validator: (value) {
              return AppValidators.emailValidator(value);
            },
          ),
          VerticalSpace(height: HeightManager.h16),
          CustomRequiredField(
            keyboardType: TextInputType.phone,
            onChanged: onChanged,
            title: ConstsValuesManager.phone,
            hintText: ConstsValuesManager.enterYourPhone,
            controller: phoneController,
            validator: (value) {
              return AppValidators.phoneValidator(value);
            },
          ),
          VerticalSpace(height: HeightManager.h16),
          CustomRequiredPasswordField(
            useValidate: false,
            onChanged: (value) {
              onChangedPassword(value);
              onChanged(value);
            },
            onPressedAtEye: onPressedAtEyePassword,
            visible: visiblePassword,
            title: ConstsValuesManager.password,
            hintText: ConstsValuesManager.enterYourPassword,
            controller: passwordController,
          ),
          VerticalSpace(height: HeightManager.h8),
          RequiredRulesForPasswordSignUpPage(),
          VerticalSpace(height: HeightManager.h16),
          CustomRequiredConfirmPasswordField(
            onChanged: (value) {
              onChangedPassword(value);
              onChanged(value);
            },
            onPressedAtEye: onPressedAtEyeConfirmPassword,
            visible: visibleConfirmPassword,
            password: passwordController.getText,
            controller: confirmPasswordController,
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
          CustomSelectImageWidget(
            selectImageStatus: selectImageStatus,
            file: fileImage,
            onTapAtSelectImage: onTapAtSelectImage,
          ),
          VerticalSpace(height: HeightManager.h28),
        ],
      ),
    );
  }
}
