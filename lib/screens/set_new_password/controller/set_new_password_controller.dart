import 'dart:developer';

import 'package:financial_familia/screens/dashboard/dashboard_screen.dart';
import 'package:financial_familia/screens/login/login_screen.dart';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';

import '../../../common_imports.dart';
import '../../../repositories/auth_repository.dart';
import '../set_new_password_screen.dart';

class SetNewPasswordController extends GetxController {
  // final SetNewPasswordArgs args;
  //
  // SetNewPasswordController({required this.args});

  final formKey = GlobalKey<FormState>();
  final TextEditingController newPasswordTEC = TextEditingController();
  final TextEditingController confirmNewPasswordTEC = TextEditingController();
  RxString passwordError = ''.obs;
  RxString confirmPasswordError = ''.obs;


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

  void validatePasswords() {
    final password = newPasswordTEC.text.trim();
    final confirmPassword = confirmNewPasswordTEC.text.trim();

    final passwordValidationMessage = validatePassword(password);
    if (passwordValidationMessage != null) {
      passwordError.value = passwordValidationMessage;
    } else {
      passwordError.value = '';
    }

    if (confirmPassword.isEmpty) {
      confirmPasswordError.value = 'Confirm Password can\'t be empty';
    } else if (passwordError.value.isEmpty && confirmPassword != password) {
      confirmPasswordError.value = 'Password does not match.';
    } else {
      confirmPasswordError.value = '';
    }

    _updateIsFormValid();
  }

  void _updateIsFormValid() {
    isFormValid.value =
        passwordError.value.isEmpty &&
            confirmPasswordError.value.isEmpty &&
            newPasswordTEC.text.trim().isNotEmpty &&
            confirmNewPasswordTEC.text.trim().isNotEmpty;
  }



  void validateForm() {
    isFormValid.value = newPasswordTEC.text.isNotEmpty &&
        confirmNewPasswordTEC.text.isNotEmpty &&
        newPasswordTEC.text == confirmNewPasswordTEC.text;
  }


  void onPressContinue() async {
    if (formKey.currentState!.validate()) {
      final password = newPasswordTEC.text;

      final response = await authRepository.changePasswordApi(password: password).showLoader();

      if (response.success == true) {
        Get.offAllNamed(
          DashboardScreen.name,
        );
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


