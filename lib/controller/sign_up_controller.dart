import 'dart:io';

import 'package:animoo/core/enums/select_image_status.dart';
import 'package:animoo/core/functions/show_select_image_model_bottom_sheet.dart';
import 'package:animoo/core/resources/extensions.dart';
import 'package:animoo/data/network/auth_api.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../core/functions/image_picker_service.dart';
import '../core/resources/consts_values.dart';

class SignUpController {
  SelectImageStatus selectImageStatus = SelectImageStatus.normal;
  late GlobalKey<FormState> formKey;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  bool visiblePassword = false;
  bool visibleConfirmPassword = false;
  bool signUpActive = false;

  File? fileImage;

  void initState() {
    initControllers();
  }

  void dispose() {
    disposeControllers();
  }

  void initControllers() {
    formKey = GlobalKey<FormState>();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  void disposeControllers() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }

  SignUpController() {
    initState();
  }

  void _changeRule(int index, bool value) {
    ConstsListManager.passwordRulrsRequirements[index][ConstsValuesManager
            .valid] =
        value;
  }

  void onChangePassword(String value) {
    passwordController.text = passwordController.getText;
    if (value.trim().length < 12) {
      _changeRule(0, false);
    } else {
      _changeRule(0, true);
    }
    if (!value.trim().contains(RegExp(r"[A-Z]"))) {
      _changeRule(1, false);
    } else {
      _changeRule(1, true);
    }

    if (!value.trim().contains(RegExp(r"[a-z]"))) {
      _changeRule(2, false);
    } else {
      _changeRule(2, true);
    }
    if (!value.trim().contains(RegExp(r"[0-9]"))) {
      _changeRule(4, false);
    } else {
      _changeRule(4, true);
    }
    if (!value.trim().contains(RegExp(r"[!@#$%^&*()]"))) {
      _changeRule(3, false);
    } else {
      _changeRule(3, true);
    }
  }

  Future<void> onTapAtSelectImage(BuildContext context) async {
    await showSelectImageModelBottomSheet(
      context,
      () async {
        fileImage = await ImagePickerService.pickImage(ImageSource.gallery);
        Navigator.of(context).pop();
      },
      () async {
        fileImage = await ImagePickerService.pickImage(ImageSource.camera);
        Navigator.of(context).pop();
      },
    );

    if (fileImage == null) {
      selectImageStatus = SelectImageStatus.noImageSelected;
    } else {
      selectImageStatus = SelectImageStatus.imageSelected;
    }
  }

  void onTapSignUp() async {
    if (selectImageStatus == SelectImageStatus.normal) {
      selectImageStatus = SelectImageStatus.noImageSelected;
    }
    if (formKey.currentState?.validate() ??
        false && selectImageStatus == SelectImageStatus.imageSelected) {
      await AuthApi.signup(fileImage!);
    }
  }

  void onChanged(String value) {
    if (selectImageStatus == SelectImageStatus.normal) {
      selectImageStatus = SelectImageStatus.noImageSelected;
    }
    if (formKey.currentState?.validate() ??
        false && selectImageStatus == SelectImageStatus.imageSelected) {
      signUpActive = true;
    } else {
      signUpActive = false;
    }
  }

  void onPressedAtEyePassword() {
    visiblePassword = !visiblePassword;
  }

  void onPressedAtEyeConfirmPassword() {
    visibleConfirmPassword = !visibleConfirmPassword;
  }
}
