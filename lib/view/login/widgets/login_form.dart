import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/consts_values.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/height_manager.dart';
import 'package:animoo/core/widgets/custom_text_form_field.dart';
import 'package:animoo/core/widgets/spacing/vertical_space.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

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
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              ConstsValuesManager.email,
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
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return ConstsValuesManager.enterYourEmailAddress;
              }

              ///Add email validation
              return null;
            },
            hintText: ConstsValuesManager.enterYourEmailAddress,
          ),
          VerticalSpace(height: HeightManager.h16),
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
        ],
      ),
    );
  }
}
