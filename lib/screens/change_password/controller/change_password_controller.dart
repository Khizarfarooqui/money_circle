import 'dart:developer';

import 'package:financial_familia/models/common_response.dart';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart' as phone_input;

import '../../../common_imports.dart';
import '../../../repositories/auth_repository.dart';
import '../../../repositories/profile_repository.dart';
import '../../../services/local_storage_service.dart';
import '../../../services/user_profile_service.dart';
import '../../../utils/enum/otp_for.dart';
import '../../enter_otp/enter_otp_screen.dart';
import '../../set_new_password/set_new_password_screen.dart';

class ChangePasswordController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final TextEditingController phoneNoTEC = TextEditingController();
  final TextEditingController countryCodeNum = TextEditingController();
  RxString countryCode = ''.obs;
  RxString countryIsoCode = ''.obs;
  final RxString phoneNumber = ''.obs;
  final RxString phoneError = ''.obs;
  final RxString completePhoneNumber = ''.obs;
  final authRepository = AuthRepository();
  final profileRepository = ProfileRepository();
  final _userProfileService = Get.find<UserProfileService>();

  // @override
  // void onReady() {
  //   super.onReady();
  //   getUserProfile();
  // }

  @override
  void onInit() {
    super.onInit();
    loadLatestUserData();
  }

  void onPressContinue() async{
    Get.focusScope?.unfocus();

    if (completePhoneNumber.value.trim().isEmpty) {
      phoneError.value = "Please enter phone number.";
      return;
    } else {
      phoneError.value = "";
    }
    final response = await authRepository
        .requestChangePasswordApi(
      phone: completePhoneNumber.value.trim(),
    )
        .showLoader();
    if (response.success == true) {
      response.message?.showSuccessToast();
      OtpGetPage.toNamed(
        arguments: OtpScreenArgs(
          phoneNumber: completePhoneNumber.value.trim(),
          otpFor: OtpFor.password,
          onSubmit: (response) => _handleVerifyOtpResponse(response as CommonResponse?), countryCode: '',
        ),
      );
    } else {
      response.message?.showErrorToast();
    }

  }

  void _handleVerifyOtpResponse(CommonResponse? responseData) async {
Get.toNamed(SetNewPasswordScreen.name);
    // SetNewPasswordScreenGetPage.toNamed(
    //     arg: SetNewPasswordArgs(isFromAuth: false));
  }
  // void loadLatestUserData() {
  //   countryCodeNum.text = LocalStorageService.countryCode;
  //   log("country code: ${LocalStorageService.countryCode}");
  //   countryCode.value = LocalStorageService.countryCode;
  //   phoneNoTEC.text = LocalStorageService.phoneNumber;
  //   log("phone Num: ${LocalStorageService.phoneNumber}");
  //   countryCode.value = PhoneNumber.getCountry(countryCode.value + phoneNumber.value).code;
  // }
  void loadLatestUserData() {
    // Assign and log country code
    countryCodeNum.text = LocalStorageService.countryCode;
    log("country code: ${LocalStorageService.countryCode}");

    // Set observable value
    // countryCode.value = LocalStorageService.countryCode;

    // Assign and log phone number
    phoneNoTEC.text = LocalStorageService.phoneNumber;
    log("phone Num: ${LocalStorageService.phoneNumber}");
    countryIsoCode.value = PhoneNumber.getCountry(LocalStorageService.countryCode + phoneNoTEC.text).code;


    // Update the observable with full phone number
    // completePhoneNumber.value = '${countryCode.value}${phoneNoTEC.text}';
    completePhoneNumber.value = LocalStorageService.phoneNumber;

    // Optional: parse country from phone number if needed
    // Uncomment if PhoneNumber.getCountry(...) logic is required
    // countryCode.value = PhoneNumber.getCountry(countryCode.value + phoneNoTEC.text).code;
  }
  // getUserProfile() async {
  //   final response = await profileRepository.getUserProfile();
  //   if (response.success == true && response.data != null) {
  //     final fullPhoneNumber = response.data?.phone ?? "";
  //
  //     if (fullPhoneNumber.isNotEmpty) {
  //       final parsed = await parsePhoneNumber(fullPhoneNumber);
  //
  //       countryCode.value = parsed["isoCode"] ?? "GB";
  //       phoneNumber.value = parsed["number"] ?? "";
  //       phoneNoTEC.text = parsed["number"] ?? "";
  //     }
  //
  //
  //     LocalStorageService.saveCountryCode(countryCode.value);
  //     LocalStorageService.savePhoneNum(phoneNumber.value);
  //   }
  // }
  Future<Map<String, String>> parsePhoneNumber(String fullPhoneNumber) async {
    try {
      if (fullPhoneNumber.isNotEmpty) {
        final parsedNumber = await phone_input.PhoneNumber
            .getRegionInfoFromPhoneNumber(fullPhoneNumber);

        return {
          "isoCode": parsedNumber.isoCode ?? "",
          "number": parsedNumber.parseNumber(),
        };
      }
    } catch (e) {
      print("Phone parsing error: $e");
    }

    return {
      "isoCode": "",
      "number": fullPhoneNumber,
    };
  }
  // void loadLatestUserData() {
  //   phoneNoTEC.text = LocalStorageService.phoneNumber;
  //   completePhoneNumber.value = '${LocalStorageService.countryCode}${LocalStorageService.phoneNumber}';
  // }
}

