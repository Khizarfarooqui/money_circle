import 'package:currency_picker/currency_picker.dart';
import 'package:financial_familia/screens/other_user_profile_screen/other_user_profile_screen.dart';
import 'package:flutter/services.dart';
import '../../common_imports.dart';
import '../../common_widgets/custom_outlined_button.dart';
import '../../generated/assets.dart';
import '../../models/response/dashboard/dashboard_data.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../utils/date_picker.dart';
import '../../widgets/circle_rating_user_tile.dart';
import '../../widgets/custom_dropdown_widget.dart';
import '../../widgets/custom_text_widget.dart';
import '../../widgets/custom_textfield.dart';
import 'controller/create_money_circle_controller.dart';

// Get Page
class CreateMoneyCircleScreenGetPage extends GetPage {
  CreateMoneyCircleScreenGetPage()
      : super(
          name: CreateMoneyCircleScreen.name,
          page: () => CreateMoneyCircleScreen(
            args: Get.arguments as CreateMoneyCircleArgs,
          ),
          binding:
              BindingsBuilder(() => Get.lazyPut<CreateMoneyCircleController>(
                    () => CreateMoneyCircleController(
                      args: Get.arguments as CreateMoneyCircleArgs,
                    ),
                  )),
        );

  static toNamed({required CreateMoneyCircleArgs arg}) {
    Get.toNamed(CreateMoneyCircleScreen.name, arguments: arg);
  }
}

// Argument
class CreateMoneyCircleArgs {
  final DashboardCircle? circle;
  final bool isEdit;

  CreateMoneyCircleArgs({
    this.circle,
    this.isEdit = false,
  });
}

// Screen
class CreateMoneyCircleScreen extends GetView<CreateMoneyCircleController> {
  final CreateMoneyCircleArgs args;

  static const String name = '/create_money_circle_screen';

  const CreateMoneyCircleScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Padding(
            padding: REdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
            child: SingleChildScrollView(
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: SvgPicture.asset(Assets.svgBackIcon),
                    ),
                    20.verticalSpace,
                    Row(
                      children: [
                        CustomTextWidget(
                          text: "Details",
                          fontWeight: FontWeight.w600,
                          fontSize: 14.sp,
                          fontColor: AppColors.lightBlack,
                          fontFamily: fontFamily,
                        ),
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(left: 10),
                            height: 1,
                            color: AppColors.greyColor,
                          ),
                        ),
                      ],
                    ),
                    16.verticalSpace,
                    CustomTextField(
                      textFieldName: 'Title',
                      controller: controller.titleTEC,
                      hintText: 'Value',
                      readOnly: false,
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                              ? 'Please enter title'
                              : null,
                    ),
                    12.verticalSpace,
                    CustomTextWidget(
                      text: "Circle currency and amount",
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                      fontColor: AppColors.lightBlack,
                      fontFamily: fontFamily,
                    ),
                    6.verticalSpace,
                    Obx(() => Row(
                          children: [
                            GestureDetector(
                              onTap: controller.isEditable.value
                                  ? null
                                  : () {
                                      showCurrencyPicker(
                                        context: context,
                                        showFlag: true,
                                        showCurrencyName: false,
                                        showCurrencyCode: true,
                                        onSelect: (Currency currency) {
                                          controller.selectedCurrency.value =
                                              currency;
                                          debugPrint(
                                              "Selected Currency: ${currency.code}, Flag: ${currency.flag}");
                                        },
                                      );
                                    },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 12),
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(color: Colors.grey.shade400),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      controller.selectedCurrency.value != null
                                          ? controller.countryCodeToEmoji(
                                              controller
                                                  .selectedCurrency.value!.code
                                                  .substring(0, 2))
                                          : "🏳️",
                                      style: const TextStyle(fontSize: 20),
                                    ),
                                    8.horizontalSpace,
                                    Text(
                                      controller.selectedCurrency.value?.code ??
                                          '',
                                      style: const TextStyle(
                                          fontSize: 14, color: Colors.black),
                                    ),
                                    const Icon(Icons.arrow_drop_down,
                                        color: Colors.grey),
                                  ],
                                ),
                              ),
                            ),
                            12.horizontalSpace,
                            Expanded(
                              child: Obx(() => Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: controller
                                                    .amountError.value.isEmpty
                                                ? Colors.grey.shade400
                                                : AppColors.redColor,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12),
                                        child: TextField(
                                          controller: controller.amountTEC,
                                          keyboardType: TextInputType.number,
                                          decoration: const InputDecoration(
                                            hintText: 'Type here',
                                            border: InputBorder.none,
                                          ),
                                          onChanged: (_) {
                                            if (controller
                                                .amountError.value.isNotEmpty) {
                                              controller.amountError.value = '';
                                            }
                                          },
                                        ),
                                      ),
                                      if (controller
                                          .amountError.value.isNotEmpty)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              top: 4.0, left: 4),
                                          child: Text(
                                            controller.amountError.value,
                                            style: const TextStyle(
                                                color: AppColors.redColor,
                                                fontSize: 12),
                                          ),
                                        ),
                                    ],
                                  )),
                            ),
                          ],
                        )),
                    // CustomTextField(
                    //   textFieldName: 'Amount',
                    //   controller: controller.amountTEC,
                    //   hintText: 'Value',
                    //   validator: (value) => value == null || value.trim().isEmpty ? 'Please enter amount' : null,
                    //   inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    //   keyBoardType: TextInputType.number,
                    // ),
                    12.verticalSpace,
                    CustomTextWidget(
                      text: 'Circle type',
                      fontFamily: fontFamily,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                      fontColor: AppColors.primary,
                    ),
                    8.verticalSpace,
                    CustomDropdownWidget(
                      items: controller.type
                          .map((e) => CustomDropdownWidget.menuItem(
                              value: e, text: e.capitalizeFirst.toString()))
                          .toList(),
                      hint: 'Select here',
                      onItemSelected: (value) {
                        controller.circleType(value);
                      },
                      selectedValue: controller.selectedCircleType.value,
                      enabled: !controller.isEditable.value,
                    ),
                    12.verticalSpace,
                    CustomTextField(
                      suffixIcon: SvgPicture.asset(
                        Assets.svgCalendar,
                        height: 10,
                      ),
                      textFieldName: "Start date",
                      hintText: "Type here",
                      controller: controller.startDateTEC,
                      textInputAction: TextInputAction.done,
                      readOnly: true,
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                              ? 'Select start date'
                              : null,
                      onTap: () async {
                        final selectedType =
                            controller.selectedCircleType.value;

                        if (selectedType == null || selectedType.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: AppColors.appbarBackgroundColor,
                              content: Text(
                                'Please select circle type first',
                                style: TextStyle(color: AppColors.lightBlack),
                              ),
                            ),
                          );
                          return;
                        }

                        await selectDate(
                          context: context,
                          onDateSelected: (selectedDate) {
                            controller.startDateTEC.text =
                                longDateFormatter.format(selectedDate);
                            controller.endDateTEC.clear();
                          },
                          initialDate: DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now()
                              .add(const Duration(days: 365 * 10)),
                        );
                      },
                    ),
                    12.verticalSpace,
                    CustomTextField(
                      suffixIcon: SvgPicture.asset(
                        Assets.svgCalendar,
                        height: 10,
                      ),
                      textFieldName: "End date",
                      hintText: "Type here",
                      readOnly: true,
                      controller: controller.endDateTEC,
                      textInputAction: TextInputAction.done,
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                              ? 'Select end date'
                              : null,
                      onTap: () async {
                        if (controller.startDateTEC.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: AppColors.appbarBackgroundColor,
                              content: Text(
                                'Please select a start date first',
                                style: TextStyle(color: AppColors.lightBlack),
                              ),
                            ),
                          );
                          return;
                        }

                        final startDate = longDateFormatter
                            .parse(controller.startDateTEC.text);
                        final circleType =
                            controller.selectedCircleType.value?.toLowerCase();

                        DateTime minEndDate;

                        if (circleType == 'weekly') {
                          minEndDate = startDate
                              .add(const Duration(days: 14)); // 2 weeks
                        } else if (circleType == 'monthly') {
                          minEndDate = DateTime(startDate.year,
                              startDate.month + 2, startDate.day); // 2 months
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: AppColors.appbarBackgroundColor,
                              content: Text(
                                'Please select circle type first',
                                style: TextStyle(color: AppColors.lightBlack),
                              ),
                            ),
                          );
                          return;
                        }

                        await selectDate(
                          context: context,
                          onDateSelected: (selectedDate) {
                            if (selectedDate.isBefore(minEndDate)) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor:
                                      AppColors.appbarBackgroundColor,
                                  content: Text(
                                    circleType == 'weekly'
                                        ? 'End date must be at least 2 weeks after the start date'
                                        : 'End date must be at least 2 months after the start date',
                                    style: const TextStyle(
                                        color: AppColors.lightBlack),
                                  ),
                                ),
                              );
                            } else {
                              controller.endDateTEC.text =
                                  longDateFormatter.format(selectedDate);
                            }
                          },
                          initialDate: minEndDate,
                          firstDate: minEndDate,
                          lastDate: controller.calculateMaxEndDate(startDate),
                        );
                      },
                    ),
                    12.verticalSpace,

                    Obx(() {
                      final hasInviteLink = controller.inviteLink.value.isNotEmpty;

                      if (!hasInviteLink) return const SizedBox.shrink(); // 👈 hides everything

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CustomTextWidget(
                                text: "Invite members",
                                fontWeight: FontWeight.w600,
                                fontSize: 14.sp,
                                fontColor: AppColors.lightBlack,
                                fontFamily: fontFamily,
                              ),
                              Expanded(
                                child: Container(
                                  margin: const EdgeInsets.only(left: 10),
                                  height: 1,
                                  color: AppColors.greyColor,
                                ),
                              ),
                            ],
                          ),
                          16.verticalSpace,
                          CustomTextWidget(
                            text: "Only invite people within your community that you can trust.",
                            fontWeight: FontWeight.w400,
                            fontSize: 14.sp,
                            fontColor: AppColors.lightBlack,
                            fontFamily: fontFamily,
                          ),
                          12.verticalSpace,
                          CustomTextField(
                            controller: controller.inviteLinkTEC,
                            readOnly: true,
                            fontSize: 16.sp,
                            color: AppColors.greyColor,
                            suffixIcon: GestureDetector(
                              onTap: () {
                                Clipboard.setData(
                                  ClipboardData(text: controller.inviteLinkTEC.text),
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Copied to clipboard')),
                                );
                              },
                              child: Padding(
                                padding: REdgeInsets.only(top: 12.0),
                                child: CustomTextWidget(
                                  text: "Click to copy",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14.sp,
                                  fontColor: AppColors.primary,
                                  fontFamily: fontFamily,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }),

                    6.verticalSpace,
                    // CustomTextField(
                    //   controller: controller.inviteLinkTEC,
                    //   fontSize: 16.sp,
                    //   color: AppColors.greyColor,
                    //   readOnly: true,
                    //   suffixIcon: GestureDetector(
                    //     onTap: () {
                    //       Clipboard.setData(
                    //         ClipboardData(text: controller.inviteLinkTEC.text),
                    //       );
                    //       ScaffoldMessenger.of(context).showSnackBar(
                    //         const SnackBar(
                    //             content: Text('Copied to clipboard')),
                    //       );
                    //     },
                    //     child: Padding(
                    //       padding: REdgeInsets.only(top: 12.0),
                    //       child: CustomTextWidget(
                    //         text: "Click to copy",
                    //         fontWeight: FontWeight.w600,
                    //         fontSize: 14.sp,
                    //         fontColor: AppColors.primary,
                    //         fontFamily: fontFamily,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    // Obx(() {
                    //   final hasInviteLink = controller.inviteLink.value.isNotEmpty;
                    //
                    //   return CustomTextField(
                    //     controller: controller.inviteLinkTEC,
                    //     readOnly: true,
                    //     fontSize: 16.sp,
                    //     color: AppColors.greyColor,
                    //     suffixIcon: GestureDetector(
                    //       onTap: hasInviteLink
                    //           ? () {
                    //         Clipboard.setData(
                    //           ClipboardData(text: controller.inviteLinkTEC.text),
                    //         );
                    //         ScaffoldMessenger.of(context).showSnackBar(
                    //           const SnackBar(content: Text('Copied to clipboard')),
                    //         );
                    //       }
                    //           : null,
                    //       child: Padding(
                    //         padding: REdgeInsets.only(top: 12.0),
                    //         child: CustomTextWidget(
                    //           text: hasInviteLink ? "Click to copy" : "Click to copy",
                    //           fontWeight: FontWeight.w600,
                    //           fontSize: 14.sp,
                    //           fontColor: hasInviteLink
                    //               ? AppColors.primary
                    //               : AppColors.greyColor,
                    //           fontFamily: fontFamily,
                    //         ),
                    //       ),
                    //     ),
                    //   );
                    // }),

                    16.verticalSpace,
                    Obx(() {
                      if (controller.isEditable.value || controller.previouslyConnectedUsers.isEmpty) {
                        return const SizedBox.shrink();
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomTextWidget(
                            text: "Previously connected",
                            fontWeight: FontWeight.w600,
                            fontSize: 14.sp,
                            fontColor: AppColors.lightBlack,
                            fontFamily: fontFamily,
                          ),
                          16.verticalSpace,
                          ListView.builder(
                            itemCount: controller.previouslyConnectedUsers.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final user = controller.previouslyConnectedUsers[index];
                              return Obx(() {
                                final isInvited = controller.invitedUsers.contains(user.email) ||
                                    controller.pendingInvites.contains(user.email);
                                return CircleRatingUserTile(
                                  username: user.fullName ?? '',
                                  profileImageUrl: user.profilePic ?? '',
                                  isYou: false,
                                  isInvited: isInvited,
                                  rating: user.rating ?? 0,
                                  showInvite: true,
                                    onInviteTap: () {
                                      final id = controller.circleId.value;

                                      if (id == null || id.isEmpty) {
                                        controller.addToPendingInvites(user.email ?? "");
                                      } else {
                                        controller.shareInviteLink(circleId: id, email: user.email ?? "");
                                      }
                                    },
                                    onUserTap: () {
                                    OtherUserProfileGetPage.toNamed(
                                      arg: OtherUserProfileArgs(
                                        userId: user.id ?? '',
                                      ),
                                    );
                                  },
                                );
                              });
                            },
                          ),
                        ],
                      );
                    }),

                    16.verticalSpace,
                    Obx(() {
                      final members = controller.members;
                      final isMember = members.any(
                        (member) =>
                            member.userId?.id.toString() ==
                            controller.currentUserId.toString(),
                      );
                      if (!controller.isEditable.value || members.isEmpty) {
                        return const SizedBox.shrink();
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomTextWidget(
                            text: "Members of Circle",
                            fontWeight: FontWeight.w600,
                            fontSize: 14.sp,
                            fontColor: AppColors.lightBlack,
                            fontFamily: fontFamily,
                          ),
                          16.verticalSpace,
                          ListView.builder(
                            itemCount: members.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final member = members[index];
                              final memberId = member.userId?.id ?? "";

                              return Obx(() {
                                final member = members[index];
                                final memberId = member.userId?.id ?? "";

                                final isCurrentUser = controller.currentUserId.value == memberId;
                                final isOwner = member.role?.toLowerCase() == "owner";

                                return CircleRatingUserTile(
                                  username: isCurrentUser
                                      ? 'You'
                                      : member.userId?.fullName ?? '',
                                  profileImageUrl: member.userId?.profilePic ?? '',
                                  isYou: isCurrentUser,
                                  isInvited: controller.isInvited.value,
                                  isRemoved: controller.removedMemberIds.contains(memberId),
                                  rating: 0,
                                  showInvite: false,

                                  showRemove: !isCurrentUser && !isOwner,

                                  onRemoveTap: () {
                                    if (memberId.isNotEmpty && !isOwner && !isCurrentUser) {
                                      controller.removedMemberIds.add(memberId);
                                    }
                                  },
                                  onUserTap: () {
                                    final tappedUserId = member.userId?.id;
                                    final myUserId = controller.currentUserId.value;

                                    if (tappedUserId == null) return;

                                    if (tappedUserId == myUserId) {
                                      debugPrint("⚠️ Own profile tapped. Navigation blocked.");
                                    } else {
                                      OtherUserProfileGetPage.toNamed(
                                        arg: OtherUserProfileArgs(userId: tappedUserId),
                                      );
                                    }
                                  },
                                );
                              });
                            },
                          ),
                        ],
                      );
                    }),

                    16.verticalSpace,
                    Obx(() {
                      if (!controller.isEditable.value ||
                          controller.suggestedUsers.isEmpty) {
                        return const SizedBox.shrink();
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomTextWidget(
                            text: "Suggested",
                            fontWeight: FontWeight.w600,
                            fontSize: 14.sp,
                            fontColor: AppColors.lightBlack,
                            fontFamily: fontFamily,
                          ),
                          16.verticalSpace,
                          ListView.builder(
                            itemCount: controller.suggestedUsers.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final user = controller.suggestedUsers[index];
                              return Obx(() {
                                final isInvited = controller.invitedUsers
                                    .contains(user.email);
                                return CircleRatingUserTile(
                                  username: user.userName ?? '',
                                  profileImageUrl: user.profilePic ?? '',
                                  isYou: false,
                                  isInvited: isInvited,
                                  rating: user.rating ?? 0,
                                  showInvite: true,
                                  onInviteTap: () {
                                    controller.shareInviteLink(
                                      circleId:
                                          controller.args?.circle?.id ?? "",
                                      email: user.email ?? "",
                                    );
                                  },
                                  onUserTap: () {
                                    OtherUserProfileGetPage.toNamed(
                                      arg: OtherUserProfileArgs(
                                        userId: user.id ?? '',
                                      ),
                                    );
                                  },
                                );
                              });
                            },
                          ),
                        ],
                      );
                    }),
                    16.verticalSpace,
                    Obx(() {
                      if (!controller.isEditable.value) {
                        return const SizedBox.shrink();
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CustomTextWidget(
                                text: "Summary",
                                fontWeight: FontWeight.w600,
                                fontSize: 14.sp,
                                fontColor: AppColors.lightBlack,
                                fontFamily: fontFamily,
                              ),
                              Expanded(
                                child: Container(
                                  margin: const EdgeInsets.only(left: 10),
                                  height: 1,
                                  color: AppColors.greyColor,
                                ),
                              ),
                            ],
                          ),
                          ListView.builder(
                            itemCount: controller.details.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final item = controller.details[index];
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 4.0),
                                child:
                                    buildLabelValueRow(item.label, item.value),
                              );
                            },
                          ),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            )),
      ),
      bottomMenu: Padding(
        padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
        child: CustomOutlinedButton(
          onTap: () {
            final circleId = controller.circleId.value ?? "";
            if (controller.isEditable.value && circleId.isNotEmpty) {
              controller.onPressUpdateCircle(circleId);
            } else {
              controller.onPressCreateCircle();
            }
          },
          text: controller.isEditable.value ? "Update Circle" : "Create Circle",
          textColor: AppColors.white,
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.appbarBackgroundColor,
      surfaceTintColor: AppColors.appbarBackgroundColor,
      elevation: 0,
      centerTitle: false,
      toolbarHeight: 66,
      titleSpacing: 0,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Colors.grey,
              width: 2,
            ),
          ),
        ),
      ),
      title: Padding(
        padding: REdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Get.back(),
              child: Image.asset(
                Assets.pngAppLogo,
                width: 64,
                height: 34,
              ),
            ),
            const Spacer(),
            InkWell(
              onTap: () {},
              child: SvgPicture.asset(
                Assets.svgNotification,
                width: 24, // adjust if needed to match visual balance
                height: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildLabelValueRow(String label, String value) {
    return Row(
      children: [
        CustomTextWidget(
          text: label,
          fontWeight: FontWeight.w400,
          fontSize: 16.0,
          fontColor: AppColors.lightBlack,
          fontFamily: fontFamily,
        ),
        const Spacer(),
        CustomTextWidget(
          text: value,
          fontWeight: FontWeight.w400,
          fontSize: 16.0,
          fontColor: AppColors.lightBlack,
          fontFamily: fontFamily,
        ),
      ],
    );
  }
}
