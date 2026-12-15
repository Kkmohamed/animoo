import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/consts_values.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/height_manager.dart';
import 'package:animoo/core/resources/width_manager.dart';
import 'package:animoo/core/widgets/spacing/horizontal_space.dart';
import 'package:animoo/core/widgets/spacing/vertical_space.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RequiredRulesForPasswordSignUpPage extends StatelessWidget {
  const RequiredRulesForPasswordSignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (ConstsListManager.passwordRulrsRequirements.any(
          (element) => element["valid"] == false,
        ))
          TitleRules(),
        VerticalSpace(height: HeightManager.h11),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: ConstsListManager.passwordRulrsRequirements.length,
          separatorBuilder: (context, index) {
            return VerticalSpace(height: HeightManager.h5);
          },
          itemBuilder: (context, index) {
            bool isValid = ConstsListManager
                .passwordRulrsRequirements[index][ConstsValuesManager.valid];
            return RichText(
              text: TextSpan(
                children: [
                  WidgetSpan(
                    child: Icon(Icons.circle, size: 5.sp),
                    alignment: PlaceholderAlignment.baseline,
                    baseline: TextBaseline.alphabetic,
                  ),
                  WidgetSpan(child: HorizontalSpace(width: WidthManager.w2)),
                  TextSpan(
                    text:
                        ConstsListManager
                            .passwordRulrsRequirements[index][ConstsValuesManager
                            .title],

                    style: TextStyle(
                      color: isValid
                          ? ColorsManager.kGreenColor
                          : ColorsManager.kRedColor,
                      fontSize: FontsSizeManager.s9,
                      fontFamily: FontsManager.poppinsFontFamily,
                      fontWeight: FontWeight.w700,
                      decoration: isValid
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        VerticalSpace(height: HeightManager.h16),
      ],
    );
  }
}

class TitleRules extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      ConstsValuesManager.pleaseAddAllNecessaryCharactersToCreateSafePassword,
      style: TextStyle(
        color: Colors.red,
        fontSize: FontsSizeManager.s10,
        fontFamily: FontsManager.poppinsFontFamily,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
