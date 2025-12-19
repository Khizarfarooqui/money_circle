import 'package:get/get.dart';

import 'password_validator.dart';

class EmailPasswordValidator {
  final passwordValidator = PasswordValidator();

  String? validateEmail({required String email}) {
    if (email.isEmpty) {
      return "Please enter your email address";
    }
    if (!email.isEmail) {
      return "Please enter valid email address";
    }
    return null;
  }

  String? validate(
      {required String email,
        required String password,
        bool passwordSpecialCaseCheck = false}) {
    final errorMessage = validateEmail(email: email);
    if (errorMessage != null) {
      return errorMessage;
    }
    if (password.isEmpty) {
      return "Please enter password";
    }

    if (passwordSpecialCaseCheck) {
      final isNotValidPassword = passwordValidator.isNotValidPassword(password);

      if (isNotValidPassword) {
        return PasswordValidator.errorMessage;
      }
    }

    return null;
  }
}
