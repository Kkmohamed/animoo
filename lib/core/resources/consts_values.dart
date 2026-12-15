class ConstsValuesManager {
  static const String animoo = 'Animoo';
  static const String back = 'Back';
  static const String login = 'Log In';
  static const String email = 'Email';
  static const String confirm = 'Confirm';
  static const String password = 'Password';
  static const String newPassword = 'New Password';
  static const String confirmPassword = 'Confirm Password';
  static const String createNewPassword = 'Create New Password';
  static const String forgetYourPassword = 'Forget Your Password ?';
  static const String otpVerfication = 'OTP Verfication';
  static const String
  pleaseEnterTheEmailAddressAssociatedWithYourAccountAndWeWillSendYouOtpToResetYourPassword =
      "Please enter the email address associated with your account, and we\'ll send you OTP to reset your password.";
  static const String pleaseEnterThe4DigitCodeSentYourPhoneNumber =
      'Please enter the 4 digit code sent your phone number';
  static const String resendCodeIn = 'Resend Code In';
  static const String phone = 'Phone';
  static const String enterYourEmailAddress = 'Enter your email address';
  static const String firstName = 'First Name';
  static const String lastName = 'Last Name';
  static const String enterYourPhone = 'Enter your phone';
  static const String enterYourPassword = 'Enter your password';
  static const String uploadImageForYourProfile =
      'Upload Image For Your Profile';

  static const String pleaseAddAllNecessaryCharactersToCreateSafePassword =
      "Please add all necessary characters to create safe password.";
  static const String forgotPassword = 'Forget Password....?';
  static const String enterYourFirstName = 'Enter your first name';
  static const String enterYourLastName = 'Enter your last name';
  static const String dontHaveAnAccount = 'Don\'t have an account?';
  static const String haveAnAccountAlready = 'Have an account already';
  static const String signUpNow = 'Sign up now';
  static const String signUp = 'Sign up';
  static const String fieldRequired = 'This Field is required';
  static const String selectFile = 'Select file';
  static const String selectYourImage = 'Select Image';
  static const String sendCode = 'Send Code';
  static const String submit = 'Submit';

  static const String cancel = 'Cancel';

  static const String firstNameMustBeAtLeastThreeCharacters =
      "First Name Must Be At Least Three Characters";
  static const String lastNameMustBeAtLeastThreeCharacters =
      "Last Name Must Be At Least Three Characters";
  static const String thisFieldIsRequired = "This Field Is Required";
  static const String pleaseEnterAValidEmail = "Please Enter A Valid Email";
  static const String pleaseEnterAValidPhoneNumber =
      "Please Enter A Valid Phone Number";

  static const String title = "title";

  static const String valid = "valid";

  static const String passwordAndConfirmPasswordMustBeTheSame =
      "Password And Confirm Password Must Be The Same";

  static const String enterYourConfirmPassword = "Enter Your Confirm Password";
  static const String camera = "Camera";
  static const String photoGallery = "Photo Gallery";

  static const String someThingWentWrong = "Something Went Wrong";

  // Dio Exception Error Messages
  static const String connectionTimeout = "Connection timeout with API server";
  static const String sendTimeout = "Send timeout with API server";
  static const String receiveTimeout = "Receive timeout with API server";
  static const String badCertificate = "Bad certificate with API server";
  static const String badResponse = "Bad response from API server";
  static const String connectionError =
      "No internet connection or server is unreachable";
  static const String unknown = "An unknown error occurred. Please try again";
  static const String transformTimeout = "Data transformation timeout";

  static const String image = 'image';
}

class ConstsListManager {
  static List<Map<String, dynamic>> passwordRulrsRequirements = [
    {
      ConstsValuesManager.title: 'Minimum 12 characters',
      ConstsValuesManager.valid: false,
    },
    {
      ConstsValuesManager.title: 'At least one uppercase letter',
      ConstsValuesManager.valid: false,
    },
    {
      ConstsValuesManager.title: 'At least one lowercase letter',
      ConstsValuesManager.valid: false,
    },
    {
      ConstsValuesManager.title: 'At least one special character',
      ConstsValuesManager.valid: false,
    },
    {
      ConstsValuesManager.title: 'At least one number',
      ConstsValuesManager.valid: false,
    },
  ];
}
