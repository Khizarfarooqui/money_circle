import 'dart:developer';

import 'package:financial_familia/screens/profile_screen/controller/profile_controller.dart';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

import '../../../common_imports.dart';
import '../../../models/request/login_request.dart';
import '../../../models/response/authResponse/auth_response.dart';
import '../../../network/dio_client.dart';
import '../../../repositories/auth_repository.dart';
import '../../../services/local_storage_service.dart';
import '../../../theme/scaffold_color.dart';
import '../../../utils/enum/login_error_states.dart';
import '../../../utils/validators/email_password_validator.dart';
import '../../dashboard/dashboard_screen.dart';
import '../../profile_customisation/controller/profile_customisation_controller.dart';
import '../../setup_account/setup_account_screen.dart';
import '../login_screen.dart';

class LoginController extends GetxController{
  final LoginArgs args;

  LoginController({required this.args});
  final rememberMe = false.obs;
  final formKey = GlobalKey<FormState>();
  final TextEditingController passwordTEC = TextEditingController();
  final TextEditingController phoneNoTEC = TextEditingController();
  RxString phoneError = ''.obs;
  RxString emailError = ''.obs;
  final isFormValid = false.obs;
  String? _fcmToken;
  final _validator = EmailPasswordValidator();
  final _authRepo = AuthRepository();
  final loginErrorStates = Rxn<LoginErrorStates>();
  final obsecurePassword = true.obs;
  final passwordError = Rxn<String>();
  RxString countryCode = ''.obs;
  final RxString phoneNumber = ''.obs;


  @override
  void onClose() {
    phoneNoTEC.clear();
    passwordTEC.clear();
    super.onClose();
  }

  @override
  void onInit() {
    phoneNoTEC.addListener(validateForm);
    passwordTEC.addListener(validateForm);

    super.onInit();
  }

  validateForm() {
    isFormValid.value =  isPasswordValid;
    final phone = phoneNumber.value.trim();
    if (phone.isEmpty || phone.length < 10) {
      // phoneError.value = 'Please enter a valid phone number.';
    } else {
      phoneError.value = '';
    }
  }

  bool get isPasswordValid => passwordTEC.text.trim().isNotEmpty;



  Future<void> createFcmToken() async {
    try {
      final token = await FirebaseMessaging.instance.getToken();
      if (token != null && token.isNotEmpty) {
        _fcmToken = token;
        debugPrint("FCM Token generated: $_fcmToken");
      } else {
        debugPrint("FCM Token is null or empty");
      }
    } catch (e) {
      debugPrint("Error fetching FCM token: $e");
    }
  }


  Future<void> loginWithPhonePassword() async {
    Get.focusScope?.unfocus();
    final isValid = formKey.currentState?.validate() ?? false;
    final phone = phoneNumber.value.trim();
    final code = countryCode.value.trim();

    if (phone.isEmpty || phone.length < 6) {
      phoneError.value = 'Please enter a valid phone number.';
    } else {
      phoneError.value = '';
    }

    if (!isValid || phoneError.value.isNotEmpty) {
      log("Validation failed");
      return;
    }

    try {
      await createFcmToken();
      log("Final FCM token before login: $_fcmToken");

      final response = await _authRepo.loginApi(
        request: LoginRequest(
          phone: phone,
          countryCode: code.isNotEmpty ? code : "GB",
          password: passwordTEC.text.trim(),
          fcmToken: _fcmToken,
        ),
      ).showLoader();

      TextInput.finishAutofillContext();

      if (response.success == true && response.data?.token != null) {
        // ✅ Save login details
        await LocalStorageService.saveToken(response.data!.token!);
        await LocalStorageService.saveUsername(response.data!.fullName ?? "");
        await LocalStorageService.saveEmail(response.data!.email ?? "");
        await LocalStorageService.savePhoneNum(response.data!.phone ?? "");
        await LocalStorageService.saveCountryCode(response.data!.countryCode ?? code);
        await LocalStorageService.saveProfileBgColor(response.data!.profileBackgroundColor ?? "");

        log("log in phone Num: ${response.data!.phone}");
        log("log in country code: ${response.data!.countryCode}");

        LocalStorageService.saveSubscription(response.data?.plan?.planTitle ?? '');
        LocalStorageService.saveSubscriptionId(response.data?.plan?.id?.toString() ?? '');

        if ((response.data?.profilePic ?? "").isNotEmpty) {
          await LocalStorageService.saveProfilePic(response.data!.profilePic!);
        }

        if (rememberMe.value) {
          await LocalStorageService.setRememberMe(true);
          await LocalStorageService.savePhoneNum(phone);
          await LocalStorageService.saveCountryCode(code);
          await LocalStorageService.savePassword(passwordTEC.text.trim());
        } else {
          await LocalStorageService.clearSavedCredentials();
        }

        // ✅ Save complete user JSON
        await LocalStorageService.saveUserData(response.data!.toJson());

        // ✅ Reinitialize Dio with the new token
        Get.find<DioClient>().initialize();

        // ✅ Apply color theme if available
        final vColor = response.data?.profileBackgroundColor;
        if (vColor != null && vColor.isNotEmpty) {
          final colorTheme = Get.find<ColorTheme>();
          try {
            if (vColor.startsWith('#')) {
              final hexColor = vColor.substring(1);
              final colorValue = int.parse(hexColor, radix: 16);
              final color = hexColor.length == 6
                  ? Color(0xFF000000 + colorValue)
                  : Color(colorValue);
              colorTheme.setColor(color);
              log("Applied background color on login: $vColor");
            }
          } catch (e) {
            log('Error applying saved background color: $e');
          }
        }

        // ✅ Navigate based on setup
        final isProfileSetup = response.data?.isProfileSetup == true;
        if (!isProfileSetup) {
          Get.offAllNamed(SetupAccountScreen.name);
        } else {
          Get.offAllNamed(DashboardScreen.name);
        }

        response.message.showSuccessToast();
      } else {
        _handleErrResponse(response);
      }
    } catch (e) {
      e.toString().showErrorToast();
    }
  }




  validatePasswords() {
    final password = passwordTEC.text.trim();

    if (password.isEmpty) {
      passwordError.value = 'Password can\'t be empty';
    }else {
      passwordError.value = null;
    }
  }
  void _handleErrResponse(AuthResponse response) {
    log("AuthResponse: ${response.toJson()}");

    final errorMessage = response.message?.toLowerCase() ?? '';

    if (errorMessage.contains('user not found')) {
      phoneError.value = "This phone number isn’t registered, create account.";
      return;
    }

    if (response.success == "false") {
      if (response.errorReason == LoginErrorStates.invalidCredentials.name) {
        passwordError.value = 'Incorrect phone number or password.';
      } else {
        response.message?.showErrorToast();
      }
    } else {
      response.message?.showErrorToast();
    }
  }



 }