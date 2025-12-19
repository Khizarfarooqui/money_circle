import 'dart:developer';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import '../../../common_imports.dart';
import '../../../models/response/getAllPlans/get_all_plans_data.dart';
import '../../../repositories/profile_repository.dart';
import '../../../repositories/subscription_repository.dart';
import '../../../repositories/get_all_plans_repository.dart';
import '../../../services/local_storage_service.dart';
import '../../../services/user_profile_service.dart';
import '../../dashboard/dashboard_screen.dart';

class SubscriptionPlanController extends GetxController {
  RxInt selectedIndex = (-1).obs;
  final _getAllPlansRepo = GetAllPlansRepository();
  final allPlansList = <PlanModel>[].obs;
  RxBool isLoading = true.obs;
  String? savedPlanTitle;
  String? savedPlanId;
  final _subscriptionRepo = SubscriptionRepository();
  final profileRepository = ProfileRepository();
  final _userProfileService = Get.find<UserProfileService>();

  @override
  void onReady() {
    super.onReady();
    getUserProfile();
  }

  @override
  void onInit() {
    super.onInit();
    loadLatestUserData();
    getAllPlans();
  }
  getUserProfile() async {
    final response = await _userProfileService.getUserProfile();
    if (response.success == true && response.data != null) {
      savedPlanTitle = response.data?.plan?.planTitle ?? "";
    }
  }
  // void updateSelectedIndex() {
  //   final currentType = savedPlanTitle;
  //
  //   final index =currentType == null || currentType.isEmpty ? allPlansList.indexWhere((plan) => plan.planTitle?.toLowerCase().contains("bronze") ?? false)
  //       : allPlansList.indexWhere((plan) => plan.planType == currentType);
  //   if (index != -1) {
  //     selectedIndex.value = index;
  //     log("Selected index updated to $index for plan type: $currentType");
  //   } else {
  //     log("Plan type not found in list: $currentType");
  //   }
  // }
  void updateSelectedIndex() {
    // Prefer planTitle if available, otherwise fallback to planType
    final currentPlanType = savedPlanTitle?.isNotEmpty == true
        ? savedPlanTitle
        : _userProfileService.userData.value?.planType ?? "";

    final index = allPlansList.indexWhere(
          (plan) => plan.planType?.toLowerCase() == currentPlanType?.toLowerCase(),
    );

    if (index != -1) {
      selectedIndex.value = index;
      log("✅ Selected index updated to $index for plan type: $currentPlanType");
    } else {
      log("⚠️ Plan type not found in list: $currentPlanType");
    }
  }


  void onPressButton({required bool isSelected}) async {
    try {
      final response = isSelected
          ? await _subscriptionRepo.cancelSubscriptionApi().showLoader()
          : await _subscriptionRepo.upgradeSubscriptionApi(planId: savedPlanId!).showLoader();

      if (response.success == true) {
        response.message.showSuccessToast();

        /// ✅ Fetch latest user profile from API
        final profileResponse = await _userProfileService.getUserProfile(showLoader: false);
        if (profileResponse.success == true && profileResponse.data != null) {
          final updatedPlanTitle = profileResponse.data?.plan?.planTitle ?? "";
          final updatedPlanId = profileResponse.data?.plan?.id ?? "";

          /// ✅ Save updated values to LocalStorage
          await LocalStorageService.saveSubscription(updatedPlanTitle);
          await LocalStorageService.saveSubscriptionId(updatedPlanId);

          /// ✅ Update controller state
          savedPlanTitle = updatedPlanTitle;
          savedPlanId = updatedPlanId;

          await getAllPlans();
          updateSelectedIndex();
        }

        Get.offAllNamed(DashboardScreen.name);
      } else {
        response.message.showErrorToast();
      }
    } catch (e) {
      e.toString().showErrorToast();
    }
  }


  // Future<void> getAllPlans() async {
  //   isLoading.value = true;
  //   final response = await _getAllPlansRepo.getAllPlans();
  //   if (response.success == true && response.data != null) {
  //     final plans = response.data!.plans ?? [];
  //     final index = plans.indexWhere(
  //           (plan) => plan.planTitle?.toLowerCase().trim() == savedPlanTitle?.toLowerCase().trim(),
  //     );
  //     if (index != -1) {
  //       selectedIndex.value = 0;
  //       final selectedPlan = plans.removeAt(index);
  //       plans.insert(0, selectedPlan);
  //     } else {
  //       selectedIndex.value = -1;
  //     }
  //     allPlansList.assignAll(plans);
  //   }
  //
  //   isLoading.value = false;
  // }
  Future<void> getAllPlans() async {
    isLoading.value = true;
    final response = await _getAllPlansRepo.getAllPlans();

    if (response.success == true && response.data != null) {
      final plans = response.data!.plans ?? [];

      // ✅ Handle Free Plan case (when planTitle is empty but planType is Free)
      String currentPlanTitle = savedPlanTitle ?? "";
      if ((currentPlanTitle == null || currentPlanTitle.isEmpty) &&
          _userProfileService.userData.value?.planType?.toLowerCase() == 'free') {
        currentPlanTitle = 'Bronze';
      }

      final index = plans.indexWhere(
            (plan) => plan.planTitle?.toLowerCase().trim() == currentPlanTitle.toLowerCase().trim(),
      );

      if (index != -1) {
        selectedIndex.value = 0;
        final selectedPlan = plans.removeAt(index);
        plans.insert(0, selectedPlan);
      } else {
        selectedIndex.value = -1;
      }

      allPlansList.assignAll(plans);
    }

    isLoading.value = false;
  }


  void loadLatestUserData() {
    savedPlanTitle = LocalStorageService.subscriptionType;
    log("plan title : $savedPlanTitle");
    savedPlanId = LocalStorageService.id;
    log("plan id : $savedPlanId");
  }

}
