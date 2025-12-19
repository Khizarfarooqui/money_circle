import 'dart:developer';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import '../../../common_imports.dart';
import '../../../repositories/auth_repository.dart';
import '../../../utils/validators/email_password_validator.dart';
import '../../../utils/validators/password_validator.dart';
import '../../login/login_screen.dart';
import '../new_password_screen.dart';

class NewPasswordController extends GetxController {
  final NewPasswordArgs args;

  NewPasswordController({required this.args});

  final formKey = GlobalKey<FormState>();
  final TextEditingController newPasswordTEC = TextEditingController();
  final TextEditingController confirmNewPasswordTEC = TextEditingController();
  final passwordError = Rxn<String>();
  final confirmPasswordError = Rxn<String>();
  final validator = EmailPasswordValidator();



  RxBool isFormValid = false.obs;
  RxBool isRemember = false.obs;
  RxBool passwordVisible = false.obs;
  RxBool confirmPasswordVisible = false.obs;
  final authRepository = AuthRepository();
  final obsecurePassword = true.obs;
  final obsecureConfirmPassword = true.obs;


  String? validateConfirmPassword(String value) {
    if (value.isEmpty) {
      confirmPasswordError.value = 'Please confirm your password';
      return confirmPasswordError.value;
    } else if (value != newPasswordTEC.text) {
      confirmPasswordError.value = 'Passwords do not match';
      return confirmPasswordError.value;
    }

    confirmPasswordError.value = '';
    return null;
  }

  String? validatePassword(String value) {
    if (value.isEmpty) {
      return 'Please insert your password';
    }
    if (value.length < 8) {
      return 'Password entered does not match the criteria.';
    }
    if (!RegExp(r'[A-Z]').hasMatch(value) ||
        !RegExp(r'[a-z]').hasMatch(value) ||
        !RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password entered does not match the criteria.';
    }
    return null;
  }

  void validatePasswordField() {
    final password = newPasswordTEC.text.trim();

    if (password.isEmpty) {
      passwordError.value = 'Password can\'t be empty';
    } else if (validator.passwordValidator.isNotValidPassword(password)) {
      passwordError.value = PasswordValidator.errorMessage;
    } else {
      passwordError.value = null;
    }

    // Optional: update confirm password if already filled
    if (confirmNewPasswordTEC.text.trim().isNotEmpty) {
      validateConfirmPasswordField();
    }

    _updateIsFormValid();
  }
  void validateConfirmPasswordField() {
    final password = newPasswordTEC.text.trim();
    final confirmPassword = confirmNewPasswordTEC.text.trim();

    if (confirmPassword.isEmpty) {
      confirmPasswordError.value = 'Confirm Password can\'t be empty';
    } else if (passwordError.value == null && confirmPassword != password) {
      confirmPasswordError.value = 'Password does not match.';
    } else {
      confirmPasswordError.value = null;
    }

    _updateIsFormValid();
  }

  // void validatePasswords() {
  //   final password = newPasswordTEC.text.trim();
  //   final confirmPassword = confirmNewPasswordTEC.text.trim();
  //
  //   final passwordValidationMessage = validatePassword(password);
  //   if (passwordValidationMessage != null) {
  //     passwordError.value = passwordValidationMessage;
  //   } else {
  //     passwordError.value = '';
  //   }
  //
  //   if (confirmPassword.isEmpty) {
  //     confirmPasswordError.value = 'Confirm Password can\'t be empty';
  //   } else if (passwordError.value.isEmpty && confirmPassword != password) {
  //     confirmPasswordError.value = 'Password does not match.';
  //   } else {
  //     confirmPasswordError.value = '';
  //   }
  //
  //   _updateIsFormValid();
  // }

  _updateIsFormValid() {
    isFormValid.value = newPasswordTEC.text.isNotEmpty &&
        confirmNewPasswordTEC.text.isNotEmpty &&
        passwordError().isNullOrEmpty() &&
        confirmPasswordError().isNullOrEmpty();
  }



  void validateForm() {
    isFormValid.value = newPasswordTEC.text.isNotEmpty &&
        confirmNewPasswordTEC.text.isNotEmpty &&
        newPasswordTEC.text == confirmNewPasswordTEC.text;
  }


  void onPressContinue() async {
    if (formKey.currentState!.validate()) {
      final password = newPasswordTEC.text;
      validatePasswordField();
      validateConfirmPasswordField();

      final response = await authRepository.authChangePasswordApi(password: password, countryCode: args.countryCode, phone: args.phoneNumber).showLoader();

      if (response.success == true) {
        LoginScreenGetPage.offAllName(
            arg: LoginArgs(fromLogout: true));
        response.message.showSuccessToast();
      } else {
        log("Password change failed");
        response.message?.showErrorToast();
      }
    }
  }



// void onPressContinue() async{
//   if (formKey.currentState!.validate()) {
//     final response = await authRepository
//         .changePasswordApi(password: newPasswordTEC.text)
//         .showLoader();
//     if (response.success == true) {
//      Get.offAllNamed(DashboardScreen.name);
//      response.message.showSuccessToast();
//     } else {
//       log("password chang failed");
//       response.message?.showErrorToast();
//     }
//   }
// }
}


