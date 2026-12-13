import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/consts_values.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/height_manager.dart';
import 'package:animoo/core/widgets/custom_text_form_field.dart';
import 'package:animoo/core/widgets/spacing/vertical_space.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LastNameFieldSignUpPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            ConstsValuesManager.lastName,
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
          keyboardType: TextInputType.text,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return ConstsValuesManager.enterYourLastName;
            }

            ///Add email validation
            return null;
          },
          hintText: ConstsValuesManager.enterYourLastName,
        ),
        VerticalSpace(height: HeightManager.h16),
      ],
    );
  }
}
