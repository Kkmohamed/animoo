import 'package:flutter/material.dart';

import '../resources/border_radius_manager.dart';
import '../resources/colors_manager.dart';
import '../resources/consts_values.dart';
import '../resources/fonts_size_manager.dart';
import '../resources/height_manager.dart';
import '../widgets/buttons/app_button.dart';
import '../widgets/spacing/vertical_space.dart';

Future<void> showSelectImageModelBottomSheet(
  BuildContext context,
  void Function() onTapAtGallery,
  void Function() onTapAtCamera,
) async {
  await showModalBottomSheet(
    backgroundColor: Colors.transparent,
    context: context,
    builder: (context) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppButton(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(BorderRadiusManager.br5),
              topRight: Radius.circular(BorderRadiusManager.br5),
            ),
            onPressed: onTapAtGallery,
            text: ConstsValuesManager.photoGallery,
            backgroundColor: ColorsManager.kWhiteColor,
            height: HeightManager.h61,
            textColor: ColorsManager.kPrimaryColor,
            fontSize: FontsSizeManager.s18,
          ),
          Divider(height: 1, thickness: 1, color: Color(0xffD8D8D8)),
          AppButton(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(BorderRadiusManager.br5),
              bottomRight: Radius.circular(BorderRadiusManager.br5),
            ),
            onPressed: onTapAtCamera,
            text: ConstsValuesManager.camera,
            backgroundColor: ColorsManager.kWhiteColor,
            height: HeightManager.h61,
            textColor: ColorsManager.kPrimaryColor,
            fontSize: FontsSizeManager.s18,
          ),
          VerticalSpace(height: HeightManager.h10),
          AppButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            text: ConstsValuesManager.cancel,
            backgroundColor: ColorsManager.kWhiteColor,
            height: HeightManager.h61,
            textColor: ColorsManager.kPrimaryColor,
            fontSize: FontsSizeManager.s18,
          ),
        ],
      );
    },
  );
}
