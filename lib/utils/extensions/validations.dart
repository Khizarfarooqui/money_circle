import 'object_extension.dart';

class Validations {
  static Validations? _instance;

  static Validations get mInstance => _instance ??= Validations();

  bool isFieldEmpty(String? field) {
    return field.isNullOrEmpty();
  }

  bool isInvalidEmail(String field) {
    final emailRegExp = RegExp(
      r'^[\w-]+(?:\.[\w-]+)*@[a-zA-Z]+(?:\.[a-zA-Z]{2,4}){1,2}$',
    );
    return !emailRegExp.hasMatch(field);
  }

  bool isInvalidPhone(String field) {
    return field.length < 10;
  }

  bool isInvalidPassword(String field) {
    return field.length < 8;
  }

  bool passwordMatch(String field1, String field2) {
    if (field1.isNotNullOrEmpty() && field2.isNotNullOrEmpty()) {
      return field1 == field2;
    }
    return false;
  }

  bool isOtpIncomplete(String otp1, String otp2, String otp3, String otp4) {
    return otp1.isEmpty || otp2.isEmpty || otp3.isEmpty || otp4.isEmpty;
  }

  bool containsNumber(String str) {
    final RegExp numberPattern = RegExp(r'\d');
    return numberPattern.hasMatch(str);
  }

  bool containsUpperCase(String str) {
    final RegExp upperCasePattern = RegExp(r'[A-Z]');
    return upperCasePattern.hasMatch(str);
  }

  bool containsLowerCase(String str) {
    final RegExp lowerCasePattern = RegExp(r'[a-z]');
    return lowerCasePattern.hasMatch(str);
  }

  bool containsSpecialCharacter(String str) {
    final RegExp specialCharPattern = RegExp(r'[!@#$%^&*(),.?":{}|<>]');
    return specialCharPattern.hasMatch(str);
  }

  bool validatePassword(String value) {
    // Use a regular expression to define the password pattern
    // The pattern enforces the following rules:
    // - At least 8 characters: {8,}
    // - At least one uppercase letter: [A-Z]
    // - At least one special character: [!@#\$%^&*()]
    // String pattern = r'^(?=.*[A-Z])(?=.*[!@#\$%^&*()])(.{8,})$';
    // RegExp regExp = RegExp(pattern);
    String pattern =
        r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$%^&*()]).{8,}$';

    RegExp regExp = RegExp(pattern);
    return regExp.hasMatch(value);
  }
}
