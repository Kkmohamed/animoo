import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/consts_values.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/padding_manager.dart';
import 'package:animoo/core/resources/width_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ForgetPasswordAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      titleSpacing: 0,
      leadingWidth: WidthManager.w38,
      title: Text(
        ConstsValuesManager.back,
        style: TextStyle(
          fontSize: FontsSizeManager.s20,
          fontFamily: FontsManager.otamaFontFamily,
          color: ColorsManager.kPrimaryColor,
        ),
      ),
      leading: Padding(
        padding: EdgeInsets.only(
          left: PaddingManager.pw18,
          bottom: PaddingManager.ph4,
        ),
        child: IconButton(
          onPressed: () {},
          icon: Icon(
            CupertinoIcons.back,
            color: ColorsManager.kPrimaryColor,
            size: FontsSizeManager.s20,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
