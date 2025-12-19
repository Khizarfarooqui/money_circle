

import 'dart:developer';

import '../../common_imports.dart';
import '../../common_widgets/custom_outlined_button.dart';
import '../../dialogs/app_dialogs.dart';
import '../../generated/assets.dart';
import '../../models/response/linkedPaymentMethodReesponse/linked_payment_method_data.dart';
import '../../theme/app_colors.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/card_form_widget.dart';
import '../../widgets/custom_primary_button.dart';
import '../../widgets/custom_text_widget.dart';
import 'controller/linked_payment_method_controller.dart';

// Get Page
class LinkedPaymentMethodScreenGetPage extends GetPage {
  LinkedPaymentMethodScreenGetPage()
      : super(
            name: LinkedPaymentMethodScreen.name,
            page: () => const LinkedPaymentMethodScreen(),
            binding: BindingsBuilder(
              () => Get.put<LinkedPaymentMethodController>(
                  LinkedPaymentMethodController()),
            ));
}

// Screen
class LinkedPaymentMethodScreen extends GetView<LinkedPaymentMethodController> {
  static const String name = '/linked_payment_screen';
  const LinkedPaymentMethodScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      showShadow: true,
      titleText: "Linked Payment Methods",
      body: Padding(
        padding: REdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Form(
          key: controller.formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() {
                  if (controller.linkedPaymentMethods.isEmpty) {
                    return const Center(
                      child: CustomTextWidget(
                        text: "You haven’t linked any payment methods yet.",
                        fontColor: Colors.grey,
                        fontSize: 14,
                      ),
                    );
                  }

                  return Column(
                    children: controller.linkedPaymentMethods.map((card) {
                      final isSelected = controller.selectedCardId.value == card.id;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: GestureDetector(
                          onTap: () {
                            controller.selectedCardId.value = card.id;
                            controller.selectedMethod.value = -1;
                          },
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
                                    const Icon(Icons.credit_card, color: Color(0xFF1F3260)),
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
                                        await controller.deletePaymentMethod();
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
                  );
                }),
                8.verticalSpace,
                // if (controller.linkedPaymentMethods.isNotEmpty)
                //   Obx(() => Column(
                //     children: controller.linkedPaymentMethods.map((card) {
                //       final isSelected = controller.selectedCardId.value == card.id;
                //       return GestureDetector(
                //         onTap: () {
                //           controller.selectedCardId.value = card.id;
                //           controller.selectedMethod.value = -1;
                //         },
                //         child: LinkedCardTile(
                //           card: card,
                //           isSelected: isSelected,
                //           onDeleteTap: () {
                //             AppDialog.customDeleteAlertDialog(
                //               onYesTap: () async {
                //                 await controller.deletePaymentMethod();
                //                 Get.back();
                //               },
                //             );
                //           },
                //         ),
                //       );
                //     }).toList(),
                //   )),

                // 16.verticalSpace,
                Obx(() {
                  final hasCard = controller.linkedPaymentMethods.isNotEmpty;
                  if (!hasCard) return const SizedBox.shrink();
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      12.verticalSpace,
                      const Divider(),
                      CustomTextWidget(
                        text: "Link Another Payment Method",
                        fontColor: AppColors.lightBlack,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                      ),
                    ],
                  );
                }),

                12.verticalSpace,
                _buildPaymentOptions(),
              ],
            ),
          ),
        ),
      ),
      bottomMenu: Padding(
        padding: REdgeInsets.symmetric(vertical: 23.0, horizontal: 16.0),
        child: Obx(() {
          final isEnabled = controller.isContinueEnabled.value;
          return CustomOutlinedButton(
            onTap: isEnabled ? controller.onContinuePressed : null,
            text: 'Continue',
            textColor: AppColors.white,
            borderColor: Colors.transparent,
            enabledColor: isEnabled
                ? AppColors.primaryLight
                : AppColors.lightSurfaceGray.withOpacity(0.5),
          );
        }),
      ),

    );
  }

  Widget _buildLinkedCardSection(RegularCard? card) {
    if (card == null) return const SizedBox();

    return Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!controller.isEditMode.value)
              Container(
                padding: REdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.appbarBackgroundColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.credit_card, color: Color(0xFF1F3260)),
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
                    Row(
                      children: [
                        // IconButton(
                        //   onPressed: () {
                        //     controller.nameTEC.text = card.brand ?? '';
                        //     controller.cardNumberTEC.text = card.last4 ?? '';
                        //     controller.expiryTEC.text = '${card.expMonth?.toString().padLeft(2, '0')}/${card.expYear ?? ''}';
                        //     controller.securityCodeTEC.text = card.last4 ?? '';
                        //     controller.isEditMode.value = true;
                        //   },
                        //   icon: SvgPicture.asset(Assets.svgEdit),
                        // ),
                        IconButton(
                          onPressed: () {
                            AppDialog.customDeleteAlertDialog(
                              onYesTap: () async {
                                await controller.deletePaymentMethod();
                                Get.back();
                              },
                            );
                          },
                          icon: SvgPicture.asset(Assets.svgTrash),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            if (controller.isEditMode.value) ...[
              PaymentOptionCard(
                isSelected: true,
                title: "Edit card information",
                icon: SvgPicture.asset(
                  Assets.svgCreditCard,
                  width: 28.r,
                  height: 28.r,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CardFormWidget(
                      nameController: controller.nameTEC,
                      cardNumberController: controller.cardNumberTEC,
                      expiryController: controller.expiryTEC,
                      securityCodeController: controller.securityCodeTEC,
                    ),
                    8.verticalSpace,
                    // CustomPrimaryButton(
                    //   buttonHeight: 44,
                    //   bgColor: AppColors.primaryLight,
                    //   borderColor: AppColors.primaryLight,
                    //   buttonName: "Save Edits",
                    //   onTap: () {
                    //     controller.addLinkedPaymentMethod(
                    //         controller.cardNumberTEC.text);
                    //   },
                    // ),
                  ],
                ),
              ),
            ]
          ],
        ));
  }

  Widget _buildPaymentOptions() {
    return Column(
      children: [
        Obx(() => GestureDetector(
          onTap: () {
            controller.selectMethod(card);
          },
          child: PaymentOptionCard(
            isSelected: controller.selectedMethod.value == card,
            title: "Credit / Debit Card",
            icon: SvgPicture.asset(
              Assets.svgCreditCard,
              width: 28.r,
              height: 28.r,
            ),
            child: controller.selectedMethod.value == card
                ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CardFormWidget(
                  nameController: controller.nameTEC,
                  cardNumberController: controller.cardNumberTEC,
                  expiryController: controller.expiryTEC,
                  securityCodeController:
                  controller.securityCodeTEC,
                ),
                8.verticalSpace,
                InkWell(
                  onTap: controller.isSaveChecked.toggle,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Obx(() => Icon(
                        controller.isSaveChecked.value
                            ? Icons.radio_button_checked
                            : Icons.radio_button_unchecked,
                        color: controller.isSaveChecked.value
                            ? AppColors.primary
                            : Colors.grey,
                      )),
                      8.horizontalSpace,
                      CustomTextWidget(
                        text: "Save Card Details",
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

        // 🔹 Google Pay Option
        Obx(() => GestureDetector(
          onTap: () {
            controller.selectMethod(googlePay);
          },
          child: PaymentOptionCard(
            isSelected: controller.selectedMethod.value == googlePay,
            title: "Google Pay",
            icon: SvgPicture.asset(
              Assets.svgCreditCard,
              width: 28.r,
              height: 28.r,
            ),
          ),
        )),
        16.verticalSpace,

        // 🔹 Apple Pay Option
        Obx(() => GestureDetector(
          onTap: () {
            controller.selectMethod(applePay);
          },
          child: PaymentOptionCard(
            isSelected: controller.selectedMethod.value == applePay,
            title: "Apple Pay",
            icon: SvgPicture.asset(
              Assets.svgCreditCard,
              width: 28.r,
              height: 28.r,
            ),
          ),
        )),
      ],
    );
  }

  // Widget _buildPaymentOptions() {
  //   return Column(
  //     children: [
  //       Obx(() => GestureDetector(
  //             onTap: () => controller.selectMethod(card),
  //             child: PaymentOptionCard(
  //               isSelected: controller.selectedMethod() == card,
  //               title: "Credit / Debit Card",
  //               icon: SvgPicture.asset(Assets.svgCreditCard,
  //                   width: 28.r, height: 28.r),
  //               child: controller.selectedMethod() == card
  //                   ? Column(
  //                       crossAxisAlignment: CrossAxisAlignment.start,
  //                       children: [
  //                         CardFormWidget(
  //                           nameController: controller.nameTEC,
  //                           cardNumberController: controller.cardNumberTEC,
  //                           expiryController: controller.expiryTEC,
  //                           securityCodeController: controller.securityCodeTEC,
  //                         ),
  //                         8.verticalSpace,
  //                         InkWell(
  //                           onTap: controller.isSaveChecked.toggle,
  //                           child: Row(
  //                             mainAxisSize: MainAxisSize.min,
  //                             children: [
  //                               Obx(() => Icon(
  //                                     controller.isSaveChecked()
  //                                         ? Icons.radio_button_checked
  //                                         : Icons.radio_button_unchecked,
  //                                     color: controller.isSaveChecked()
  //                                         ? AppColors.primary
  //                                         : Colors.grey,
  //                                   )),
  //                               8.horizontalSpace,
  //                               CustomTextWidget(
  //                                 text: "Save Card Details",
  //                                 fontColor: Colors.grey,
  //                                 fontWeight: FontWeight.w400,
  //                                 fontSize: 12.sp,
  //                               ),
  //                             ],
  //                           ),
  //                         ),
  //                       ],
  //                     )
  //                   : null,
  //             ),
  //           )),
  //       16.verticalSpace,
  //       Obx(() => GestureDetector(
  //             onTap: () => controller.selectMethod(googlePay),
  //             child: PaymentOptionCard(
  //               isSelected: controller.selectedMethod() == googlePay,
  //               title: "Google Pay",
  //               icon: SvgPicture.asset(Assets.svgCreditCard,
  //                   width: 28.r, height: 28.r),
  //             ),
  //           )),
  //       16.verticalSpace,
  //       Obx(() => GestureDetector(
  //             onTap: () => controller.selectMethod(applePay),
  //             child: PaymentOptionCard(
  //               isSelected: controller.selectedMethod() == applePay,
  //               title: "Apple Pay",
  //               icon: SvgPicture.asset(Assets.svgCreditCard,
  //                   width: 28.r, height: 28.r),
  //             ),
  //           )),
  //     ],
  //   );
  // }
}
class LinkedCardTile extends StatelessWidget {
  final RegularCard card;
  final bool isSelected;
  final VoidCallback onDeleteTap;

  const LinkedCardTile({
    super.key,
    required this.card,
    required this.isSelected,
    required this.onDeleteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.appbarBackgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? AppColors.primaryLight : Colors.transparent,
          width: 2,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.credit_card, color: Color(0xFF1F3260)),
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
                    text: 'Exp ${card.expMonth?.toString().padLeft(2, '0') ?? '--'}/${card.expYear ?? '----'}',
                    fontColor: AppColors.greyColor200,
                    fontWeight: FontWeight.w400,
                    fontSize: 10.sp,
                  ),
                ],
              ),
            ],
          ),
          IconButton(
            onPressed: onDeleteTap,
            icon: SvgPicture.asset(Assets.svgTrash),
          ),
        ],
      ),
    );
  }
}


// Payment Option Card Component
class PaymentOptionCard extends StatelessWidget {
  final bool isSelected;
  final String title;
  final Widget icon;
  final Widget? child;

  const PaymentOptionCard({
    super.key,
    required this.isSelected,
    required this.title,
    required this.icon,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.all(16),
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
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
              const Spacer(),
              Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: isSelected ? AppColors.primary : Colors.grey,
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
