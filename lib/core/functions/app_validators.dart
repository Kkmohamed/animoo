import '../resources/consts_values.dart';

class AppValidators {
  static String? firstNameValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return ConstsValuesManager.thisFieldIsRequired;
    } else if (value.length < 3) {
      return ConstsValuesManager.firstNameMustBeAtLeastThreeCharacters;
    }
    return null;
  }

  static String? lastNameValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return ConstsValuesManager.thisFieldIsRequired;
    } else if (value.length < 3) {
      return ConstsValuesManager.lastNameMustBeAtLeastThreeCharacters;
    }
    return null;
  }

  static String? emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return ConstsValuesManager.thisFieldIsRequired;
    } else if (!isEmail(value.trim())) {
      return ConstsValuesManager.pleaseEnterAValidEmail;
    }
    return null;
  }

  static bool isEmail(String value) {
    String pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    RegExp regExp = RegExp(pattern);
    return regExp.hasMatch(value);
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return ConstsValuesManager.enterYourPassword;
    } else if (!isPassword(value)) {
      return ConstsValuesManager
          .pleaseAddAllNecessaryCharactersToCreateSafePassword;
    }
    return null;
  }

  static String? confirmPasswordValidator(
    String? valuePassword,
    String? valueConfirmPassword,
  ) {
    if (valuePassword == null || valuePassword.trim().isEmpty) {
      return ConstsValuesManager.enterYourPassword;
    } else if (valuePassword != valueConfirmPassword) {
      return ConstsValuesManager.passwordAndConfirmPasswordMustBeTheSame;
    }
    return null;
  }

  static bool isPassword(String value) {
    String pattern =
        r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^a-zA-Z0-9]).{12,}$';
    RegExp regExp = RegExp(pattern);
    return regExp.hasMatch(value);
  }

  static String? phoneValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return ConstsValuesManager.enterYourPhone;
    } else if (!isPhone(value.trim())) {
      return ConstsValuesManager.pleaseEnterAValidPhoneNumber;
    }
    return null;
  }

  static bool isPhone(String value) {
    String pattern = r'^(\+20|0)?1[0125][0-9]{8}$';
    RegExp regExp = RegExp(pattern);
    return regExp.hasMatch(value);
  }
}
