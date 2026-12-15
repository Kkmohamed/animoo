import 'package:animoo/controller/sign_up_controller.dart';
import 'package:animoo/view/signup/widget/sign_up_form.dart';
import 'package:flutter/material.dart';

import '../../../core/resources/consts_values.dart';
import '../../../core/resources/height_manager.dart';
import '../../../core/resources/padding_manager.dart';
import '../../../core/widgets/app_logo_and_title_widget.dart';
import '../../../core/widgets/buttons/app_button.dart';
import '../../../core/widgets/spacing/vertical_space.dart';
import '../widget/bottom_nav_bar_sign_up_page.dart';
import '../widget/sign_up_title.dart';

class SignupPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  late SignUpController signUpController;

  @override
  void initState() {
    super.initState();
    signUpController = SignUpController();
  }

  @override
  void dispose() {
    signUpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            width: double.infinity,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: PaddingManager.pw18),
              child: Column(
                children: [
                  AppLogoAndTitleidget(),
                  VerticalSpace(height: HeightManager.h9_15),
                  TitleSignUp(),
                  SignUpForm(
                    fileImage: signUpController.fileImage,
                    onChangedPassword: (value) {
                      signUpController.onChangePassword(value);
                      setState(() {});
                    },
                    formKey: signUpController.formKey,
                    onPressedAtEyePassword: () {
                      signUpController.onPressedAtEyePassword();
                      setState(() {});
                    },
                    onPressedAtEyeConfirmPassword: () {
                      signUpController.onPressedAtEyeConfirmPassword();
                      setState(() {});
                    },
                    firstNameController: signUpController.firstNameController,
                    lastNameController: signUpController.lastNameController,
                    emailController: signUpController.emailController,
                    phoneController: signUpController.phoneController,
                    passwordController: signUpController.passwordController,
                    confirmPasswordController:
                        signUpController.confirmPasswordController,
                    visiblePassword: signUpController.visiblePassword,
                    visibleConfirmPassword:
                        signUpController.visibleConfirmPassword,
                    onTapAtSelectImage: () async {
                      await signUpController.onTapAtSelectImage(context);
                      setState(() {});
                    },
                    selectImageStatus: signUpController.selectImageStatus,
                    onChanged: (String value) {
                      signUpController.onChanged(value);
                      setState(() {});
                    },
                  ),
                  AppButton(
                    onPressed: signUpController.signUpActive
                        ? () async {
                            signUpController.onTapSignUp();
                            setState(() {});
                          }
                        : null,
                    text: ConstsValuesManager.signUp,
                  ),
                  VerticalSpace(height: HeightManager.h8),
                  BottomNavBarSignUpPage(
                    onPressedAtLogin: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  VerticalSpace(height: HeightManager.h20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
