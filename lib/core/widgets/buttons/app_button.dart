import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/border_radius_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/height_manager.dart';
import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  const new({
    super.key,
    required this.onPressed,
    required this.text,
    this.backgroundColor,
    this.height,
    this.textColor,
    this.fontSize,
    this.borderRadius,
  });
  final void Function()? onPressed;
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final double? height;
  final double? fontSize;
  final BorderRadius? borderRadius;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          fixedSize: Size(double.infinity, height ?? HeightManager.h44),
          foregroundColor: ColorsManager.kWhiteColor,
          backgroundColor: backgroundColor ?? ColorsManager.kPrimaryColor,
          shape: RoundedRectangleBorder(
            borderRadius:
                borderRadius ?? BorderRadius.circular(BorderRadiusManager.br5),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: textColor ?? ColorsManager.kWhiteColor,
            fontFamily: FontsManager.poppinsFontFamily,
            fontSize: fontSize ?? FontsSizeManager.s14,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
