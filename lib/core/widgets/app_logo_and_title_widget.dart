import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/consts_values.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/widgets/app_logo_widget.dart';
import 'package:flutter/material.dart';

class AppLogoAndTitleidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppLogoWidget(),
        Text(
          ConstsValuesManager.animoo,
          style: TextStyle(
            fontSize: FontsSizeManager.s11_44,
            color: ColorsManager.kBlackColor,
            fontFamily: FontsManager.originalSurferFontFamily,
          ),
        ),
      ],
    );
  }
}
