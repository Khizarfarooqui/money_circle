import 'dart:async';
import 'dart:developer';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../repositories/auth_repository.dart';
import '../../../utils/enum/otp_for.dart';
import '../enter_otp_screen.dart';

class OtpController extends GetxController {
  static const otpResendDuration = 60;
  static const otpLength = 4;

  final authRepository = AuthRepository();
  final otpFieldEditingController = TextEditingController();

  final isButtonEnabled = false.obs;
  final errorMessage = "".obs;

  final timer = otpResendDuration.obs;
  final showResend = true.obs;
  final isOtpIncorrect = false.obs;

  Timer? _countdownTimer;

  final OtpScreenArgs args;

  OtpController(this.args);

  @override
  void onInit() {
    // startTimer();
    super.onInit();
  }

  // void startTimer() {
  //   timer.value = otpResendDuration;
  //   showResend.value = false;
  //   _countdownTimer?.cancel();
  //   _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
  //     if (this.timer.value > 0) {
  //       this.timer.value--;
  //     } else {
  //       showResend.value = true;
  //       timer.cancel();
  //     }
  //   });
  // }

  onOtpTextChange(String enteredOtp) {
    isButtonEnabled.value = (enteredOtp.length == otpLength);
    errorMessage.value = '';
  }

  resendOTP() async {
    final response = await authRepository
        .resendOtpApi(phone: args.phoneNumber)
        .showLoader();

    if (response.success == true) {
      errorMessage.value = "";
      response.message.showSuccessToast();
    } else {
      response.message.showErrorToast();
    }
  }

  // verifyForgotPassOTP() async {
  //   log("OTPPPP");
  //   final response = await authRepository
  //       .verifyForgotPasswordOtpApi(phone: args.phoneNumber, otpFor: args.otpFor).showLoader();
  //   if (response.success == true) {
  //     startTimer();
  //     errorMessage.value = "";
  //     response.message.showSuccessToast();
  //   } else {
  //     response.message.showErrorToast();
  //   }
  // }

  void onPressContinue() {
    final otp = otpFieldEditingController.text.trim();
    log("Continue button pressed");

    if (otp.isEmpty) {
      errorMessage.value = 'Please enter the OTP';
      isOtpIncorrect.value = false;
      return;
    }

    if (otp.length != OtpController.otpLength) {
      errorMessage.value = 'OTP must be ${OtpController.otpLength} digits';
      isOtpIncorrect.value = false;
      return;
    }

    errorMessage.value = '';
    isOtpIncorrect.value = false;

    if (isButtonEnabled()) {
      log("Button is enabled, calling _verifyOtp");
      _verifyOtp(otp);
    } else {
      log("Button not enabled");
    }
  }


  // _verifyChangePasswordOtp(String otp) async {
  //   final response = await authRepository
  //       .verifyChangePasswordOtpApi(phone: args.phoneNumber, otp: otp)
  //       .showLoader();
  //
  //   if (response.success == true) {
  //     isButtonEnabled.value = true;
  //     errorMessage.value = '';
  //     log("OTP verified. Calling onSubmit...");
  //     args.onSubmit(response.data);
  //   } else {
  //     isButtonEnabled.value = false;
  //     errorMessage.value = 'Incorrect OTP, please try again.';
  //   }
  // }

  _verifyOtp(String otp) async {
    final response = await switch (args.otpFor) {
      OtpFor.register => authRepository
          .verifyRegistrationOtpApi(phone: args.phoneNumber, otp: otp, countryCode: args.countryCode)
          .showLoader(),
      OtpFor.forgotPassword => authRepository
          .verifyForgotPasswordOtpApi(phone: args.phoneNumber, otp: otp,countryCode: args.countryCode)
          .showLoader(),
      OtpFor.password => authRepository
          .verifyChangePasswordOtpApi(phone: args.phoneNumber, otp: otp)
          .showLoader(),
    };

    if (response.success == true) {
      isButtonEnabled.value = true;
      errorMessage.value = '';
      log("OTP verified. Calling onSubmit...");
      args.onSubmit(response.data);
    } else {
      isButtonEnabled.value = false;
      errorMessage.value = 'Incorrect OTP, please try again.';
    }
  }
}
