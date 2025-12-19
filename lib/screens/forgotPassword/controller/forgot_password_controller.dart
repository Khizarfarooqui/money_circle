import 'dart:developer';

import 'package:financial_familia/screens/new_password/new_password_screen.dart';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../models/response/forgotPasswordOtpResponse/verify_otp_response.dart';
import '../../../repositories/auth_repository.dart';
import '../../../utils/enum/otp_for.dart';
import '../../../utils/validators/email_password_validator.dart';
import '../../enter_otp/enter_otp_screen.dart';

class ForgotPasswordController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final TextEditingController passwordTEC = TextEditingController();
  final TextEditingController phoneNoTEC = TextEditingController();
  RxString phoneError = ''.obs;
  final RxString completePhoneNumber = ''.obs;
  RxString emailError = ''.obs;
  RxString passwordError = ''.obs;
  final isFormValid = false.obs;
  final RxString countryCode = ''.obs;
  final RxString phoneNumber = ''.obs;

  final errorMessage = Rxn<String>();

  final validator = EmailPasswordValidator();


  onSubmit() async {
    Get.focusScope?.unfocus();

    final phone = phoneNumber.value.trim();

    if (phone.isEmpty || phone.length < 10) {
      phoneError.value = "Please enter a valid phone number.";
      return;
    } else {
      phoneError.value = "";
    }

    final response = await AuthRepository().forgotPasswordApi(
      phone: phone,
      countryCode: countryCode.value,
    ).showLoader();

    if (response.success == true) {
      OtpGetPage.toNamed(
        arguments: OtpScreenArgs(
          phoneNumber: phone,
          countryCode: countryCode.value,
          otpFor: OtpFor.forgotPassword,
          onSubmit: (response) =>
              _handleVerifyOtpResponse(response as VerifyOtpResponseData?),
        ),
      );
      response.message.showSuccessToast();
    } else {
      response.message.showErrorToast();
    }
  }

  _handleVerifyOtpResponse(VerifyOtpResponseData? responseData) async {
    log("_handleVerifyOtpResponse");

    // final completePhone = "${countryCode.value}${phoneNumber.value}";

    NewPasswordScreenGetPage.toNamed(
      arg: NewPasswordArgs(
        phoneNumber: phoneNumber.value, countryCode: countryCode.value,
      ),
    );
  }



}
