import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/consts_values.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/height_manager.dart';
import 'package:animoo/core/resources/width_manager.dart';
import 'package:animoo/core/widgets/spacing/vertical_space.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,

          child: Column(
            children: [
              SvgPicture.asset(
                AssetsValuesManager.appLogoSvg,
                width: WidthManager.w72,
              ),
              Text(
                ConstsValuesManager.animoo,
                style: TextStyle(
                  fontSize: FontsSizeManager.s11_44,
                  color: ColorsManager.kBlackColor,
                  fontFamily: FontsManager.originalSurferFontFamily,
                ),
              ),
              VerticalSpace(height: HeightManager.h9_15),
              Text(
                ConstsValuesManager.login,
                style: TextStyle(
                  fontSize: FontsSizeManager.s38_21,
                  color: ColorsManager.kPrimaryColor,
                  fontFamily: FontsManager.otamaFontFamily,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
