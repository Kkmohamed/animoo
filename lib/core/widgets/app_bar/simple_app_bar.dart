import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/padding_manager.dart';
import 'package:animoo/core/resources/width_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SimpleAppBar extends StatelessWidget implements PreferredSizeWidget {
  const new({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: ColorsManager.kWhiteColor,
      titleSpacing: 0,
      leadingWidth: WidthManager.w38,
      title: InkWell(
        onTap: () {
          Navigator.pop(context);
        },
        child: Text(
          title,
          style: TextStyle(
            fontSize: FontsSizeManager.s20,
            fontFamily: FontsManager.otamaFontFamily,
            color: ColorsManager.kPrimaryColor,
          ),
        ),
      ),
      leading: Padding(
        padding: EdgeInsets.only(
          left: PaddingManager.pw18,
          bottom: PaddingManager.ph4,
        ),
        child: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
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
