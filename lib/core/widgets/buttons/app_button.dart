import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/border_radius_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/height_manager.dart';
import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  const new({super.key, required this.onPressed, required this.text});
  final void Function()? onPressed;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          fixedSize: Size(double.infinity, HeightManager.h44),
          foregroundColor: ColorsManager.kWhiteColor,
          backgroundColor: ColorsManager.kPrimaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(BorderRadiusManager.br5),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontFamily: FontsManager.poppinsFontFamily,
            fontSize: FontsSizeManager.s14,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
