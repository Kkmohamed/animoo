import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/consts_values.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/width_manager.dart';
import 'package:animoo/core/widgets/spacing/horizontal_space.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class BottomNavBarSignUpPage extends StatelessWidget {
  const new({super.key, required this.onPressedAtLogin});

  final void Function()? onPressedAtLogin;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: TextStyle(
            fontSize: FontsSizeManager.s14,
            fontFamily: FontsManager.poppinsFontFamily,
            fontWeight: FontWeight.w500,
          ),
          children: [
            TextSpan(
              text: ConstsValuesManager.haveAnAccountAlready,
              style: TextStyle(color: ColorsManager.kGrey3Color),
            ),
            WidgetSpan(child: HorizontalSpace(width: WidthManager.w4)),
            TextSpan(
              recognizer: TapGestureRecognizer()..onTap = onPressedAtLogin,
              text: ConstsValuesManager.login,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: ColorsManager.kPrimaryColor,
                decoration: TextDecoration.underline,
                decorationStyle: TextDecorationStyle.solid,
                decorationColor: ColorsManager.kPrimaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
