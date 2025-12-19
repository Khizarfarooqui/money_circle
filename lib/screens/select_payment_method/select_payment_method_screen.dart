import '../../common_imports.dart';
import '../../common_widgets/app_logo_widget.dart';
import '../../common_widgets/custom_outlined_button.dart';
import '../../common_widgets/title_widget.dart';
import '../../dialogs/app_dialogs.dart';
import '../../generated/assets.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/card_form_widget.dart';
import '../../widgets/custom_text_widget.dart';
import '../../widgets/saved_card_widget.dart';
import 'controller/select_payment_method_controller.dart';

class SelectPaymentMethodScreenGetPage extends GetPage {
  SelectPaymentMethodScreenGetPage()
      : super(
    name: SelectPaymentMethodScreen.name,
    page: () => SelectPaymentMethodScreen(
      args: Get.arguments as SelectPaymentMethodArgs,
    ),
    binding: BindingsBuilder(
          () => Get.lazyPut<SelectPaymentMethodController>(
            () => SelectPaymentMethodController(
          args: Get.arguments as SelectPaymentMethodArgs,
        ),
      ),
    ),
  );

  static toNamed({required SelectPaymentMethodArgs arg}) {
    Get.toNamed(SelectPaymentMethodScreen.name, arguments: arg);
  }
}

// Argument
class SelectPaymentMethodArgs {
  final String selectedPlanId;
  final String selectedPlanPrice;

  SelectPaymentMethodArgs({
    required this.selectedPlanId,
    required this.selectedPlanPrice,
  });
}

// Screen
class SelectPaymentMethodScreen extends GetView<SelectPaymentMethodController> {
  final SelectPaymentMethodArgs args;


  static const String name = '/select_payment_method';
  const SelectPaymentMethodScreen({super.key, required this.args});


  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showAppBar: false,
      body:  Padding(
        padding: REdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Form(
          key: controller.formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                30.verticalSpace,
                const AppLogoWidget(),
                24.verticalSpace,
                const TitleWidget(
                  text: "Select payment method",
                ),
                30.verticalSpace,
                Obx(() {
                  if (controller.linkedPaymentMethods.isNotEmpty) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextWidget(
                          text: "Saved Cards",
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                          fontColor: AppColors.lightBlack,
                          fontFamily: fontFamily,
                        ),
                        16.verticalSpace,
                        ...controller.linkedPaymentMethods.map((card) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: GestureDetector(
                              onTap: () => controller.selectedCardId.value = card.id,
                              child: Container(
                                padding: REdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: AppColors.appbarBackgroundColor,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: controller.selectedCardId.value == card.id
                                        ? AppColors.primaryLight
                                        : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(Icons.credit_card,
                                            color: Color(0xFF1F3260)),
                                        12.horizontalSpace,
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            CustomTextWidget(
                                              text: '**** **** **** ${card.last4 ?? '----'}',
                                              fontColor: AppColors.greyColor200,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 14.sp,
                                            ),
                                            4.verticalSpace,
                                            CustomTextWidget(
                                              text:
                                              'Exp ${card.expMonth?.toString().padLeft(2, '0') ?? '--'}/${card.expYear ?? '----'}',
                                              fontColor: AppColors.greyColor200,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 10.sp,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    IconButton(
                                      onPressed: () {
                                        AppDialog.customDeleteAlertDialog(
                                          onYesTap: () async {
                                            // await controller.deletePaymentMethod(card.id ?? '');
                                            Get.back();
                                          },
                                        );
                                      },
                                      icon: SvgPicture.asset(Assets.svgTrash),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      16.verticalSpace,
                      ],
                    );
                  } else {
                    return const SizedBox.shrink();
                  }
                }),
                Obx(() {
                  final hasCard = controller.linkedPaymentMethods.isNotEmpty;
                  if (!hasCard) return const SizedBox.shrink();
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      12.verticalSpace,
                      const Divider(),
                      CustomTextWidget(
                        text: "Select other payment method",
                        fontColor: AppColors.lightBlack,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                      ),
                    ],
                  );
                }),
                30.verticalSpace,
                ...controller.savedCardsList
                    .map((e) => Obx(() {
                  return GestureDetector(
                    onTap: () {
                      ///remove selectedMethod 1st otherwise
                      ///it will set selectedCard to null in controller
                      controller.selectedMethod.value = -1;
                      controller.selectedCard.value = e;
                    },
                    child: SavedCardWidget(
                      card: e,
                      trailing: Icon(
                        (controller.selectedCard() == e)
                            ? Icons.radio_button_checked
                            : Icons.radio_button_unchecked,
                        color: (controller.selectedCard() == e)
                            ? AppColors.primary
                            : Colors.grey,
                      ),
                    ).paddingOnly(bottom: 16.r),
                  );
                }))
                    .toList(),
                Obx(() => GestureDetector(
                  onTap: () => controller.selectMethod(card),
                  child: PaymentOptionCard(
                    isSelected: controller.selectedMethod() == card,
                    title: "Credit / Debit Card",
                    icon: SvgPicture.asset(
                      Assets.svgCreditCard,
                      width: 28.r,
                      height: 28.r,
                    ),
                    child: controller.selectedMethod() == card
                        ? Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Flexible(
                          child: CardFormWidget(
                            nameController: controller.nameTEC,
                            cardNumberController: controller.cardNumberTEC,
                            expiryController: controller.expiryTEC,
                            securityCodeController:
                            controller.securityCodeTEC,
                          ),
                        ),
                        8.verticalSpace,
                        InkWell(
                          onTap: controller.isSaveChecked.toggle,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Obx(() {
                                return Icon(
                                  controller.isSaveChecked()
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_unchecked,
                                  color: controller.isSaveChecked()
                                      ?  AppColors.primary
                                      : Colors.grey,
                                );
                              }),
                              8.horizontalSpace,
                              CustomTextWidget(
                                text: "Save card details",
                                fontColor: Colors.grey,
                                fontWeight: FontWeight.w400,
                                fontSize: 12.sp,
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                        : null,
                  ),
                )),
                16.verticalSpace,
                Obx(() => GestureDetector(
                  onTap: () => controller.selectMethod(googlePay),
                  child: PaymentOptionCard(
                    isSelected: controller.selectedMethod() == googlePay,
                    title: "Google Pay",
                    icon: SvgPicture.asset(
                      Assets.svgCreditCard,
                      width: 28.r,
                      height: 28.r,
                    ),
                  ),
                )),
                16.verticalSpace,
                Obx(() => GestureDetector(
                  onTap: () => controller.selectMethod(applePay),
                  child: PaymentOptionCard(
                    isSelected: controller.selectedMethod() == applePay,
                    title: "Apple Pay",
                    icon: SvgPicture.asset(
                      Assets.svgCreditCard,
                      width: 28.r,
                      height: 28.r,
                    ),
                  ),
                )),
              ],
            ),
          ),
        ),
      ),
      bottomMenu: Padding(
        padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
        child: CustomOutlinedButton(
          onTap: (){
           controller.onContinuePressed();
          },
          text: 'Continue',
          textColor: AppColors.white,
          borderColor: AppColors.lightSurfaceGray,
          enabledColor: AppColors.primaryLight,
        ),
      ),
    );
  }
}

class PaymentOptionCard extends StatelessWidget {
  final bool isSelected;
  final String title;
  final Widget icon;
  final Widget? child;

  const PaymentOptionCard({
    Key? key,
    required this.isSelected,
    required this.title,
    required this.icon,
    this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.lightSurfaceBlue,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              icon,
              const SizedBox(width: 16),
              CustomTextWidget(
                text: title,
                fontColor: AppColors.primary,
                fontFamily: fontFamily,
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
              const Spacer(),
              Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: isSelected ?  AppColors.primary : Colors.grey,
              ),
            ],
          ),
          if (child != null) ...[
            const SizedBox(height: 16),
            child!,
          ],
        ],
      ),
    );
  }
}

