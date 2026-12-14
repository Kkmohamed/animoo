import 'package:animoo/core/resources/assets_values_manager.dart';
import 'package:animoo/core/resources/colors_manager.dart';
import 'package:animoo/core/resources/consts_values.dart';
import 'package:animoo/core/resources/fonts_size_manager.dart';
import 'package:animoo/core/resources/padding_manager.dart';
import 'package:animoo/core/resources/routes_manager.dart';
import 'package:animoo/core/widgets/app_bar/simple_app_bar.dart';
import 'package:animoo/core/widgets/buttons/app_button.dart';
import 'package:flutter/material.dart';

import '../../../core/resources/height_manager.dart';
import '../../../core/widgets/spacing/vertical_space.dart';
import '../../../core/widgets/verfications/app_otp_verfication_text_field.dart';

class OtpVerficationPage extends StatelessWidget {
  const OtpVerficationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SimpleAppBar(title: ConstsValuesManager.cancel),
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
                  ConstsValuesManager.otpVerfication,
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
                        .pleaseEnterThe4DigitCodeSentYourPhoneNumber,
                    style: TextStyle(
                      color: ColorsManager.kGrey4Color,
                      fontFamily: FontsManager.poppinsFontFamily,
                      fontSize: FontsSizeManager.s14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                VerticalSpace(height: HeightManager.h41),
                AppOtpVerificationTextField(
                  onCompleted: (value) {
                    Navigator.of(context)
                        .pushNamed(RoutesName.createNewPassword);
                  },
                ),
                VerticalSpace(height: HeightManager.h151),
                AppButton(
                  onPressed: () {
                    Navigator.of(context)
                        .pushNamed(RoutesName.createNewPassword);
                  },
                  text: ConstsValuesManager.confirm,
                ),
                VerticalSpace(height: HeightManager.h6),
                Align(
                  child: Text(
                    ConstsValuesManager.resendCodeIn,
                    style: TextStyle(
                      fontFamily: FontsManager.poppinsFontFamily,
                      fontSize: FontsSizeManager.s12,
                      fontWeight: FontWeight.w400,
                      color: ColorsManager.kBlackColor,
                    ),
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
