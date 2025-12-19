import 'dart:developer';

import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/theme/app_colors.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/custom_text_widget.dart';
import '../../widgets/membership_category_card.dart';
import 'controller/subscription_plan_controller.dart';


// Get Page
class SubscriptionPlanScreenGetPage extends GetPage {
  SubscriptionPlanScreenGetPage() : super(
      name: SubscriptionPlanScreen.name,
      page: () => const SubscriptionPlanScreen(),
      binding: BindingsBuilder(() => Get.put<SubscriptionPlanController>(SubscriptionPlanController()),
      ));
}

// Screen
class SubscriptionPlanScreen extends GetView<SubscriptionPlanController> {

  static const String name = '/subscription_plan_screen';
  const SubscriptionPlanScreen({super.key,});


  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      showShadow: true,
      titleText: "Subscription plan",
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 16.0,vertical: 24.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextWidget(
                  text: "Your current plan",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  fontColor: AppColors.lightBlack,
                ),
                16.verticalSpace,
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
                      final isSelected = controller.selectedIndex.value == index;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MembershipCategoryCard(
                            title: plan.planTitle ?? '',
                            features: plan.description ?? [],
                            price: plan.price?.toString() ?? '0',
                            isSelected: isSelected,
                            showActionButton: true,
                            onTap: () {},
                            onButtonTap: () {
                              log("===> onButtonTap triggered");
                              controller.savedPlanId = plan.id;
                              log("Tapped plan ID: ${plan.id}");
                              controller.onPressButton(isSelected: isSelected);
                            },
                          ),
                          if (isSelected) ...[
                            12.verticalSpace,
                            const Divider(),
                            8.verticalSpace,
                            CustomTextWidget(
                              text: "Available plans",
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                              fontColor: AppColors.lightBlack,
                            ),
                            12.verticalSpace,
                          ]
                        ],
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
