import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/consts_values.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:flutter/material.dart';

class TitleLoginPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      ConstsValuesManager.login,
      style: TextStyle(
        fontSize: FontsSizeManager.s38_21,
        color: ColorsManager.kPrimaryColor,
        fontFamily: FontsManager.otamaFontFamily,
      ),
    );
  }
}
