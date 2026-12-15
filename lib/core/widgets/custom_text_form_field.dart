import 'package:animoo/core/resources/border_radius_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/padding_manager.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const new({
    super.key,
    this.hintText,
    this.borderRadius,
    this.suffixIcon,
    this.obscureText = false,
    this.validator,
    required this.keyboardType,
    this.controller,
    this.fillColor,
    this.textAlign,
    this.focusNode,
    this.onChanged,
    this.useDefaultErrorBuilder = true,
  });

  final String? hintText;
  final TextEditingController? controller;
  final double? borderRadius;
  final Widget? suffixIcon;
  final bool obscureText;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final Color? fillColor;
  final TextAlign? textAlign;
  final FocusNode? focusNode;
  final Function(String)? onChanged;
  final bool useDefaultErrorBuilder;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // height: HeightManager.h44,
      child: TextFormField(
        errorBuilder: useDefaultErrorBuilder == true
            ? null
            : (context, errorText) => SizedBox(),
        focusNode: focusNode,
        textAlign: textAlign ?? TextAlign.start,
        controller: controller,
        keyboardType: keyboardType,
        onTapOutside: (event) {
          FocusScope.of(context).unfocus();
        },
        onChanged: onChanged,
        obscureText: obscureText,
        obscuringCharacter: '*',
        validator: validator,
        style: TextStyle(
          color: ColorsManager.kPrimaryColor,
          fontSize: FontsSizeManager.s14,
        ),
        autovalidateMode: AutovalidateMode.onUserInteraction,
        decoration: InputDecoration(
          isDense: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: PaddingManager.pw14,
            vertical: PaddingManager.ph14,
          ),
          suffixIconConstraints: BoxConstraints(minWidth: 0, minHeight: 0),
          suffixIcon: Padding(padding: EdgeInsets.zero, child: suffixIcon),
          filled: true,
          fillColor: fillColor ?? ColorsManager.kLightWhiteColor,
          hintText: hintText,
          hintStyle: TextStyle(color: ColorsManager.kGrey2Color),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: ColorsManager.kLightWhiteColor),
            borderRadius: BorderRadius.circular(
              borderRadius ?? BorderRadiusManager.br10,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              borderRadius ?? BorderRadiusManager.br10,
            ),
            borderSide: BorderSide(
              color: ColorsManager.kLightWhiteColor,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              borderRadius ?? BorderRadiusManager.br10,
            ),
            borderSide: BorderSide(
              color: ColorsManager.kPrimaryColor,
              width: 1,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              borderRadius ?? BorderRadiusManager.br10,
            ),
            borderSide: BorderSide(color: ColorsManager.kRedColor, width: 1),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              borderRadius ?? BorderRadiusManager.br10,
            ),
            borderSide: BorderSide(color: ColorsManager.kRedColor, width: 1),
          ),
        ),
      ),
    );
  }
}
