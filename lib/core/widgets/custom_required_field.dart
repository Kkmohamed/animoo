import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/height_manager.dart';
import 'package:animoo/core/widgets/custom_text_form_field.dart';
import 'package:animoo/core/widgets/spacing/vertical_space.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomRequiredField extends StatelessWidget {
  const new({
    super.key,
    required this.title,
    required this.hintText,
    required this.controller,
    this.validator,
    this.onChanged,
    required this.keyboardType,
  });

  final String title;
  final String hintText;
  final String? Function(String? value)? validator;
  final TextEditingController controller;
  final Function(String)? onChanged;
  final TextInputType keyboardType;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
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
          onChanged: onChanged,
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          hintText: hintText,
        ),
      ],
    );
  }
}
