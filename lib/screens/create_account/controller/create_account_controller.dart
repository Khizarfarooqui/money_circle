import 'dart:developer';

import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/object_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get_storage/get_storage.dart';
import '../../../models/response/authResponse/auth_response.dart';
import '../../../models/response/forgotPasswordOtpResponse/verify_otp_response.dart';
import '../../../network/dio_client.dart';
import '../../../repositories/auth_repository.dart';
import '../../../services/local_storage_service.dart';
import '../../../services/social_login_services.dart';
import '../../../utils/enum/otp_for.dart';
import '../../../utils/extensions/validations.dart';
import '../../../utils/validators/email_password_validator.dart';
import '../../../utils/validators/password_validator.dart';
import '../../enter_otp/enter_otp_screen.dart';
import '../../setup_account/setup_account_screen.dart';
import '../../terms&condition/terms_condition_screen.dart';

class CreateAccountController extends GetxController {
  final TextEditingController emailTEC = TextEditingController();
  final TextEditingController passwordTEC = TextEditingController();
  final TextEditingController confirmPasswordTEC = TextEditingController();
  final TextEditingController phoneNoTEC = TextEditingController();
  final TextEditingController refCodeTEC = TextEditingController();
  RxString phoneError = ''.obs;
  final RxString completePhoneNumber = ''.obs;

  final RxString countryCode = ''.obs;
  final RxString phoneNumber = ''.obs;

  final emailError = Rxn<String>();
  RxString emailTextError = ''.obs;
  final passwordError = Rxn<String>();
  final confirmPasswordError = Rxn<String>();

  RxBool passwordVisible = false.obs;
  RxBool confirmPasswordVisible = false.obs;
  String? token;
  final authRepository = AuthRepository();
  final validator = EmailPasswordValidator();
  final formKey = GlobalKey<FormState>();
  final obsecurePassword = true.obs;
  final obsecureConfirmPassword = true.obs;


  final isFormValid = false.obs;

  void togglePasswordVisibility() {
    passwordVisible.value = !passwordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    confirmPasswordVisible.value = !confirmPasswordVisible.value;
  }


  Future<void> _handleResponse(AuthResponse response) async {
    if (response.success == true) {
      if (!response.isValid()) {
        DioClient.errorMsgSomethingWrong.showErrorToast();
        return;
      }

      LocalStorageService.saveToken(response.data!.token!);

      if (response.data!.isNullOrEmpty()) {
        Get.toNamed(SetupAccountScreen.name);
      } else {
        LocalStorageService.setAutoLogin(true);
      }
    } else {
      response.message.showErrorToast();
    }
  }

  String? validateEmail(String email) {
    if (Validations.mInstance.isFieldEmpty(email)) {
      return 'Email can\'t be empty';
    } else if (Validations.mInstance.isInvalidEmail(email)) {
      return 'Invalid email';
    }
    return null;
  }

  _updateIsFormValid() {
    isFormValid.value = emailTEC.text.isEmail &&
        passwordTEC.text.isNotEmpty &&
        confirmPasswordTEC.text.isNotEmpty &&
        emailError().isNullOrEmpty() &&
        passwordError().isNullOrEmpty() &&
        confirmPasswordError().isNullOrEmpty();
  }

  _checkEmailExists() async {
    final response = await authRepository.checkEmailExist(email: emailTEC.text);

    if (response.success != true) {
      emailError.value = 'This email already exists.';
    } else {
      emailError.value = null;
    }


    _updateIsFormValid();
  }

  Future<void> createFcmToken() async {
    log("FFCM RUN");
    if (token == null) {
      try {
        token = await FirebaseMessaging.instance.getToken();
        log("FFCM token: ${token}");

      } catch (e) {
        debugPrint(e.toString());
      }
    }
  }

  onSubmit() async {
    log("button pressed");
    Get.focusScope?.unfocus();

    final password = passwordTEC.text.trim();
    final confirmPassword = confirmPasswordTEC.text.trim();

    if (!formKey.currentState!.validate()) return;
    formKey.currentState!.save();

    // raw number (without country code)
    final rawPhone = phoneNumber.value.trim();
// full number (with country code)
//     final fullPhone = "${countryCode.value}${rawPhone}".trim();
//     log("full phone: ${fullPhone}");

    validatePasswordField();
    validateConfirmPasswordField();

    if (rawPhone.isEmpty || rawPhone.length < 10) {
      phoneError.value = 'Please enter a valid phone number.';
    } else {
      phoneError.value = '';
    }

    if (passwordError.value != null ||
        confirmPasswordError.value != null ||
        phoneError.value.isNotEmpty) {
      log("Validation failed");
      return;
    }

    await createFcmToken();

    final response = await authRepository
        .registerApi(
      phone: rawPhone,
      countryCode: countryCode.value,
      password: password,
      referalCode: refCodeTEC.text,
      deviceId: token,
    )
        .showLoader();

    if (response.success == true) {
      await LocalStorageService.saveToken(response.data!.token!);
      LocalStorageService.savePhoneNum(rawPhone);
      LocalStorageService.saveCountryCode(countryCode.value);
      log("create account phone: ${LocalStorageService.savePhoneNum}");
      log("create account code: ${LocalStorageService.saveCountryCode}");

      OtpGetPage.toNamed(
        arguments: OtpScreenArgs(
          phoneNumber: rawPhone,
          countryCode: countryCode.value,
          otpFor: OtpFor.register,
          onSubmit: (response) => _handleVerifyOtpResponse(response as VerifyOtpResponseData?),
        ),
      );
    } else {
      log("Login failed");
      response.message?.showErrorToast();
    }
  }

  _handleVerifyOtpResponse(VerifyOtpResponseData? responseData) async {
    log("_handleVerifyOtpResponse" );
    if (responseData == null) {
      DioClient.errorMsgSomethingWrong.showErrorToast();
      return;
    }

    LocalStorageService.saveToken(responseData.token!);
    await LocalStorageService.saveUserData(responseData.user!.toJson());

    Get.back();
    TermsConditionGetPage.toNamed(
        arg: TermsConditionArgs(isButtonVisible: true));
  }


  void validatePasswordField() {
    final password = passwordTEC.text.trim();

    if (password.isEmpty) {
      passwordError.value = 'Password can\'t be empty';
    } else if (validator.passwordValidator.isNotValidPassword(password)) {
      passwordError.value = PasswordValidator.errorMessage;
    } else {
      passwordError.value = null;
    }

    // Optional: update confirm password if already filled
    if (confirmPasswordTEC.text.trim().isNotEmpty) {
      validateConfirmPasswordField();
    }

    _updateIsFormValid();
  }
  void validateConfirmPasswordField() {
    final password = passwordTEC.text.trim();
    final confirmPassword = confirmPasswordTEC.text.trim();

    if (confirmPassword.isEmpty) {
      confirmPasswordError.value = 'Confirm Password can\'t be empty';
    } else if (passwordError.value == null && confirmPassword != password) {
      confirmPasswordError.value = 'Password does not match.';
    } else {
      confirmPasswordError.value = null;
    }

    _updateIsFormValid();
  }


  Future<void> loginWithGoogle() async {
    final accessToken = await SocialLoginServices().onGoogleButtonClick();

    if (accessToken != null) {
      _googleLoginApi(accessToken: accessToken);
    }
  }

  loginWithApple() async {
    final idToken = await SocialLoginServices().onAppleButtonClick();

    if (idToken != null) {
      _appleLoginApi(idToken: idToken);
    }
  }

  _googleLoginApi({required String accessToken}) async {
    await createFcmToken();

    final response = await authRepository.googleLoginApi(
      accessToken: accessToken,
      fcmToken: token,
    );

     _handleResponse(response);
  }

  _appleLoginApi({required String idToken}) async {
    await createFcmToken();

    final response = await authRepository.appleLoginApi(
      idToken: idToken,
      fcmToken: token,
    );

    _handleResponse(response);
  }



  @override
  void onClose() {
    emailTEC.dispose();
    passwordTEC.dispose();
    confirmPasswordTEC.dispose();
    super.onClose();
  }
}
