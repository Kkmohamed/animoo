import 'dart:io';

import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/border_radius_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/height_manager.dart';
import 'package:animoo/core/resources/padding_manager.dart';
import 'package:animoo/core/widgets/spacing/vertical_space.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

import '../resources/consts_values.dart';

class CustomSelectImageWidget extends StatelessWidget {
  const new({super.key, this.file, required this.onTapAtSelectImage});
  final File? file;
  final Function() onTapAtSelectImage;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapAtSelectImage,
      child: SizedBox(
        width: double.infinity,
        child: DottedBorder(
          options: RoundedRectDottedBorderOptions(
            padding: EdgeInsets.symmetric(
              vertical: PaddingManager.ph67,
              horizontal: PaddingManager.pw20,
            ),
            radius: Radius.circular(BorderRadiusManager.br10),
            color: ColorsManager.kPrimaryColor,
          ),
          child: SizedBox(
            height: HeightManager.h100,
            width: double.infinity,
            child: file != null
                ? Image.file(file!)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.image,
                        color: ColorsManager.kPrimaryColor,
                        size: FontsSizeManager.s28,
                      ),
                      VerticalSpace(height: HeightManager.h16),
                      Text(
                        ConstsValuesManager.selectFile,
                        style: TextStyle(
                          fontSize: FontsSizeManager.s16,
                          fontWeight: FontWeight.w500,
                          fontFamily: FontsManager.poppinsFontFamily,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
