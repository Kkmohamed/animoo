import 'package:animoo/core/functions/app_validators.dart';
import 'package:animoo/core/widgets/spacing/vertical_space.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../resources/assets_values_manager.dart';
import '../resources/colors_manager.dart';
import '../resources/consts_values.dart';
import '../resources/fonts_size_manager.dart';
import '../resources/height_manager.dart';
import 'custom_text_form_field.dart';

class CustomRequiredConfirmPasswordField extends StatelessWidget {
  const CustomRequiredConfirmPasswordField({
    super.key,
    required this.onPressedAtEye,
    required this.visible,
    required this.controller,
    this.onChanged,
    required this.password,
  });

  final void Function()? onPressedAtEye;
  final bool visible;
  final TextEditingController controller;
  final String password;
  final Function(String value)? onChanged;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentGeometry.centerStart,
          child: Text(
            ConstsValuesManager.confirmPassword,
            style: TextStyle(
              fontSize: FontsSizeManager.s16,
              color: ColorsManager.kGreyColor,
              fontFamily: FontsManager.poppinsFontFamily,
            ),
          ),
        ),
        VerticalSpace(height: HeightManager.h6),
        CustomTextFormField(
          controller: controller,
          validator: (value) {
            return AppValidators.confirmPasswordValidator(value, password);
          },
          keyboardType: TextInputType.visiblePassword,
          obscureText: !visible,
          onChanged: onChanged,
          suffixIcon: IconButton(
            padding: EdgeInsets.zero,
            onPressed: onPressedAtEye,
            icon: Icon(
              visible ? CupertinoIcons.eye : CupertinoIcons.eye_slash,
              color: ColorsManager.kGrey2Color,
            ),
          ),
          hintText: ConstsValuesManager.enterYourConfirmPassword,
        ),
      ],
    );
  }
}
