import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/width_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppLogoWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      AssetsValuesManager.appLogoSvg,
      width: WidthManager.w72,
    );
  }
}
