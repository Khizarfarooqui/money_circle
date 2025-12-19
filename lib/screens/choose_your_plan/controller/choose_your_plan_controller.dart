import 'package:get/get.dart';

import '../../../models/response/getAllPlans/get_all_plans_data.dart';
import '../../../repositories/get_all_plans_repository.dart';
import '../choose_your_plan_screen.dart';

class ChooseYourPlanController extends GetxController {
  final ChooseYourPlanArgs? args;
  ChooseYourPlanController({ this.args});
  RxInt selectedIndex = (-1).obs;
  final _getAllPlansRepo = GetAllPlansRepository();
  final allPlansList = <PlanModel>[].obs;
  RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    getAllPlans();
  }

  // Future<void> getAllPlans() async {
  //   isLoading.value = true;
  //   final response = await _getAllPlansRepo.getAllPlans();
  //   if (response.success == true && response.data != null) {
  //     allPlansList.assignAll(response.data!.plans ?? []);
  //new code
  //     if (args?.currentPlanTitle != null && args.currentPlanTitle!.isNotEmpty) {
  //       final index = allPlansList.indexWhere((plan) =>
  //       plan.planTitle?.toLowerCase().trim() ==
  //           currentPlanTitle!.toLowerCase().trim());
  //       if (index != -1) {
  //         selectedIndex.value = index;
  //       }
  //     }
  //   }
  //till here
  //   isLoading.value = false;
  // }

  Future<void> getAllPlans() async {
    isLoading.value = true;
    final response = await _getAllPlansRepo.getAllPlans();

    if (response.success == true && response.data != null) {
      allPlansList.assignAll(response.data!.plans ?? []);

      // ✅ Automatically select the plan that matches the user's current plan
      final currentPlanTitle = args?.currentPlanTitle;
      if (currentPlanTitle != null && currentPlanTitle.isNotEmpty) {
        final index = allPlansList.indexWhere((plan) =>
        plan.planTitle?.toLowerCase().trim() ==
            currentPlanTitle.toLowerCase().trim());
        if (index != -1) {
          selectedIndex.value = index;
        }
      }
    }

    isLoading.value = false;
  }
}
