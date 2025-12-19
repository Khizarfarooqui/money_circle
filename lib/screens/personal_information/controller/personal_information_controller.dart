import 'dart:developer';
import 'dart:io';
import 'package:financial_familia/screens/dashboard/dashboard_screen.dart';
import 'package:financial_familia/services/local_storage_service.dart';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart' as phone_input;
import '../../../common_imports.dart';
import '../../../repositories/profile_repository.dart';
import '../../../services/user_profile_service.dart';

class PersonalInformationController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final Rx<File?> selectedImage = Rx<File?>(null);
  RxString previousImage = LocalStorageService.profilePicture.obs;
  final TextEditingController fullNameTEC = TextEditingController();
  final TextEditingController phoneNoTEC = TextEditingController();
  final TextEditingController countryCodeNum = TextEditingController();
  RxString fullNameError = ''.obs;
  RxString phoneError = ''.obs;
  final RxString completePhoneNumber = ''.obs;
  RxBool isEditable = false.obs;
  final RxString imageError = ''.obs;
  final profileRepository = ProfileRepository();
  final userProfileService = Get.find<UserProfileService>();

   RxString countryIsoCode = ''.obs;
   RxString countryCode = ''.obs;
  final RxString phoneNumber = ''.obs;

  // PhoneNumber number = PhoneNumber(countryISOCode: 'pk', countryCode: '+92', number: '',);

  @override
  void onReady() {
    super.onReady();
    getUserProfile();
    loadLatestUserData();
  }

  Future<void> pickImageFromGallery() async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery, imageQuality: 75);

    if (image != null) {
      selectedImage.value = File(image.path);
      imageError.value = '';
    }
  }

  void setCountryByPhone(String phone) {
    if (phone.startsWith("+44")) {
      countryIsoCode.value = "GB";
      countryCode.value = "+44";
    }
  }


  void onPressEditProfile() async {
    final isFormValid = formKey.currentState?.validate() ?? false;
    if (!isFormValid) return;

    try {
      String? phone;
      if (countryCode.value.isNotEmpty && phoneNumber.value.isNotEmpty) {
        phone = phoneNumber.value;
      }

      final response = await profileRepository.profileUpdateApi(
        fullName: fullNameTEC.text.trim().isNotEmpty ? fullNameTEC.text.trim() : null,
        phone: phoneNumber.value,
        countryCode: countryCode.value,
        profilePic: selectedImage.value != null ? File(selectedImage.value!.path) : null,
      ).showLoader();
      
      if (response.success == true) {
        if (phone != null) {
          await LocalStorageService.savePhoneNum(phoneNumber.value);
          await LocalStorageService.saveCountryCode(countryCode.value);
        }
        
        userProfileService.updateUserData(
          fullName: fullNameTEC.text.trim().isNotEmpty
              ? fullNameTEC.text.trim()
              : userProfileService.fullName.value,
          phone: phone ?? userProfileService.phone.value,
          countryCode: countryCode.value.isNotEmpty
              ? countryCode.value
              : userProfileService.countryCode.value,
          profilePic: response.data?.profilePic ?? userProfileService.profilePic.value,
        );

        response.message.showSuccessToast();
        isEditable.value = false;
        Get.offAllNamed(DashboardScreen.name);
      } else {
        response.message.showErrorToast();
      }
    } catch (e) {
      e.toString().showErrorToast();
    }
  }
  //     if (response.success == true) {
  //         await LocalStorageService.saveProfilePic(response.data?.profilePic ?? '');
  //         log("response profile pic : ${response.data?.profilePic}");
  //       if (fullNameTEC.text.trim().isNotEmpty) {
  //         await LocalStorageService.saveUsername(fullNameTEC.text.trim());
  //       }
  //
  //       if (phone != null) {
  //         await LocalStorageService.savePhoneNum(phoneNumber.value);
  //         await LocalStorageService.saveCountryCode(countryCode.value);
  //       }
  //
  //       response.message.showSuccessToast();
  //       isEditable.value = false;
  //       Get.offAllNamed(DashboardScreen.name);
  //     } else {
  //       response.message.showErrorToast();
  //     }
  //   } catch (e) {
  //     e.toString().showErrorToast();
  //   }
  // }

  void loadLatestUserData() {
    // countryCodeNum.text = LocalStorageService.countryCode;
    // countryCode.value = LocalStorageService.countryCode;
    phoneNoTEC.text = LocalStorageService.phoneNumber;
    log("phone Num info: ${LocalStorageService.phoneNumber}");
    countryIsoCode.value = PhoneNumber.getCountry(LocalStorageService.countryCode).code;
    log("country code info: ${countryIsoCode.value}");
    fullNameTEC.text = LocalStorageService.username;
    if (LocalStorageService.profilePicture.isNotEmpty) {
      previousImage.value = LocalStorageService.profilePicture;
    } else {
      selectedImage.value = null;
    }
  }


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
  Future<void> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: source,
      imageQuality: 75,
    );

    if (image != null) {
      selectedImage.value = File(image.path);
      imageError.value = '';
    }
  }
  // getUserProfile() async {
  //   final response = await profileRepository.getUserProfile();
  //   if (response.success == true && response.data != null) {
  //     fullNameTEC.text = response.data?.fullName ?? "";
  //     final fullPhoneNumber = response.data?.phone ?? "";
  //
  //     if (fullPhoneNumber.isNotEmpty) {
  //       // Agar number hamesha format me ho: +44XXXXXXXX
  //       final hasPlus = fullPhoneNumber.startsWith("+");
  //       final digitsOnly = fullPhoneNumber.replaceAll(RegExp(r'[^0-9]'), "");
  //
  //       // Yahan apni requirement ke hisaab se country code ka length decide karo
  //       // Misaal ke taur pe: UK ka 44, PK ka 92 etc.
  //       // For now 2–3 digit code assume kar rahe hain:
  //       final ccLength = (digitsOnly.length > 10) ? digitsOnly.length - 10 : 2;
  //
  //       final code = digitsOnly.substring(0, ccLength);
  //       final number = digitsOnly.substring(ccLength);
  //
  //       countryCode.value = code; // ex: 44
  //       phoneNumber.value = number; // ex: 7123456789
  //       phoneNoTEC.text = number;
  //     }
  //
  //     previousImage.value = response.data?.profilePic ?? "";
  //
  //     LocalStorageService.saveCountryCode(countryCode.value);
  //     LocalStorageService.savePhoneNum(phoneNumber.value);
  //   }
  // }






getUserProfile() async {
    final response = await profileRepository.getUserProfile();
    if (response.success == true && response.data != null) {
      fullNameTEC.text = response.data?.fullName ?? "";
      final fullPhoneNumber = response.data?.phone ?? "";
      // if (fullPhoneNumber.isNotEmpty) {
      //   try {
      //     final parsedNumber = await intl_phone_number_input.PhoneNumber.getRegionInfoFromPhoneNumber(fullPhoneNumber);
      //     countryCode.value = parsedNumber.dialCode ?? '';
      //     phoneNumber.value = parsedNumber.parseNumber();
      //     phoneNoTEC.text = parsedNumber.parseNumber();
      //   } catch (e) {
      //     // Handle parsing error, e.g., log it or set default values
      //     print("Error parsing phone number: $e");
      //     phoneNoTEC.text = fullPhoneNumber;
      //     countryCode.value = ''; // Clear country code if parsing fails
      //     phoneNumber.value = fullPhoneNumber; // Keep full number if parsing fails
      //   }
      // }
      // else {
      //   phoneNoTEC.text = "";
      //   countryCode.value = "";
      //   phoneNumber.value = "";
      // }
      previousImage.value = response.data?.profilePic ?? "";
    }
  }

}
