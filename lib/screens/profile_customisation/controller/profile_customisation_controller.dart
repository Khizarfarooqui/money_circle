import 'dart:developer';

import 'package:financial_familia/theme/app_colors.dart';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';

import '../../../common_imports.dart';
import '../../../repositories/profile_repository.dart';
import '../../../services/local_storage_service.dart';
import '../../../services/user_profile_service.dart';
import '../../../theme/scaffold_color.dart';
import '../../dashboard/dashboard_screen.dart';

class ProfileCustomisationController extends GetxController {
  final selectedIndex = 0.obs;
  String? savedPlanTitle;
  final isButtonEnabled = false.obs;
  final profileRepository = ProfileRepository();
  final _userProfileService = Get.find<UserProfileService>();
  final selectedColorHex = ''.obs;

  final colorTheme = Get.find<ColorTheme>();

  final List<Color> colors = [
    Colors.white,
    AppColors.lightGreenColor100,
    AppColors.darkSurfaceBlue,
    AppColors.lightYellowColor,
    AppColors.lightPinkColor,
    AppColors.greyColor500,
    AppColors.softPurpleColor,
    AppColors.softBlueColor,
  ];
  @override
  void onInit() {
    super.onInit();
    loadLatestUserData();
  }

  @override
  void onReady() {
    super.onReady();
    getUserProfile();
  }


  void selectColor(int index) {
    selectedIndex.value = index;

    final color = colors[index];
    selectedColorHex.value =
    '#${color.value.toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';
  }
  Future<void> loadSavedBackgroundColor() async {
    final savedColorHex = LocalStorageService.backgroundColor;

    if (savedColorHex.isNotEmpty) {
      selectedColorHex.value = savedColorHex;

      final index = colors.indexWhere((color) =>
      '#${color.value.toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}' == savedColorHex);

      if (index != -1) {
        selectedIndex.value = index;
        colorTheme.setColor(colors[index]); // Apply globally
      }
    }
  }

  Future<void> getUserProfile() async {
    final response = await _userProfileService.getUserProfile();
    if (response.success == true && response.data != null) {
      savedPlanTitle = response.data?.plan?.planTitle ?? "";

      final bgColor = response.data?.profileBackgroundColor;
      if (bgColor != null && bgColor.isNotEmpty) {
        selectedColorHex.value = bgColor;

        final index = colors.indexWhere((color) =>
        '#${color.value.toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}' == bgColor);
        if (index != -1) {
          selectedIndex.value = index;
          colorTheme.setColor(colors[index]);
        }
      }
    }
  }

  //
  // void loadLatestUserData() {
  //   savedPlanTitle = LocalStorageService.subscriptionType;
  //   isButtonEnabled.value = savedPlanTitle == "Gold";
  //
  //   final savedColorHex = LocalStorageService.backgroundColor;
  //   if (savedColorHex.isNotEmpty) {
  //     selectedColorHex.value = savedColorHex;
  //
  //     final index = colors.indexWhere((color) =>
  //     '#${color.value.toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}' == savedColorHex);
  //
  //     if (index != -1) {
  //       selectedIndex.value = index;
  //       colorTheme.setColor(colors[index]);
  //     }
  //   }
  // }

  void loadLatestUserData() {
    savedPlanTitle = LocalStorageService.subscriptionType;
    isButtonEnabled.value = savedPlanTitle == "Gold";
    log("profile plan title : $savedPlanTitle");
  }

  void onPressButton() async {
    log("pressed");
    final Color selectedColor = colors[selectedIndex.value];
    final String selectedColorHexValue =
        '#${selectedColor.value.toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';

    final response = await profileRepository
        .profileCustomisationApi(color: selectedColorHexValue)
        .showLoader();

    if (response.success == true) {
      // Save to LocalStorageService
      await LocalStorageService.saveProfileBgColor(selectedColorHexValue);
      // Update the reactive variable
      selectedColorHex.value = selectedColorHexValue;
      // Apply the color to the global theme
      colorTheme.setColor(selectedColor);
      // Update UserProfileService
      await _userProfileService.updateUserData(profileBackgroundColor: selectedColorHexValue);
      
      log("Background color saved: $selectedColorHexValue");
      Get.offAllNamed(DashboardScreen.name);
      response.message.showSuccessToast();
    } else {
      response.message.showErrorToast();
    }
  }
  // void onPressButton() async {
  //   if (!isButtonEnabled.value) {
  //     Get.snackbar(
  //       "Upgrade Required",
  //       "Only Gold users can customize profile background.",
  //       snackPosition: SnackPosition.BOTTOM,
  //       backgroundColor: Colors.orange,
  //       colorText: Colors.white,
  //     );
  //     return;
  //   }
  //
  //   log("pressed");
  //   final Color selectedColor = colors[selectedIndex.value];
  //   final String selectedColorHexValue =
  //       '#${selectedColor.value.toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';
  //
  //   final response = await profileRepository
  //       .profileCustomisationApi(color: selectedColorHexValue)
  //       .showLoader();
  //
  //   if (response.success == true) {
  //     await LocalStorageService.saveProfileBgColor(selectedColorHexValue);
  //     selectedColorHex.value = selectedColorHexValue;
  //     colorTheme.setColor(selectedColor);
  //
  //     Get.offAllNamed(DashboardScreen.name);
  //     response.message.showSuccessToast();
  //   } else {
  //     response.message.showErrorToast();
  //   }
  // }

}
