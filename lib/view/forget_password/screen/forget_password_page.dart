import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/consts_values.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/padding_manager.dart';
import 'package:animoo/core/resources/routes_manager.dart';
import 'package:animoo/core/widgets/app_bar/simple_app_bar.dart';
import 'package:animoo/core/widgets/buttons/app_button.dart';
import 'package:animoo/core/widgets/custom_required_field.dart';
import 'package:flutter/material.dart';

import '../../../core/resources/height_manager.dart';
import '../../../core/widgets/spacing/vertical_space.dart';

class ForgetPasswordPage extends StatelessWidget {
  const ForgetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SimpleAppBar(title: ConstsValuesManager.back),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(
              horizontal: PaddingManager.pw18,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                VerticalSpace(height: HeightManager.h9_15),
                Text(
                  ConstsValuesManager.forgetYourPassword,
                  style: TextStyle(
                    fontSize: FontsSizeManager.s20,
                    fontFamily: FontsManager.otamaFontFamily,
                    color: ColorsManager.kPrimaryColor,
                  ),
                ),
                VerticalSpace(height: HeightManager.h6),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: PaddingManager.pw4),
                  child: Text(
                    ConstsValuesManager
                        .pleaseEnterTheEmailAddressAssociatedWithYourAccountAndWeWillSendYouOtpToResetYourPassword,
                    style: TextStyle(
                      color: ColorsManager.kGrey4Color,
                      fontFamily: FontsManager.poppinsFontFamily,
                      fontSize: FontsSizeManager.s14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                VerticalSpace(height: HeightManager.h58),
                CustomRequiredField(
                  keyboardType: TextInputType.emailAddress,
                  title: ConstsValuesManager.email,
                  hintText: ConstsValuesManager.enterYourEmailAddress,
                  controller: TextEditingController(),
                ),
                VerticalSpace(height: HeightManager.h151),
                AppButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed(RoutesName.otpVerfication);
                  },
                  text: ConstsValuesManager.sendCode,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
