import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/consts_values.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/height_manager.dart';
import 'package:animoo/core/widgets/custom_text_form_field.dart';
import 'package:animoo/core/widgets/spacing/vertical_space.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PasswordFieldSignUpPage extends StatelessWidget {
  const new({super.key, required this.onPressedAtEye, required this.visible});

  final void Function()? onPressedAtEye;
  final bool visible;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentGeometry.centerStart,
          child: Text(
            ConstsValuesManager.password,
            style: TextStyle(
              fontSize: FontsSizeManager.s16,
              color: ColorsManager.kGreyColor,
              fontFamily: FontsManager.poppinsFontFamily,
            ),
          ),
        ),
        VerticalSpace(height: HeightManager.h6),
        CustomTextFormField(
          controller: TextEditingController(),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return ConstsValuesManager.enterYourPassword;
            }

            ///Add password validation
            return null;
          },
          keyboardType: TextInputType.visiblePassword,
          obscureText: true,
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
        VerticalSpace(height: HeightManager.h8),
      ],
    );
  }
}
