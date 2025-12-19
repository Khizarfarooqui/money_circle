import 'dart:developer';

import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import '../../common_widgets/app_logo_widget.dart';
import '../../common_widgets/title_widget.dart';
import '../../services/local_storage_service.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/membership_category_card.dart';
import '../dashboard/dashboard_screen.dart';
import '../select_payment_method/select_payment_method_screen.dart';
import 'controller/choose_your_plan_controller.dart';

// Get Page
class ChooseYourPlanScreenGetPage extends GetPage {
  ChooseYourPlanScreenGetPage() : super(
    name: ChooseYourPlanScreen.name,
      page: () => ChooseYourPlanScreen(
        args: Get.arguments as ChooseYourPlanArgs,
      ),
    binding:
    BindingsBuilder(() => Get.lazyPut<ChooseYourPlanController>(
          () => ChooseYourPlanController(
        args: Get.arguments as ChooseYourPlanArgs,
      ),
    )),
  );
  static toNamed({required ChooseYourPlanArgs arg}) {
    Get.toNamed(ChooseYourPlanScreen.name, arguments: arg);
  }
}

// Argument
class ChooseYourPlanArgs {
  final String? currentPlanTitle;

  ChooseYourPlanArgs({
    this.currentPlanTitle,
  });
}

// Screen
class ChooseYourPlanScreen extends GetView<ChooseYourPlanController> {
  final ChooseYourPlanArgs args;

  static const String name = '/choose_your_plan';
  const ChooseYourPlanScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: false,
      showAppBar: false,
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                30.verticalSpace,
                const AppLogoWidget(),
                24.verticalSpace,
                const TitleWidget(
                  text: "Choose your plan",
                ),
                30.verticalSpace,
                Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (controller.allPlansList.isEmpty) {
                    return const Center(child: Text('No plans available.'));
                  }
                  return Column(
                    children: List.generate(controller.allPlansList.length, (index) {
                      final plan = controller.allPlansList[index];
                      return MembershipCategoryCard(
                        title: plan.planTitle ?? '',
                        features: plan.description ?? [],
                        price: plan.price?.toString() ?? '0',
                        isSelected: controller.selectedIndex.value == index,
                        onTap: () async {
                          controller.selectedIndex.value = index;
                          final selectedPlanId = plan.id;
                          if (selectedPlanId == null || selectedPlanId.isEmpty) {
                            'Plan ID is missing'.showErrorToast();
                            return;
                          }
                          final planTitle = plan.planTitle?.toString() ?? '';
                          await LocalStorageService.saveSubscription(planTitle);
                          final planId = plan.id?.toString() ?? '';
                          await LocalStorageService.saveSubscriptionId(planId);
                          log("planTitle card timee ${planTitle}");
                          log("planId card timee ${planId}");
                          if (index == 0) {
                            Get.offAllNamed(DashboardScreen.name);
                          } else {
                            SelectPaymentMethodScreenGetPage.toNamed(
                              arg: SelectPaymentMethodArgs(selectedPlanId: selectedPlanId, selectedPlanPrice: plan.price?.toString() ?? "0"),
                            );
                          }
                        },
                        onButtonTap: () {
                        },

                      );
                    }),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
