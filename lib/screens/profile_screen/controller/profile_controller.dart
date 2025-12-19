import 'dart:developer';
import 'dart:io';
import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/services/user_profile_service.dart';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import '../../../services/local_storage_service.dart';

class ProfileController extends GetxController {
  final TextEditingController emailTEC = TextEditingController();
  final TextEditingController fullNameTEC = TextEditingController();
  final Rx<File?> selectedImage = Rx<File?>(null);
  String? savedPlanTitle;
  String? userNameTEC;
  String? imagePath;
  String? referalCode;
  final _userProfileService = Get.find<UserProfileService>();

  @override
  void onReady() {
    super.onReady();
    getUserProfile();
    loadSavedPlanTitle();
  }

  @override
  void onInit() {
    super.onInit();
    emailTEC.text = LocalStorageService.email;
    fullNameTEC.text = LocalStorageService.username;
    savedPlanTitle = LocalStorageService.subscriptionType;
    log(" proffile Plan Title: $savedPlanTitle");
    if (LocalStorageService.profilePicture.isNotEmpty) {
      selectedImage.value = File(LocalStorageService.profilePicture);
    }

    log("Picccc ${ selectedImage.value?.path}");
  }

  getUserProfile() async {
    final response = await _userProfileService.getUserProfile();
    if (response.success == true && response.data != null) {
      //save data in response
      emailTEC.text = response.data?.email ?? "";
      fullNameTEC.text = response.data?.fullName ?? "";
      savedPlanTitle = response.data?.plan?.planTitle ?? "";
      userNameTEC = response.data?.fullName ?? "";
      imagePath = response.data?.profilePic ?? "";
      referalCode = response.data?.referalCode ?? "";
    }
  }

  void loadSavedPlanTitle() {
    savedPlanTitle = LocalStorageService.subscriptionType;
    log("Saved Plan Title: $savedPlanTitle");
    update();
  }


}


