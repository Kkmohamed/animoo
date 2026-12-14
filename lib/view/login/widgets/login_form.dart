import 'package:animoo/core/resources/consts_values.dart';
import 'package:animoo/core/resources/height_manager.dart';
import 'package:animoo/core/widgets/custom_required_password_field.dart';
import 'package:animoo/core/widgets/spacing/vertical_space.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/widgets/custom_required_field.dart';

class LoginForm extends StatelessWidget {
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
        children: [
          CustomRequiredField(
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return ConstsValuesManager.enterYourEmailAddress;
              }
              return null;
            },
            title: ConstsValuesManager.email,
            hintText: ConstsValuesManager.enterYourEmailAddress,
            controller: TextEditingController(),
          ),
          // Align(
          //   alignment: Alignment.centerLeft,
          //   child: Text(
          //     ConstsValuesManager.email,
          //     style: TextStyle(
          //       fontSize: FontsSizeManager.s16,
          //       color: ColorsManager.kGreyColor,
          //       fontFamily: FontsManager.poppinsFontFamily,
          //     ),
          //   ),
          // ),
          // VerticalSpace(height: HeightManager.h6),
          // CustomTextFormField(
          //   controller: TextEditingController(),
          //   keyboardType: TextInputType.emailAddress,
          //   validator: (value) {
          //     if (value == null || value.trim().isEmpty) {
          //       return ConstsValuesManager.enterYourEmailAddress;
          //     }
          //
          //     ///Add email validation
          //     return null;
          //   },
          //   hintText: ConstsValuesManager.enterYourEmailAddress,
          // ),
          VerticalSpace(height: HeightManager.h16),
          CustomRequiredPasswordField(
            title: ConstsValuesManager.password,
            hintText: ConstsValuesManager.enterYourPassword,
            onPressedAtEye: onPressedAtEye,
            visible: visible,
            controller: TextEditingController(),
          ),
        ],
      ),
    );
  }
}
