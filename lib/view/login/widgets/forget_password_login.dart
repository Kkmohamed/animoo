import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/consts_values.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/height_manager.dart';
import 'package:flutter/material.dart';

class ForgetPasswordLogin extends StatelessWidget {
  const new({super.key, required this.onPressedAtForgetPassword});
  final void Function()? onPressedAtForgetPassword;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: HeightManager.h25,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -10,
            right: 0,
            child: TextButton(
              onPressed: onPressedAtForgetPassword,
              child: Text(
                ConstsValuesManager.forgotPassword,
                style: TextStyle(
                  decoration: TextDecoration.underline,
                  color: ColorsManager.kPrimaryColor,
                  fontSize: FontsSizeManager.s10,
                  fontWeight: FontWeight.bold,
                  fontFamily: FontsManager.poppinsFontFamily,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
