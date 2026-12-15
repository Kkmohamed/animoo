import 'dart:io';

import 'package:animoo/core/functions/image_picker_service.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../core/resources/consts_values.dart';

class SignUpController {
  late GlobalKey<FormState> formKey;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  bool visiblePassword = false;
  bool visibleConfirmPassword = false;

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
    if (value.length < 12) {
      _changeRule(0, false);
    } else {
      _changeRule(0, true);
    }
    if (!value.contains(RegExp(r"[A-Z]"))) {
      _changeRule(1, false);
    } else {
      _changeRule(1, true);
    }

    if (!value.contains(RegExp(r"[a-z]"))) {
      _changeRule(2, false);
    } else {
      _changeRule(2, true);
    }
    if (!value.contains(RegExp(r"[0-9]"))) {
      _changeRule(4, false);
    } else {
      _changeRule(4, true);
    }
    if (!value.contains(RegExp(r"[!@#$%^&*()]"))) {
      _changeRule(3, false);
    } else {
      _changeRule(3, true);
    }
  }

  Future<void> onTapAtSelectImage() async {
    fileImage = await ImagePickerService.pickImage(ImageSource.camera);
  }
}
