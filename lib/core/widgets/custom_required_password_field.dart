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

class CustomRequiredPasswordField extends StatelessWidget {
  const CustomRequiredPasswordField({
    super.key,
    required this.title,
    required this.hintText,
    required this.onPressedAtEye,
    required this.visible,
    required this.controller,
    this.useValidate = true,
    this.onChanged,
  });
  final String title;
  final String hintText;
  final void Function()? onPressedAtEye;
  final bool visible;
  final TextEditingController controller;
  final bool useValidate;
  final Function(String value)? onChanged;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentGeometry.centerStart,
          child: Text(
            title,
            style: TextStyle(
              fontSize: FontsSizeManager.s16,
              color: ColorsManager.kGreyColor,
              fontFamily: FontsManager.poppinsFontFamily,
            ),
          ),
        ),
        VerticalSpace(height: HeightManager.h6),
        CustomTextFormField(
          useDefaultErrorBuilder: false,
          controller: controller,
          validator: useValidate
              ? (value) {
                  return AppValidators.passwordValidator(value);
                }
              : null,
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
          hintText: ConstsValuesManager.enterYourPassword,
        ),
      ],
    );
  }
}
