class PasswordValidator {
  static const String errorMessage =
      "Password entered does not match the criteria.";

  static const String infoMessage =
      "Your password must be at least 8 characters long and include at least one uppercase letter, one lowercase letter, and one number. Please revise your password to meet these criteria";

  final RegExp regex = RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9]).{8,}$');

  bool isValidPassword(String value) {
    return regex.hasMatch(value);
  }

  bool isNotValidPassword(String value) {
    return !regex.hasMatch(value);
  }
}
