import 'dart:io';

import 'package:animoo/core/enums/select_image_status.dart';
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
  const new({
    super.key,
    this.file,
    required this.onTapAtSelectImage,
    required this.selectImageStatus,
  });
  final File? file;
  final Function() onTapAtSelectImage;
  final SelectImageStatus selectImageStatus;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapAtSelectImage,
      child: file == null
          ? NotFoundImage(selectImageStatus: selectImageStatus)
          : FoundImage(file: file!, selectImageStatus: selectImageStatus),
    );
  }
}

class FoundImage extends StatelessWidget {
  const FoundImage({
    super.key,
    required this.file,
    required this.selectImageStatus,
  });
  final File file;
  final SelectImageStatus selectImageStatus;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: DottedBorder(
        options: RoundedRectDottedBorderOptions(
          // padding: EdgeInsets.symmetric(
          //   vertical: PaddingManager.ph67,
          //   horizontal: PaddingManager.pw20,
          // ),
          radius: Radius.circular(BorderRadiusManager.br10),
          color: selectImageStatus == SelectImageStatus.normal
              ? ColorsManager.kPrimaryColor
              : selectImageStatus == SelectImageStatus.noImageSelected
              ? ColorsManager.kRedColor
              : ColorsManager.kGreenColor,
        ),
        child: ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(BorderRadiusManager.br10),
          child: SizedBox(width: double.infinity, child: Image.file(file)),
        ),
      ),
    );
  }
}

class NotFoundImage extends StatelessWidget {
  const NotFoundImage({super.key, required this.selectImageStatus});

  final SelectImageStatus selectImageStatus;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: DottedBorder(
        options: RoundedRectDottedBorderOptions(
          padding: EdgeInsets.symmetric(
            vertical: PaddingManager.ph67,
            horizontal: PaddingManager.pw20,
          ),
          radius: Radius.circular(BorderRadiusManager.br10),
          color: selectImageStatus == SelectImageStatus.normal
              ? ColorsManager.kPrimaryColor
              : selectImageStatus == SelectImageStatus.noImageSelected
              ? ColorsManager.kRedColor
              : ColorsManager.kGreenColor,
        ),
        child: SizedBox(
          height: HeightManager.h100,
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                Icons.image,
                color: selectImageStatus == SelectImageStatus.normal
                    ? ColorsManager.kPrimaryColor
                    : selectImageStatus == SelectImageStatus.noImageSelected
                    ? ColorsManager.kRedColor
                    : ColorsManager.kGreenColor,
                size: FontsSizeManager.s28,
              ),
              VerticalSpace(height: HeightManager.h16),
              Text(
                ConstsValuesManager.selectYourImage,
                style: TextStyle(
                  color: selectImageStatus == SelectImageStatus.normal
                      ? ColorsManager.kPrimaryColor
                      : selectImageStatus == SelectImageStatus.noImageSelected
                      ? ColorsManager.kRedColor
                      : ColorsManager.kGreenColor,
                  fontSize: FontsSizeManager.s16,
                  fontWeight: FontWeight.w500,
                  fontFamily: FontsManager.poppinsFontFamily,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
