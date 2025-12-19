

import 'package:financial_familia/screens/other_user_profile_screen/other_user_profile_screen.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:financial_familia/widgets/circle_user_tile.dart';
import '../../common_imports.dart';
import '../../common_widgets/custom_outlined_button.dart';
import '../../dialogs/app_dialogs.dart';
import '../../generated/assets.dart';
import '../../models/response/dashboard/dashboard_data.dart';
import '../../secrets/api_secrets.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/circle_vote_user_tile.dart';
import '../../widgets/custom_primary_button.dart';
import '../../widgets/custom_text_widget.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/progess_bar_widget.dart';
import '../../widgets/progress_timeline.dart';
import '../../widgets/second_admin_widget.dart';
import '../../widgets/turn_change_req_widget.dart';
import '../../widgets/turn_row_widget.dart';
import '../../widgets/vote_card_widget.dart';
import '../chat_screen/chat_screen.dart';
import '../voting_second_admin/voting_second_admin_screen.dart';
import 'controller/circle_controller.dart';

// Get Page
class CircleScreenGetPage extends GetPage {
  CircleScreenGetPage()
      : super(
          name: CircleScreen.name,
          page: () => CircleScreen(
            args: Get.arguments as CircleScreenArgs,
          ),
          binding: BindingsBuilder(() => Get.put<CircleController>(
                CircleController(
                  args: Get.arguments as CircleScreenArgs,
                ),
            tag: (Get.arguments as CircleScreenArgs).circleId,
              )),
        );

  static toNamed({required CircleScreenArgs arg}) {
    Get.toNamed(CircleScreen.name, arguments: arg);
  }
}

// Argument
class CircleScreenArgs {
  final DashboardCircle circle;
  final String circleId;
  final String? notifyType;
  final String? leftByName;
  final String? leftByProfilePic;

  CircleScreenArgs({
    required this.circle,
    required this.circleId,
    this.notifyType,
    this.leftByName,
    this.leftByProfilePic,
  });
}

// Screen
class CircleScreen extends StatelessWidget {
  final CircleScreenArgs args;
  final controller = Get.find<CircleController>(tag: (Get.arguments as CircleScreenArgs).circleId,);
  static const String name = '/circle_screen';

   CircleScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {

    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Padding(
            padding: REdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
            child: RefreshIndicator(
              onRefresh: () async {
                await controller.getCircleById();
              },
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CustomTextWidget(
                              text:
                                  "£${controller.args.circle.amount.toString()}",
                              fontWeight: FontWeight.w600,
                              fontSize: 16.0,
                              fontColor: Colors.black,
                              fontFamily: fontFamily,
                            ),
                            const Spacer(),
                            CustomTextWidget(
                              text:
                                  "£${controller.args.circle.turnAmount?.toStringAsFixed(2) ?? "0.00"}",
                              fontWeight: FontWeight.w700,
                              fontSize: 12.0,
                              fontColor: Colors.black,
                              fontFamily: fontFamily,
                            ),
                            3.horizontalSpace,
                            CustomTextWidget(
                              text: controller.args.circle.type.toString(),
                              fontWeight: FontWeight.w400,
                              fontSize: 12.0,
                              fontColor: Colors.black,
                              fontFamily: fontFamily,
                            ),
                          ],
                        ),
                        8.verticalSpace,
                        Obx(() => ProgressTimeline(
                              duration: controller.args.circle.totalTurns,
                              completedCount: controller.args.circle.currentTurn ?? 0,
                              myTurn: controller.myTurnValue,
                              startLabel: controller.formatDate(
                                  controller.args.circle.startDate),
                              endLabel: controller.formatDate(
                                  controller.args.circle.endDate),
                              showNowIndicator: controller.args.circle.totalTurns !=
                              controller.args.circle.currentTurn,
                              showMyTurnPointer: true,
                              frequency: controller.args.circle.type ?? '',
                            )),
                        12.verticalSpace,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            if (controller.args.circle.status?.toLowerCase() != "completed")
                              CustomTextWidget(
                                text: "Next pay-in: ${controller.formatMonthYear(
                                  controller.args.circle.nextPayinDate,
                                )}",
                                fontWeight: FontWeight.w400,
                                fontSize: 10.0,
                                fontColor: AppColors.lightBlack,
                                fontFamily: fontFamily,
                              ),
                            // CustomTextWidget(
                            //   text: "Next pay-out: ${controller.getNextPayOut(
                            //     DateTime.parse(controller.args.circle.startDate ??
                            //         DateTime.now().toString()),
                            //     controller.args.circle.type ?? "monthly",
                            //     controller.args.circle.totalTurns ?? 0,
                            //   )}",
                            //   fontWeight: FontWeight.w400,
                            //   fontSize: 10.0,
                            //   fontColor: AppColors.lightBlack,
                            //   fontFamily: fontFamily,
                            // ),
                          ],
                        ),
                        8.verticalSpace,
                        const Divider(
                          color: AppColors.greyColor,
                          thickness: 1,
                        ),
                        8.verticalSpace,
                        Obx(() {
                          final circle = controller.args.circle;
                          final isMember = controller.members.any(
                                (member) =>
                            member.userId?.id.toString() ==
                                controller.currentUserId.toString(),
                          );
                          final isFinished = circle.status?.toLowerCase() == "completed";

                          if (!isMember || isFinished) return const SizedBox.shrink();

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (!controller.isOwner) ...[
                                const CustomTextWidget(
                                  text: "Actions",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.0,
                                  fontColor: Colors.black,
                                  fontFamily: fontFamily,
                                ),
                                8.verticalSpace,
                                Obx(() {
                                  final joinDate = DateTime.now();
                                  final lateTurns =
                                  controller.calculateLateTurns(circle, joinDate);
                                  final latePayment =
                                  controller.calculateLatePayment(circle, joinDate);

                                  if (!controller.hasPaidJoiningFee.value && lateTurns > 0) {
                                    return Container(
                                      decoration: BoxDecoration(
                                        color: AppColors.appbarBackgroundColor,
                                        borderRadius: BorderRadius.circular(8.0),
                                        border: Border.all(
                                          color: AppColors.greyColor,
                                          width: 1.0,
                                        ),
                                      ),
                                      child: Padding(
                                        padding:
                                        REdgeInsets.symmetric(vertical: 14.0, horizontal: 14.0),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            CustomTextWidget(
                                              text: "Joining late action",
                                              fontWeight: FontWeight.w400,
                                              fontSize: 14.sp,
                                              fontColor: AppColors.lightBlack,
                                              fontFamily: fontFamily,
                                            ),
                                            8.verticalSpace,
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: CustomTextWidget(
                                                    text:
                                                    "For joining $lateTurns turns late, you have to pay",
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 16.0,
                                                    fontColor: AppColors.lightBlack,
                                                    fontFamily: fontFamily,
                                                  ),
                                                ),
                                                8.horizontalSpace,
                                                CustomTextWidget(
                                                  text: "£${latePayment.toStringAsFixed(0)}",
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 16.sp,
                                                  fontColor: AppColors.lightBlack,
                                                  fontFamily: fontFamily,
                                                ),
                                              ],
                                            ),
                                            8.verticalSpace,
                                            Row(
                                              children: [
                                                CustomTextWidget(
                                                  text: "Late fee",
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 16.sp,
                                                  fontColor: AppColors.lightBlack,
                                                  fontFamily: fontFamily,
                                                ),
                                                8.horizontalSpace,
                                                CustomTextWidget(
                                                  text: "£10",
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 16.sp,
                                                  fontColor: AppColors.lightBlack,
                                                  fontFamily: fontFamily,
                                                ),
                                              ],
                                            ),
                                            8.verticalSpace,
                                            CustomOutlinedButton(
                                              height: 41,
                                              onTap: () {
                                                controller.hasPaidJoiningFee.value = true;
                                              },
                                              text: 'Pay £${latePayment.toStringAsFixed(0)} now',
                                              textColor: AppColors.white,
                                              borderColor: AppColors.lightSurfaceGray,
                                              enabledColor: AppColors.primaryLight,
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  } else {
                                    return Row(
                                      children: [
                                        Expanded(
                                          child: CustomPrimaryButton(
                                            onTap: () => controller.payInNow(
                                              circleId: controller.args.circleId,
                                            ),
                                            buttonName: 'Pay-in now',
                                            textColor: AppColors.white,
                                            bgColor: AppColors.primary,
                                            buttonHeight: 41,
                                          ),
                                        ),
                                        8.horizontalSpace,
                                        Expanded(
                                          child: CustomPrimaryButton(
                                            buttonHeight: 41,
                                            onTap: _requestChange,
                                            buttonName: 'Request change',
                                            textColor: AppColors.white,
                                            bgColor: AppColors.redColor,
                                            borderColor: Colors.transparent,
                                          ),
                                        ),
                                      ],
                                    );
                                  }
                                }),
                                8.verticalSpace,
                                const Divider(
                                  color: AppColors.greyColor,
                                  thickness: 1,
                                ),
                              ],
                            ],
                          );
                        }),
                        // Obx(() {
                        //   final circle = controller.args.circle;
                        //
                        //   final isMember = controller.members.any(
                        //         (member) =>
                        //     member.userId?.id.toString() == controller.currentUserId.toString(),
                        //   );
                        //
                        //   final isFinished = circle.status?.toLowerCase() == "completed";
                        //
                        //   if (isFinished) return const SizedBox.shrink();
                        //
                        //   final joinDate = DateTime.now();
                        //   final lateTurns = controller.calculateLateTurns(circle, joinDate);
                        //   final latePayment = controller.calculateLatePayment(circle, joinDate);
                        //
                        //   return Column(
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       const CustomTextWidget(
                        //         text: "Actions",
                        //         fontWeight: FontWeight.w600,
                        //         fontSize: 16.0,
                        //         fontColor: Colors.black,
                        //         fontFamily: fontFamily,
                        //       ),
                        //       8.verticalSpace,
                        //
                        //       if (!isMember)
                        //         Container(
                        //           decoration: BoxDecoration(
                        //             color: AppColors.appbarBackgroundColor,
                        //             borderRadius: BorderRadius.circular(8.0),
                        //             border: Border.all(
                        //               color: AppColors.greyColor,
                        //               width: 1.0,
                        //             ),
                        //           ),
                        //           child: Padding(
                        //             padding: REdgeInsets.symmetric(vertical: 14.0, horizontal: 14.0),
                        //             child: Column(
                        //               crossAxisAlignment: CrossAxisAlignment.start,
                        //               children: [
                        //                 CustomTextWidget(
                        //                   text: "Joining late action",
                        //                   fontWeight: FontWeight.w400,
                        //                   fontSize: 14.sp,
                        //                   fontColor: AppColors.lightBlack,
                        //                   fontFamily: fontFamily,
                        //                 ),
                        //                 8.verticalSpace,
                        //                 Row(
                        //                   children: [
                        //                     Expanded(
                        //                       child: CustomTextWidget(
                        //                         text:
                        //                         "For joining $lateTurns turns late, you have to pay",
                        //                         fontWeight: FontWeight.w400,
                        //                         fontSize: 16.0,
                        //                         fontColor: AppColors.lightBlack,
                        //                         fontFamily: fontFamily,
                        //                       ),
                        //                     ),
                        //                     8.horizontalSpace,
                        //                     CustomTextWidget(
                        //                       text: "£${latePayment.toStringAsFixed(0)}",
                        //                       fontWeight: FontWeight.w700,
                        //                       fontSize: 16.sp,
                        //                       fontColor: AppColors.lightBlack,
                        //                       fontFamily: fontFamily,
                        //                     ),
                        //                   ],
                        //                 ),
                        //                 8.verticalSpace,
                        //                 Row(
                        //                   children: [
                        //                     CustomTextWidget(
                        //                       text: "Late fee",
                        //                       fontWeight: FontWeight.w400,
                        //                       fontSize: 16.sp,
                        //                       fontColor: AppColors.lightBlack,
                        //                       fontFamily: fontFamily,
                        //                     ),
                        //                     8.horizontalSpace,
                        //                     CustomTextWidget(
                        //                       text: "£10",
                        //                       fontWeight: FontWeight.w700,
                        //                       fontSize: 16.sp,
                        //                       fontColor: AppColors.lightBlack,
                        //                       fontFamily: fontFamily,
                        //                     ),
                        //                   ],
                        //                 ),
                        //                 8.verticalSpace,
                        //                 CustomOutlinedButton(
                        //                   height: 41,
                        //                   onTap: () {
                        //                     controller.hasPaidJoiningFee.value = true;
                        //                   },
                        //                   text: 'Pay £${latePayment.toStringAsFixed(0)} now',
                        //                   textColor: AppColors.white,
                        //                   borderColor: AppColors.lightSurfaceGray,
                        //                   enabledColor: AppColors.primaryLight,
                        //                 ),
                        //               ],
                        //             ),
                        //           ),
                        //         )
                        //       else
                        //         Row(
                        //           children: [
                        //             Expanded(
                        //               child: CustomPrimaryButton(
                        //                 onTap: () => controller.payInNow(
                        //                   circleId: controller.args.circleId,
                        //                 ),
                        //                 buttonName: 'Pay-in now',
                        //                 textColor: AppColors.white,
                        //                 bgColor: AppColors.primary,
                        //                 buttonHeight: 41,
                        //               ),
                        //             ),
                        //             8.horizontalSpace,
                        //             Expanded(
                        //               child: CustomPrimaryButton(
                        //                 buttonHeight: 41,
                        //                 onTap: _requestChange,
                        //                 buttonName: 'Request change',
                        //                 textColor: AppColors.white,
                        //                 bgColor: AppColors.redColor,
                        //                 borderColor: Colors.transparent,
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //       8.verticalSpace,
                        //       const Divider(
                        //         color: AppColors.greyColor,
                        //         thickness: 1,
                        //       ),
                        //     ],
                        //   );
                        // }),

                        8.verticalSpace,
                        Obx(() {
                          final polls = controller.polls;

                          final isMember = controller.members.any(
                                (member) => member.userId?.id.toString() == controller.currentUserId.toString(),
                          );

                          // if (!isMember || polls.isEmpty) {
                          //   return const SizedBox.shrink();
                          // }
                          if (!isMember || polls.isEmpty || controller.members.length <= 1) {
                            return const SizedBox.shrink();
                          }


                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const CustomTextWidget(
                                    text: "Polls",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.0,
                                    fontColor: Colors.black,
                                    fontFamily: fontFamily,
                                  ),
                                  const Spacer(),
                                  CustomTextWidget(
                                    text: "${controller.pollsLength} ",
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12.0,
                                    fontColor: AppColors.greyColor,
                                    fontFamily: fontFamily,
                                  ),
                                  const CustomTextWidget(
                                    text: "active polls",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12.0,
                                    fontColor: AppColors.greyColor,
                                    fontFamily: fontFamily,
                                  ),
                                ],
                              ),
                              8.verticalSpace,
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: polls.length,
                                itemBuilder: (context, index) {
                                  final poll = polls[index];
                                  final hasUserVoted = poll.options?.any(
                                        (option) => option.voters?.contains(controller.currentUserId.value) ?? false,
                                  ) ?? false;
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 8.0),
                                    child: controller.isOwner || controller.isSecondOwner
                                        ? VoteCardWidget(
                                      votesRemaining: 0,
                                      type: VoteCardType.secondAdmin,
                                      isOwner: true,
                                      headingText: poll.title ?? "",
                                      primaryButtonText: "View",
                                      onPrimaryButtonTap: () => _viewVoteSheet(poll),
                                      secondaryButtonText: "Close voting",
                                      onSecondaryButtonTap: () {
                                        if (poll.type == VoteCardType.secondAdmin) {
                                          _closeVotingSheet(poll);
                                        } else {
                                          AppDialog.customCloseVotingAlertDialog(
                                            onYesTap: () async {
                                              await controller.closeVoting(pollId: poll.id ?? "");
                                              Get.back();
                                            },
                                          );
                                        }
                                      },
                                      // onSecondaryButtonTap: () => _closeVotingSheet(poll),
                                    )
                                        :  VoteCardWidget(
                                      votesRemaining: 0,
                                      type: VoteCardType.changeTurn,
                                      isOwner: false,
                                      headingText: poll.title ?? "",
                                      primaryButtonText: hasUserVoted ? "Voted" : "Vote",
                                      primaryButtonBgColor: hasUserVoted ? AppColors.white : AppColors.primary,
                                      primaryButtonTextColor: hasUserVoted ? AppColors.greyColor : AppColors.white,
                                      onPrimaryButtonTap: () {
                                        if (hasUserVoted) return;

                                        if (poll.type == "request") {
                                          _voteForRequestChange(poll);
                                        } else {
                                          _voteMember(poll);
                                        }
                                      },
                                    ),
                                  );
                                },
                              ),
                              8.verticalSpace,
                              const Divider(
                                color: AppColors.greyColor,
                                thickness: 1,
                              ),
                            ],
                          );
                        }),


                        8.verticalSpace,
                        Row(
                          children: [
                            CustomTextWidget(
                              text: "Members",
                              fontWeight: FontWeight.w600,
                              fontSize: 16.sp,
                              fontColor: Colors.black,
                              fontFamily: fontFamily,
                            ),
                            Spacer(),
                            CustomTextWidget(
                              text: controller.args.circle.members!.length
                                  .toString(),
                              fontWeight: FontWeight.w700,
                              fontSize: 12.sp,
                              fontColor: AppColors.greyColor,
                              fontFamily: fontFamily,
                            ),
                            2.horizontalSpace,
                            CustomTextWidget(
                              text: "members",
                              fontWeight: FontWeight.w400,
                              fontSize: 12.sp,
                              fontColor: AppColors.greyColor,
                              fontFamily: fontFamily,
                            ),
                          ],
                        ),
                        8.verticalSpace,
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.appbarBackgroundColor,
                            borderRadius: BorderRadius.circular(8.0),
                            border: Border.all(
                              color: AppColors.greyColor,
                              width: 1.0,
                            ),
                          ),
                          padding: REdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomTextWidget(
                                text: "Admins",
                                fontWeight: FontWeight.w400,
                                fontSize: 14.sp,
                                fontColor: AppColors.lightBlack,
                                fontFamily: fontFamily,
                              ),
                              16.verticalSpace,
                              Obx(() {
                                final owner = controller.members.firstWhereOrNull(
                                      (m) => m.role?.toLowerCase() == "owner",
                                );

                                final secondAdmin = controller.members.firstWhereOrNull(
                                      (m) => m.role?.toLowerCase() == "admin",
                                );

                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    if (owner != null)
                                      _buildAdmin(
                                        imageUrl: owner.userId?.profilePic?.isNotEmpty == true
                                            ? ApiSecrets.imageUrlFor(owner.userId!.profilePic!)
                                            : Assets.pngDp,
                                        role: 'Circle owner',
                                        name: controller.currentUserId.toString() == owner.userId?.id.toString()
                                            ? 'You'
                                            : owner.userId?.fullName ?? 'N/A',
                                      ),
                                    const Spacer(),
                                    if (secondAdmin != null)
                                      _buildAdmin(
                                        imageUrl: secondAdmin.userId?.profilePic?.isNotEmpty == true
                                            ? ApiSecrets.imageUrlFor(secondAdmin.userId!.profilePic!)
                                            : Assets.pngDp,
                                        role: 'Second admin',
                                        name: controller.currentUserId.toString() == secondAdmin.userId?.id.toString()
                                            ? 'You'
                                            : secondAdmin.userId?.fullName ?? "",
                                      ),
                                  ],
                                );
                              }),

                            ],
                          ),
                        ),
                        8.verticalSpace,
                        Row(
                          children: [
                            CustomTextWidget(
                              text: "All members",
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                              fontColor: Colors.black,
                              fontFamily: fontFamily,
                            ),
                            const Spacer(),
                            CustomTextWidget(
                              text: "Payout date",
                              fontWeight: FontWeight.w400,
                              fontSize: 12.sp,
                              fontColor: AppColors.greyColor,
                              fontFamily: fontFamily,
                            ),
                          ],
                        ),
                        8.verticalSpace,
                        Obx(() {
                          final isMember = controller.members.any(
                                (member) =>
                            member.userId?.id.toString() ==
                                controller.currentUserId.toString(),
                          );

                          final isFinished = controller.args.circle.status?.toLowerCase() == "completed";

                          return Column(
                            children: [
                              ListView.builder(
                                itemCount: controller.members.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  final member = controller.members[index];
                                  return CircleUserTile(
                                    username: controller.currentUserId == member.userId?.id
                                        ? 'You'
                                        : member.userId?.fullName ?? '',
                                    profileImageUrl: member.userId?.profilePic ?? '',
                                    isYou: controller.currentUserId == member.userId?.id,
                                    isCircleOwner: member.role == "owner",
                                    isSecondAdmin: member.role == "admin",
                                    joinedDate: controller.formatMonthYear(member.joinedAt),
                                    onProfileTap: () {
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
                                },
                              ),
                              if (isMember && !isFinished) ...[
                                16.verticalSpace,
                                Column(
                                  children: [
                                    CustomOutlinedButton(
                                      height: 41,
                                      onTap: () {
                                        print("✅ circleId from controller: ${controller.args.circleId}");
                                        print("✅ groupId from controller: ${controller.groupId.value}");
                                        print("✅ groupName from controller: ${controller.args.circle.title}");
                                        print("✅ circle object: ${controller.args.circle.toJson()}"); // agar circle model me toJson hai

                                        if (controller.args.circleId == null ||
                                            controller.args.circleId!.isEmpty) {
                                          "Circle ID not found".showErrorToast();
                                          return;
                                        }

                                        ChatScreenGetPage.toNamed(
                                          arg: ChatScreenArgs(
                                            groupId: controller.groupId.value,
                                            groupName: controller.args.circle.title ?? "Unnamed Circle",
                                            circle: controller.args.circle,
                                          ),
                                        );
                                      },
                                      text: 'Message group',
                                      textColor: AppColors.white,
                                      borderColor: AppColors.lightSurfaceGray,
                                      enabledColor: AppColors.primaryLight,
                                    ),
                                    8.verticalSpace,

                                    if (!(controller.members.any((m) =>
                                    m.userId?.id.toString() == controller.currentUserId.toString() &&
                                        m.role == "owner")))
                                      CustomOutlinedButton(
                                        height: 41,
                                        onTap: () {
                                          final circle = controller.args.circle;

                                          AppDialog.showCircleActionDialog(
                                            isLeaving: true,
                                            inviterName: "",
                                            circleName: circle.title?.isNotEmpty == true ? circle.title! : "-",
                                            status: circle.status?.isNotEmpty == true ? circle.status! : "-",
                                            totalAmount: circle.amount != null ? "${circle.amount}" : "-",
                                            monthlyAmount: circle.turnAmount != null
                                                ? circle.turnAmount!.toStringAsFixed(2)
                                                : "-",
                                            frequency: circle.type?.isNotEmpty == true ? circle.type! : "-",
                                            dateRange: controller.formatDateRange(
                                              circle.startDate,
                                              circle.endDate,
                                            ),
                                            description:
                                            "Accept the invite to view more money circle details, including next pay-in and your turn.",
                                            imagePath: Assets.svgUser,
                                            onCardTap: () {
                                              if (controller.args.circle != null) {
                                                CircleScreenGetPage.toNamed(
                                                  arg: CircleScreenArgs(
                                                    circle: controller.args.circle,
                                                    circleId: controller.args.circleId ?? "",
                                                  ),
                                                );
                                              } else {
                                                print("⚠️ circle args is null");
                                              }
                                            },
                                            onLeaveTap: () {
                                              controller.leaveCircleRequest(circleId: controller.args.circleId);
                                            },
                                          );
                                        },
                                        text: 'Leave group',
                                        textColor: AppColors.white,
                                        borderColor: AppColors.lightSurfaceGray,
                                        enabledColor: AppColors.redColor,
                                      ),
                                  ],
                                ),
                              ],
                            ],
                          );
                        }),

                      ],
                    ),
                  ],
                ),
              ),
            )),
      ),
    );
  }

  Widget _buildAdmin({
    required String imageUrl,
    required String role,
    required String name,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipOval(
          child: imageUrl.startsWith('http')
              ? Image.network(
                  imageUrl,
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                )
              : Image.asset(
                  imageUrl,
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                ),
        ),
        8.horizontalSpace,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: REdgeInsets.symmetric(vertical: 4, horizontal: 8),
              decoration: BoxDecoration(
                color: AppColors.lightGreenColor,
                borderRadius: BorderRadius.circular(4),
              ),
              child: CustomTextWidget(
                text: role,
                fontColor: AppColors.darkGreenColor,
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                fontFamily: fontFamily,
              ),
            ),
            8.verticalSpace,
            CustomTextWidget(
              text: name,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              fontFamily: fontFamily,
              fontColor: AppColors.lightBlack,
            ),
          ],
        ),
      ],
    );
  }
  // Future<void> _requestChange() async {
  //   Get.bottomSheet(
  //     BottomSheet(
  //       backgroundColor: Colors.white,
  //       shape: const RoundedRectangleBorder(
  //         borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
  //       ),
  //       constraints: const BoxConstraints.tightFor(width: double.maxFinite),
  //       builder: (_) {
  //         return SingleChildScrollView(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               // 🔹 Header
  //               Container(
  //                 decoration: const BoxDecoration(
  //                   color: AppColors.lightSurfaceBlue,
  //                   borderRadius: BorderRadius.only(
  //                     topLeft: Radius.circular(8),
  //                     topRight: Radius.circular(8),
  //                   ),
  //                 ),
  //                 child: Padding(
  //                   padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
  //                   child: Row(
  //                     children: [
  //                       const CustomTextWidget(
  //                         text: "Request turn change",
  //                         fontWeight: FontWeight.w400,
  //                         fontSize: 14.0,
  //                         fontColor: Colors.black,
  //                         fontFamily: fontFamily,
  //                       ),
  //                       const Spacer(),
  //                       GestureDetector(
  //                         onTap: () => Get.back(),
  //                         child: const CustomTextWidget(
  //                           text: "Cancel",
  //                           fontWeight: FontWeight.w400,
  //                           fontSize: 14.0,
  //                           fontColor: AppColors.redColor,
  //                           fontFamily: fontFamily,
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //
  //               8.verticalSpace,
  //
  //               // 🔹 Body
  //               Padding(
  //                 padding: REdgeInsets.symmetric(horizontal: 16.0),
  //                 child: Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   children: [
  //                     CustomTextWidget(
  //                       text:
  //                       "Request to change your turn to get a pay out sooner or later than previously set.",
  //                       fontWeight: FontWeight.w400,
  //                       fontSize: 16.sp,
  //                       fontColor: AppColors.lightBlack,
  //                       fontFamily: fontFamily,
  //                     ),
  //                     12.verticalSpace,
  //                     CustomTextWidget(
  //                       text: "How it works",
  //                       fontWeight: FontWeight.w400,
  //                       fontSize: 10.sp,
  //                       fontColor: AppColors.greyColor200,
  //                       fontFamily: fontFamily,
  //                       textDecoration: TextDecoration.underline,
  //                     ),
  //                     const Divider(color: AppColors.greyColor, thickness: 1),
  //
  //                     8.verticalSpace,
  //
  //                     // 🔹 Timeline
  //                     Obx(() => ProgressTimeline(
  //                       duration: controller.args.circle.totalTurns,
  //                       completedCount: controller.completedCount.value,
  //                       myTurn: controller.myTurnValue,
  //                       startLabel: controller.formatMonthYear(
  //                           controller.args.circle.startDate),
  //                       endLabel: controller.formatMonthYear(
  //                           controller.args.circle.endDate),
  //                       showNowIndicator: true,
  //                       showMyTurnPointer: true,
  //                       frequency: controller.args.circle.type ?? '',
  //                     )),
  //
  //                     8.verticalSpace,
  //                     const Divider(color: AppColors.greyColor, thickness: 1),
  //
  //                     CustomTextWidget(
  //                       text: "Available turns",
  //                       fontWeight: FontWeight.w400,
  //                       fontSize: 16.sp,
  //                       fontColor: AppColors.lightBlack,
  //                       fontFamily: fontFamily,
  //                     ),
  //                     8.verticalSpace,
  //
  //                     // 🔹 Turns List
  //                     ListView.builder(
  //                       itemCount: controller.members.length,
  //                       shrinkWrap: true,
  //                       physics: const NeverScrollableScrollPhysics(),
  //                       itemBuilder: (context, index) {
  //                         final user = controller.members[index];
  //                         final turnNumber = index;
  //
  //                         final payoutMonth = controller.getPayoutMonth(
  //                           startDate: DateTime.parse(
  //                             controller.args.circle.startDate ??
  //                                 DateTime.now().toString(),
  //                           ),
  //                           type: controller.args.circle.type ?? "monthly",
  //                           turnIndex: turnNumber,
  //                         );
  //
  //                         final isMyTurn = (index + 1) == controller.myTurnValue;
  //
  //                         return TurnRowWidget(
  //                           turnNumber: turnNumber,
  //                           payoutMonth: payoutMonth,
  //                           isMyTurn: isMyTurn,
  //                           onSwitchTap: isMyTurn
  //                               ? null
  //                               : () {
  //                             _confirmRequestChange(
  //                               //TO USER KI ID JAIGI
  //                               user.userId?.id ?? "",
  //                               controller.args.circle.id ?? "",
  //                               turnNumber,
  //                             );
  //                           },
  //                         );
  //                       },
  //                     ),
  //
  //                     8.verticalSpace,
  //                     CustomPrimaryButton(
  //                       buttonName: 'Cancel',
  //                       onTap: () => Get.back(),
  //                       bgColor: AppColors.redColor,
  //                       borderColor: AppColors.redColor,
  //                       buttonHeight: 41,
  //                     ),
  //                     16.verticalSpace,
  //                   ],
  //                 ),
  //               ),
  //               16.verticalSpace,
  //             ],
  //           ),
  //         );
  //       },
  //       onClosing: () {},
  //     ),
  //     backgroundColor: Colors.white,
  //   );
  // }

  // Future<void> _confirmRequestChange(
  //     String toUserId, String circleId, int targetTurnNumber) async {
  //   Get.back();
  //
  //   Get.bottomSheet(
  //     BottomSheet(
  //       backgroundColor: Colors.white,
  //       shape: const RoundedRectangleBorder(
  //         borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
  //       ),
  //       constraints: const BoxConstraints.tightFor(width: double.maxFinite),
  //       builder: (_) {
  //         return SingleChildScrollView(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               // 🔹 Header
  //               Container(
  //                 decoration: const BoxDecoration(
  //                   color: AppColors.lightSurfaceBlue,
  //                   borderRadius: BorderRadius.only(
  //                     topLeft: Radius.circular(8),
  //                     topRight: Radius.circular(8),
  //                   ),
  //                 ),
  //                 child: Padding(
  //                   padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
  //                   child: Row(
  //                     children: [
  //                       const CustomTextWidget(
  //                         text: "Request turn change",
  //                         fontWeight: FontWeight.w400,
  //                         fontSize: 14.0,
  //                         fontColor: Colors.black,
  //                         fontFamily: fontFamily,
  //                       ),
  //                       const Spacer(),
  //                       GestureDetector(
  //                         onTap: () => Get.back(),
  //                         child: const CustomTextWidget(
  //                           text: "Cancel",
  //                           fontWeight: FontWeight.w400,
  //                           fontSize: 14.0,
  //                           fontColor: AppColors.redColor,
  //                           fontFamily: fontFamily,
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //
  //               8.verticalSpace,
  //
  //               // 🔹 Body
  //               Padding(
  //                 padding: REdgeInsets.symmetric(horizontal: 16.0),
  //                 child: Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   children: [
  //                     CustomTextWidget(
  //                       text:
  //                       "Are you sure you want to request a change to turn #$targetTurnNumber?",
  //                       fontWeight: FontWeight.w400,
  //                       fontSize: 16.sp,
  //                       fontColor: AppColors.lightBlack,
  //                       fontFamily: fontFamily,
  //                     ),
  //                     12.verticalSpace,
  //                     CustomTextWidget(
  //                       text: "How it works",
  //                       fontWeight: FontWeight.w400,
  //                       fontSize: 10.sp,
  //                       fontColor: AppColors.greyColor200,
  //                       fontFamily: fontFamily,
  //                       textDecoration: TextDecoration.underline,
  //                     ),
  //                     const Divider(color: AppColors.greyColor, thickness: 1),
  //                     8.verticalSpace,
  //
  //                     Obx(() => ProgressTimeline(
  //                       duration: controller.args.circle.totalTurns,
  //                       completedCount: controller.completedCount.value,
  //                       myTurn: targetTurnNumber,
  //                       startLabel: controller.formatMonthYear(
  //                           controller.args.circle.startDate),
  //                       endLabel: controller.formatMonthYear(
  //                           controller.args.circle.endDate),
  //                       showNowIndicator: true,
  //                       showMyTurnPointer: true,
  //                       frequency: controller.args.circle.type ?? '',
  //                     )),
  //
  //                     8.verticalSpace,
  //
  //                     // 🔹 Confirm button
  //                     CustomPrimaryButton(
  //                       buttonName: 'Yes, request change',
  //                       onTap: () {
  //                         controller.requestChange(
  //                           toUser: toUserId,
  //                           circleId: circleId,
  //                           // targetTurn: targetTurnNumber,
  //                         );
  //                       },
  //                       buttonHeight: 41,
  //                     ),
  //
  //                     8.verticalSpace,
  //
  //                     // 🔹 Cancel button
  //                     CustomPrimaryButton(
  //                       buttonName: 'Cancel',
  //                       onTap: () => Get.back(),
  //                       bgColor: AppColors.redColor,
  //                       borderColor: AppColors.redColor,
  //                       buttonHeight: 41,
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //               16.verticalSpace,
  //             ],
  //           ),
  //         );
  //       },
  //       onClosing: () {},
  //     ),
  //     backgroundColor: Colors.white,
  //   );
  // }


  Future<void> _requestChange() async {
    Get.bottomSheet(
      BottomSheet(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        ),
        constraints: const BoxConstraints.tightFor(width: double.maxFinite),
        builder: (_) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.lightSurfaceBlue,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                  child: Padding(
                    padding:
                        REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
                    child: Row(
                      children: [
                        const CustomTextWidget(
                          text: "Request turn change",
                          fontWeight: FontWeight.w400,
                          fontSize: 14.0,
                          fontColor: Colors.black,
                          fontFamily: fontFamily,
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: const CustomTextWidget(
                            text: "Cancel",
                            fontWeight: FontWeight.w400,
                            fontSize: 14.0,
                            fontColor: AppColors.redColor,
                            fontFamily: fontFamily,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                8.verticalSpace,
                Padding(
                  padding: REdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTextWidget(
                        text:
                            "Request to change your turn to get a pay out sooner or later than previously set.",
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                        fontColor: AppColors.lightBlack,
                        fontFamily: fontFamily,
                      ),
                      12.verticalSpace,
                      GestureDetector(
                        onTap: (){
                          Get.toNamed(VotingSecondAdminScreen.name);
                        },
                        child: CustomTextWidget(
                          text: "How it works",
                          fontWeight: FontWeight.w400,
                          fontSize: 10.sp,
                          fontColor: AppColors.greyColor200,
                          fontFamily: fontFamily,
                          textDecoration: TextDecoration.underline,
                        ),
                      ),
                      const Divider(
                        color: AppColors.greyColor,
                        thickness: 1,
                      ),
                      8.verticalSpace,
                      Obx(() => ProgressTimeline(
                            duration: controller.args.circle.totalTurns,
                            completedCount: controller.args.circle.currentTurn ?? 0,
                            myTurn: controller.myTurnValue,
                            startLabel: controller.formatMonthYear(
                                controller.args.circle.startDate),
                            endLabel: controller.formatMonthYear(
                                controller.args.circle.endDate),
                            showNowIndicator: true,
                            showMyTurnPointer: true,
                            frequency: controller.args.circle.type ?? '',
                          )),
                      8.verticalSpace,
                      const Divider(
                        color: AppColors.greyColor,
                        thickness: 1,
                      ),
                      CustomTextWidget(
                        text: "Available turns",
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                        fontColor: AppColors.lightBlack,
                        fontFamily: fontFamily,
                      ),
                      8.verticalSpace,
                      // ListView.builder(
                      //   itemCount: controller.members.length,
                      //   shrinkWrap: true,
                      //   physics: const NeverScrollableScrollPhysics(),
                      //   itemBuilder: (context, index) {
                      //     final user = controller.members[index];
                      //
                      //     final turnNumber = index + 1;
                      //
                      //     final payoutMonth = controller.getPayoutMonth(
                      //       startDate: DateTime.parse(
                      //         controller.args.circle.startDate ??
                      //             DateTime.now().toString(),
                      //       ),
                      //       type: controller.args.circle.type ?? "monthly",
                      //       turnIndex: turnNumber,
                      //     );
                      //
                      //     // final isMyTurn = user.userId?.id?.toString() ==
                      //     //     controller.currentUserId.value;
                      //     final isMyTurn = (index + 1) == controller.myTurnValue;
                      //
                      //
                      //     return TurnRowWidget(
                      //       turnNumber: turnNumber,
                      //       payoutMonth: payoutMonth,
                      //       isMyTurn: isMyTurn,
                      //       onSwitchTap: isMyTurn
                      //           ? null
                      //           : () {
                      //         _confirmRequestChange(
                      //           user.userId?.id ?? "",
                      //           controller.args.circle.id ?? "",
                      //           turnNumber,
                      //         );
                      //       },
                      //
                      //     );
                      //   },
                      // ),
                      ListView.builder(
                        itemCount: controller.members.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final user = controller.members[index];
                          final turnNumber = index + 1;

                          final payoutMonth = controller.getPayoutMonth(
                            startDate: DateTime.parse(
                              controller.args.circle.startDate ?? DateTime.now().toString(),
                            ),
                            type: controller.args.circle.type ?? "monthly",
                            turnIndex: turnNumber,
                          );

                          final isMyTurn = (index + 1) == controller.myTurnValue;
                          final isOwnerTurn = turnNumber == 1; // ✅ Always owner

                          return TurnRowWidget(
                            turnNumber: turnNumber,
                            payoutMonth: payoutMonth,
                            isMyTurn: isMyTurn,
                            isOwnerTurn: isOwnerTurn,
                            onSwitchTap: (isMyTurn || isOwnerTurn)
                                ? null
                                : () {
                              _confirmRequestChange(
                                user.userId?.id ?? "",
                                controller.args.circle.id ?? "",
                                turnNumber,
                              );
                            },
                          );
                        },
                      ),

                      8.verticalSpace,
                      CustomPrimaryButton(
                        buttonName: 'Cancel',
                        onTap: () => Get.back(),
                        bgColor: AppColors.redColor,
                        borderColor: AppColors.redColor,
                        buttonHeight: 41,
                      ),
                      16.verticalSpace,
                    ],
                  ),
                ),
                16.verticalSpace,
              ],
            ),
          );
        },
        onClosing: () {},
      ),
      backgroundColor: Colors.white,
    );
  }

  Future<void> _confirmRequestChange(String toUserId, String circleId, int turnNumber) async {
    final targetTurn = turnNumber;

    Get.back();
    Get.bottomSheet(
      BottomSheet(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        ),
        constraints: const BoxConstraints.tightFor(width: double.maxFinite),
        builder: (_) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔹 Header
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.lightSurfaceBlue,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                  child: Padding(
                    padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
                    child: Row(
                      children: [
                        const CustomTextWidget(
                          text: "Request turn change",
                          fontWeight: FontWeight.w400,
                          fontSize: 14.0,
                          fontColor: Colors.black,
                          fontFamily: fontFamily,
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: const CustomTextWidget(
                            text: "Cancel",
                            fontWeight: FontWeight.w400,
                            fontSize: 14.0,
                            fontColor: AppColors.redColor,
                            fontFamily: fontFamily,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                8.verticalSpace,

                // 🔹 Body
                Padding(
                  padding: REdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTextWidget(
                        text: "Are you sure you want to change your turn?",
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                        fontColor: AppColors.lightBlack,
                        fontFamily: fontFamily,
                      ),
                      12.verticalSpace,
                      GestureDetector(
                        onTap: (){
                          Get.toNamed(VotingSecondAdminScreen.name);
                        },
                        child: CustomTextWidget(
                          text: "How it works",
                          fontWeight: FontWeight.w400,
                          fontSize: 10.sp,
                          fontColor: AppColors.greyColor200,
                          fontFamily: fontFamily,
                          textDecoration: TextDecoration.underline,
                        ),
                      ),
                      const Divider(color: AppColors.greyColor, thickness: 1),
                      8.verticalSpace,

                     ProgressTimeline(
                        duration: controller.args.circle.totalTurns,
                        completedCount: controller.args.circle.currentTurn ?? 0,
                        myTurn: targetTurn,
                        startLabel: controller.formatMonthYear(controller.args.circle.startDate),
                        endLabel: controller.formatMonthYear(controller.args.circle.endDate),
                        showNowIndicator: true,
                        showMyTurnPointer: true,
                        frequency: controller.args.circle.type ?? '',
                      ),

                      8.verticalSpace,

                      // 🔹 Confirm button
                      CustomPrimaryButton(
                        buttonName: 'Yes, request change',
                        onTap: () {
                          controller.requestChange(
                            toUser: toUserId,
                            circleId: circleId,
                          );
                        },
                        buttonHeight: 41,
                      ),
                      8.verticalSpace,

                      // 🔹 Cancel button
                      CustomPrimaryButton(
                        buttonName: 'Cancel',
                        onTap: () {
                          Get.back();
                        },
                        bgColor: AppColors.redColor,
                        borderColor: AppColors.redColor,
                        buttonHeight: 41,
                      ),
                    ],
                  ),
                ),
                16.verticalSpace,
              ],
            ),
          );
        },
        onClosing: () {},
      ),
      backgroundColor: Colors.white,
    );
  }

  Future<void> _closeVotingSheet(CirclePoll poll) async {
    Get.bottomSheet(
      BottomSheet(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        ),
        constraints: const BoxConstraints.tightFor(width: double.maxFinite),
        builder: (_) {
          return SingleChildScrollView(
            child: Padding(
              padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 Votes remaining
                  Container(
                    padding: REdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    decoration: BoxDecoration(
                      color: AppColors.lightYellowColor,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: CustomTextWidget(
                      text: "3 votes remaining",
                      fontColor: AppColors.yellowColor,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: fontFamily,
                    ),
                  ),
                  8.verticalSpace,

                  // 🔹 Title / Description
                  CustomTextWidget(
                    text: poll.title ?? "Member Request",
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                    fontColor: AppColors.lightBlack,
                    fontFamily: fontFamily,
                  ),
                  12.verticalSpace,

                  // 🔹 How it works
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(VotingSecondAdminScreen.name);
                    },
                    child: CustomTextWidget(
                      text: "How it works",
                      fontWeight: FontWeight.w400,
                      fontSize: 10.sp,
                      fontColor: AppColors.greyColor200,
                      fontFamily: fontFamily,
                      textDecoration: TextDecoration.underline,
                    ),
                  ),
                  const Divider(
                    color: AppColors.greyColor,
                    thickness: 1,
                  ),
                  8.verticalSpace,

                  // 🔹 Conditional Content
                  if (poll.type == "request")
                  // Placeholder for request poll
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: CustomTextWidget(
                        text: "Request poll design will go here",
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: AppColors.lightBlack,
                        fontFamily: fontFamily,
                      ),
                    )
                  else
                  // Admin view
                    ListView.builder(
                      itemCount: controller.members
                          .where((m) => m.role != "owner")
                          .length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final filteredMembers = controller.members
                            .where((m) => m.role != "owner")
                            .toList();

                        final member = filteredMembers[index];

                        return CircleVoteUserTile(
                          showOnlyCount: true,
                          username: controller.currentUserId ==
                              member.userId?.id
                              ? 'You'
                              : member.userId?.fullName ?? 'N/A',
                          profileImageUrl: member.userId?.profilePic?.isNotEmpty ==
                              true
                              ? "${ApiSecrets.imageUrlFor(member.userId!.profilePic!)}"
                              : Assets.pngDp,
                          isYou:
                          controller.currentUserId == member.userId?.id,
                          hasVoted: true,
                          voteCount: 2,
                          onVote: () {},
                          onProfileTap: () {
                            if (member.userId?.id != null) {
                              OtherUserProfileGetPage.toNamed(
                                arg: OtherUserProfileArgs(
                                    userId: member.userId!.id!),
                              );
                            }
                          },
                        );
                      },
                    ),

                  8.verticalSpace,

                  // 🔹 Close Voting Button
                  CustomOutlinedButton(
                    height: 44,
                    onTap: () {
                      controller.closeVoting(pollId: poll.id ?? "");
                    },
                    text: 'Close voting',
                    textColor: AppColors.white,
                    borderColor: AppColors.redColor,
                    enabledColor: AppColors.redColor,
                  ),
                  16.verticalSpace,
                ],
              ),
            ),
          );
        },
        onClosing: () {},
      ),
      backgroundColor: Colors.white,
    );
  }

  void _viewMemberDetailSheet(CirclePoll poll, DashboardCircleMember selectedMember) {
    Get.back();
    Get.bottomSheet(
      BottomSheet(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        ),
        constraints: const BoxConstraints.tightFor(width: double.maxFinite),
        builder: (_) {
          final eligibleMembers =
          controller.members.where((m) => m.role != "owner").toList();

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  8.verticalSpace,
                  CustomTextWidget(
                    text: poll.title ?? "Poll",
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                    fontColor: AppColors.lightBlack,
                    fontFamily: fontFamily,
                  ),
                  8.verticalSpace,
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.appbarBackgroundColor,
                      borderRadius: BorderRadius.circular(6.0),
                    ),
                    child: Padding(
                      padding:
                      const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundImage:
                            selectedMember.userId?.profilePic?.isNotEmpty ==
                                true
                                ? NetworkImage(ApiSecrets.imageUrlFor(
                                selectedMember.userId!.profilePic!))
                                : AssetImage(Assets.pngDp) as ImageProvider,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CustomTextWidget(
                              text: selectedMember.userId?.fullName ?? "N/A",
                              fontColor: AppColors.lightBlack,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                              fontFamily: fontFamily,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              controller.makeSecondAdmin(
                                circleId: controller.args.circleId,
                                memberId: selectedMember.userId?.id ?? "",
                              );
                            },
                            child: CustomTextWidget(
                              text: "Make second admin",
                              fontColor: AppColors.primaryLight,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              fontFamily: fontFamily,
                              textDecoration: TextDecoration.underline,
                            ),
                          ),
                          const SizedBox(width: 16),
                          GestureDetector(
                            onTap: () {
                              _rejectSheet(poll);
                            },
                            child: CustomTextWidget(
                              text: "Reject",
                              fontColor: AppColors.redColor,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              fontFamily: fontFamily,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                  const Divider(color: AppColors.greyColor, thickness: 1),
                  const SizedBox(height: 8),

                  // 📋 Other eligible members list
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: eligibleMembers.length,
                    itemBuilder: (context, index) {
                      final member = eligibleMembers[index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6.0),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundImage:
                              member.userId?.profilePic?.isNotEmpty == true
                                  ? NetworkImage(ApiSecrets.imageUrlFor(
                                  member.userId!.profilePic!))
                                  : AssetImage(Assets.pngDp) as ImageProvider,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: CustomTextWidget(
                                text: member.userId?.fullName ?? "N/A",
                                fontColor: AppColors.lightBlack,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                fontFamily: fontFamily,
                              ),
                            ),
                            if (member.userId?.id ==
                                selectedMember.userId?.id)
                              const Icon(Icons.check_circle,
                                  color: AppColors.primaryLight, size: 18),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
        onClosing: () {},
      ),
    );
  }


  Future<void> _viewVoteSheet(CirclePoll poll) async {
    Get.bottomSheet(
      BottomSheet(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        ),
        constraints: const BoxConstraints.tightFor(width: double.maxFinite),
        builder: (_) {
          if (poll.type == "admin") {
            final eligibleMembers =
            controller.members.where((m) => m.role != "owner").toList();

            final voterIds = poll.options
                ?.expand((opt) => opt.voters ?? [])
                .whereType<Object>()
                .map((id) => id.toString())
                .toSet() ??
                {};

            final eligibleIds = eligibleMembers
                .map((m) => m.userId?.id)
                .whereType<String>()
                .map((id) => id.toString())
                .toSet();

            // ✅ Valid voter IDs
            final validVoterIds = voterIds.intersection(eligibleIds);

            // ✅ Remaining votes
            final totalMembers = eligibleIds.length;
            final remaining = totalMembers - validVoterIds.length;
            final remainingVotes = remaining < 0 ? 0 : remaining;

            // ✅ Top nominee
            var topNomineeOption = poll.options
                ?.where((opt) => (opt.voters?.length ?? 0) > 0)
                .toList();

            topNomineeOption?.sort((a, b) =>
                (b.voters?.length ?? 0).compareTo(a.voters?.length ?? 0));

            final topNominee = topNomineeOption?.isNotEmpty == true
                ? controller.members.firstWhereOrNull(
                    (m) => m.userId?.id == topNomineeOption!.first.nomineeId)
                : null;

            return SingleChildScrollView(
              child: Padding(
                padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ✅ Dynamic remaining votes
                    if (remainingVotes > 0)
                      Container(
                        padding:
                        REdgeInsets.symmetric(vertical: 4, horizontal: 8),
                        decoration: BoxDecoration(
                          color: AppColors.lightYellowColor,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: CustomTextWidget(
                          text:
                          "$remainingVotes ${remainingVotes == 1 ? "vote" : "votes"} remaining",
                          fontColor: AppColors.yellowColor,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: fontFamily,
                        ),
                      ),

                    if (remainingVotes > 0)
                      8.verticalSpace,
                    CustomTextWidget(
                      text: poll.title ?? "Poll",
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                      fontColor: AppColors.lightBlack,
                      fontFamily: fontFamily,
                    ),
                    8.verticalSpace,
                    GestureDetector(
                      onTap: (){
                        Get.toNamed(VotingSecondAdminScreen.name);
                      },
                      child: CustomTextWidget(
                        text: "How it works",
                        fontWeight: FontWeight.w400,
                        fontSize: 10.sp,
                        fontColor: AppColors.greyColor200,
                        fontFamily: fontFamily,
                        textDecoration: TextDecoration.underline,
                      ),
                    ),
                    12.verticalSpace,
                    if (topNominee != null)
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.appbarBackgroundColor,
                          borderRadius: BorderRadius.circular(6.0),
                        ),
                        child: Padding(
                          padding: REdgeInsets.symmetric(
                              vertical: 4.0, horizontal: 6.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                radius: 15,
                                backgroundImage:
                                topNominee.userId?.profilePic?.isNotEmpty ==
                                    true
                                    ? NetworkImage(ApiSecrets.imageUrlFor(
                                    topNominee.userId!.profilePic!))
                                    : AssetImage(Assets.pngDp)
                                as ImageProvider,
                              ),
                              12.horizontalSpace,
                              Expanded(
                                child: CustomTextWidget(
                                  text: topNominee.userId?.fullName ?? "N/A",
                                  fontColor: AppColors.lightBlack,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: fontFamily,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  controller.makeSecondAdmin(
                                    circleId: controller.args.circleId,
                                    memberId: topNominee.userId?.id ?? "",
                                  );
                                },
                                child: CustomTextWidget(
                                  text: "Make second admin",
                                  fontColor: AppColors.primaryLight,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: fontFamily,
                                  textDecoration: TextDecoration.underline,
                                ),
                              ),
                              16.horizontalSpace,
                              GestureDetector(
                                onTap: () {
                                  _rejectSheet(poll);
                                },
                                child: CustomTextWidget(
                                  text: "Reject",
                                  fontColor: AppColors.redColor,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: fontFamily,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    12.verticalSpace,
                    const Divider(color: AppColors.greyColor, thickness: 1),
                    8.verticalSpace,
                    ListView.builder(
                      itemCount: eligibleMembers.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final member = eligibleMembers[index];

                        final voteCount = poll.options
                            ?.where(
                                (opt) => opt.nomineeId == member.userId?.id)
                            .fold<int>(
                            0,
                                (sum, opt) =>
                            sum + (opt.voters?.length ?? 0)) ??
                            0;

                        final hasVoted = poll.options?.any((opt) =>
                        opt.nomineeId == member.userId?.id &&
                            (opt.voters?.contains(
                                controller.currentUserId.value) ??
                                false)) ??
                            false;

                        return CircleVoteUserTile(
                          showOnlyCount: true,
                          username:
                          controller.currentUserId == member.userId?.id
                              ? 'You'
                              : member.userId?.fullName ?? 'N/A',
                          profileImageUrl:
                          member.userId?.profilePic?.isNotEmpty == true
                              ? ApiSecrets.imageUrlFor(
                              member.userId!.profilePic!)
                              : Assets.pngDp,
                          isYou:
                          controller.currentUserId == member.userId?.id,
                          hasVoted: hasVoted,
                          voteCount: voteCount,
                          onVote: () {
                            controller.voteForPoll(
                              pollId: poll.id!,
                              nomineeId: member.userId?.id ?? "",
                            );
                          },
                          onProfileTap: () {
                            if (member.userId?.id != null) {
                              _viewMemberDetailSheet(poll, member);
                            }
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          }

    else if (poll.type == "request") {

              // ✅ Calculate votes
              final agreeVotes = poll.options
                  ?.where((o) => o.label?.toLowerCase() == "agree")
                  .fold(0, (sum, o) => sum + (o.voters?.length ?? 0)) ?? 0;

              final disagreeVotes = poll.options
                  ?.where((o) => o.label?.toLowerCase() == "disagree")
                  .fold(0, (sum, o) => sum + (o.voters?.length ?? 0)) ?? 0;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 🔹 Poll Title
                  Container(
                    width: Get.width,
                    decoration: const BoxDecoration(
                      color:AppColors.appbarBackgroundColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                    ),
                    child: Padding(
                      padding: REdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                      child:  Row(
                        children: [
                          CustomTextWidget(
                            text: "Turn Change Request",
                            fontWeight: FontWeight.w400,
                            fontSize: 16.sp,
                            fontColor: AppColors.lightBlack,
                            fontFamily: fontFamily,
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () => Get.back(),
                            child: const CustomTextWidget(
                              text: "Cancel",
                              fontWeight: FontWeight.w400,
                              fontSize: 14.0,
                              fontColor: AppColors.redColor,
                              fontFamily: fontFamily,
                            ),
                          ),
                        ],
                      ),

                    ),
                  ),

                  8.verticalSpace,
                  Padding(
                    padding: REdgeInsets.symmetric(horizontal: 16.0),
                    child: CustomTextWidget(
                      text: poll.title ?? "Turn Change Request",
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                      fontColor: AppColors.lightBlack,
                      fontFamily: fontFamily,
                    ),
                  ),
                  8.verticalSpace,

                  // 🔹 Vote Progress Bar
                  VoteProgressBar(
                    agreeVotes: agreeVotes,
                    disagreeVotes: disagreeVotes,
                  ),
                  8.verticalSpace,

                  // 🔹 Options List
                  ListView.builder(
                    itemCount: poll.options?.length ?? 0,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final option = poll.options![index];
                      return ListTile(
                        title: Text(option.label ?? "Option"),
                        trailing: Text("${option.voters?.length ?? 0}"),
                        onTap: () {},
                      );
                    },
                  ),
                  Padding(
                    padding: REdgeInsets.symmetric(horizontal: 16.0),
                    child: CustomPrimaryButton(
                      buttonName: "Approve",
                      onTap: () => controller.approveTurnChange(
                          pollId: poll.id ?? "",
                          circleId: controller.args.circleId,
                          status: 'approved'
                      ),
                      bgColor: AppColors.primaryLight,
                      borderColor: AppColors.primaryLight,
                      textColor: AppColors.white,
                      buttonHeight: 42,
                    ),
                  ),
                  8.verticalSpace,
                  Padding(
                    padding: REdgeInsets.symmetric(horizontal: 16.0),
                    child: CustomPrimaryButton(
                      buttonName: "Disapprove",
                      onTap: () => controller.approveTurnChange(
                          pollId: poll.id ?? "",
                          circleId: controller.args.circleId,
                          status: 'declined'
                      ),
                      bgColor: AppColors.redColor,
                      borderColor: AppColors.redColor,
                      textColor: AppColors.white,
                      buttonHeight: 42,
                    ),
                  ),
                  16.verticalSpace,
                ],
              );
            }
            else {
              return const Center(
                child: Text("Unsupported poll type"),
              );
            }
          },
        onClosing: () {},
      ),
      backgroundColor: Colors.white,
    );
  }

  Future<void> _rejectSheet(CirclePoll poll) async {
    Get.back();
    Get.bottomSheet(
      BottomSheet(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        ),
        constraints: const BoxConstraints.tightFor(width: double.maxFinite),
        builder: (_) {
          final filteredMembers =
              controller.members.where((m) => m.role != "owner").toList();

          return SingleChildScrollView(
            child: Padding(
              padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextWidget(
                    text:
                        "You rejected the member votes. Choose from members who should be a second admin.",
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                    fontColor: AppColors.lightBlack,
                    fontFamily: fontFamily,
                  ),
                  12.verticalSpace,
                  const Divider(
                    color: AppColors.greyColor,
                    thickness: 1,
                  ),
                  8.verticalSpace,

                  // 🔹 Members with vote count
                  ListView.builder(
                    itemCount: filteredMembers.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final member = filteredMembers[index];

                      final voteCount = poll.options
                              ?.where(
                                  (opt) => opt.nomineeId == member.userId?.id)
                              .fold<int>(
                                  0,
                                  (sum, opt) =>
                                      sum + (opt.voters?.length ?? 0)) ??
                          0;

                      return SecondAdminWidget(
                        username: controller.currentUserId == member.userId?.id
                            ? 'You'
                            : member.userId?.fullName ?? 'N/A',
                        profileImageUrl: member
                                    .userId?.profilePic?.isNotEmpty ==
                                true
                            ? "${ApiSecrets.imageUrlFor(member.userId!.profilePic!)}"
                            : Assets.pngDp,
                        isYou: controller.currentUserId == member.userId?.id,
                        voteCount: voteCount,
                        onProfileTap: () {
                          if (member.userId?.id != null) {
                            OtherUserProfileGetPage.toNamed(
                              arg: OtherUserProfileArgs(
                                  userId: member.userId!.id!),
                            );
                          }
                        },

                        // 🔹 API call for making second admin
                        onAddAdmin: () {
                          if (member.userId?.id != null) {
                            controller.makeSecondAdmin(
                              circleId: controller.args.circleId,
                              memberId: member.userId?.id ?? "",
                            );
                          }
                        },
                      );
                    },
                  ),
                  8.verticalSpace,
                ],
              ),
            ),
          );
        },
        onClosing: () {},
      ),
      backgroundColor: Colors.white,
    );
  }

  Future<void>  _voteMember(CirclePoll poll) async {
    print("✅ _voteMember called for poll: ${poll.id}, title: ${poll.title}");

    final fallbackOptions = controller.members
        .where((m) => m.role != "owner" && m.role != "admin")
        .map((m) => Option(
      id: m.id,
      nomineeId: m.userId?.id,
      nominee: Nominee(
        id: m.userId?.id,
        fullName: m.userId?.fullName,
        profilePic: m.userId?.profilePic,
      ),
      voters: [],
    ))
        .toList();

    final effectiveOptions =
    (poll.options == null || poll.options!.isEmpty) ? fallbackOptions : poll.options!;

    print("📊 Effective options length: ${effectiveOptions.length}");

    Get.bottomSheet(
      BottomSheet(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        ),
        constraints: const BoxConstraints.tightFor(width: double.maxFinite),
        builder: (_) {
          final eligibleMemberIds = controller.members
              .where((m) => m.role != "owner" && m.role != "admin")
              .map((m) => m.userId?.id)
              .whereType<String>()
              .map((id) => id.toString())
              .toSet();

          final voterIds = effectiveOptions
              .expand((opt) => opt.voters ?? [])
              .whereType<Object>()
              .map((id) => id.toString())
              .toSet();

          final validVoterIds = voterIds.intersection(eligibleMemberIds);

          final totalMembers = eligibleMemberIds.length;
          final remaining = totalMembers - validVoterIds.length;
          final remainingVotes = remaining < 0 ? 0 : remaining; // clamp to 0

          print('totalMembers: $totalMembers');
          print('voterIds: $voterIds');
          print('validVoterIds: $validVoterIds');
          print('remainingVotes: $remainingVotes');

          return SingleChildScrollView(
            child: Padding(
              padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (remainingVotes > 0)
                    Container(
                      padding: REdgeInsets.symmetric(vertical: 4, horizontal: 8),
                      decoration: BoxDecoration(
                        color: AppColors.lightYellowColor,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: CustomTextWidget(
                        text:
                        "$remainingVotes ${remainingVotes == 1 ? "vote" : "votes"} remaining",
                        fontColor: AppColors.yellowColor,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w400,
                        fontFamily: fontFamily,
                      ),
                    ),

                  if (remainingVotes > 0) 8.verticalSpace,
                  CustomTextWidget(
                    text: poll.title ?? "Poll",
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                    fontColor: AppColors.lightBlack,
                    fontFamily: fontFamily,
                  ),
                  12.verticalSpace,
                  GestureDetector(
                    onTap: (){
                      Get.toNamed(VotingSecondAdminScreen.name);
                    },
                    child: CustomTextWidget(
                      text: "How it works",
                      fontWeight: FontWeight.w400,
                      fontSize: 10.sp,
                      fontColor: AppColors.greyColor200,
                      fontFamily: fontFamily,
                      textDecoration: TextDecoration.underline,
                    ),
                  ),
                  Divider(
                    color: AppColors.greyColor.withOpacity(0.3),
                    thickness: 1,
                  ),
                  8.verticalSpace,
                  ListView.builder(
                    itemCount: effectiveOptions.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, optionIndex) {
                      final option = effectiveOptions[optionIndex];
                      final nominee = option.nominee;

                      if (nominee == null) {
                        print("⚠️ No nominee data for option ${option.id}");
                        return const SizedBox.shrink();
                      }

                      return Obx(() {
                        return CircleVoteUserTile(
                          username: controller.currentUserId == nominee.id
                              ? "You"
                              : nominee.fullName ?? 'N/A',
                          profileImageUrl:
                          (nominee.profilePic?.isNotEmpty ?? false)
                              ? ApiSecrets.imageUrlFor(nominee.profilePic!)
                              : Assets.pngDp,
                          isYou: controller.currentUserId == nominee.id,
                          hasVoted: option.voters
                              ?.contains(controller.currentUserId.value) ??
                              false,
                          voteCount: option.voters?.length ?? 0,
                          onVote: () {
                            controller.voteForPoll(
                              pollId: poll.id!,
                              nomineeId: option.nomineeId!,
                            );
                          },
                          onProfileTap: () {
                            OtherUserProfileGetPage.toNamed(
                              arg: OtherUserProfileArgs(userId: nominee.id!),
                            );
                          },
                        );
                      });
                    },
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          );
        },
        onClosing: () {},
      ),
      backgroundColor: Colors.white,
    );
  }

  Future<void>  _voteForRequestChange(CirclePoll poll) async {
    print("✅ _voteMember called for poll: ${poll.id}, title: ${poll.title}");

    final fallbackOptions = controller.members
        .where((m) => m.role != "owner" && m.role != "admin")
        .map((m) => Option(
      id: m.id,
      nomineeId: m.userId?.id,
      nominee: Nominee(
        id: m.userId?.id,
        fullName: m.userId?.fullName,
        profilePic: m.userId?.profilePic,
      ),
      voters: [],
    ))
        .toList();

    final effectiveOptions =
    (poll.options == null || poll.options!.isEmpty) ? fallbackOptions : poll.options!;

    print("📊 Effective options length: ${effectiveOptions.length}");

    Get.bottomSheet(
      BottomSheet(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        ),
        constraints: const BoxConstraints.tightFor(width: double.maxFinite),
        builder: (_) {
          final requests = controller.turnChangeRequests;
          final eligibleMemberIds = controller.members
              .where((m) => m.role != "owner" && m.role != "admin")
              .map((m) => m.userId?.id)
              .whereType<String>()
              .map((id) => id.toString())
              .toSet();

          final voterIds = effectiveOptions
              .expand((opt) => opt.voters ?? [])
              .whereType<Object>()
              .map((id) => id.toString())
              .toSet();

          final validVoterIds = voterIds.intersection(eligibleMemberIds);

          final totalMembers = eligibleMemberIds.length;
          final remaining = totalMembers - validVoterIds.length;
          final remainingVotes = remaining < 0 ? 0 : remaining;

          print('totalMembers: $totalMembers');
          print('voterIds: $voterIds');
          print('validVoterIds: $validVoterIds');
          print('remainingVotes: $remainingVotes');

          return SingleChildScrollView(
            child: Padding(
              padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (remainingVotes > 0)
                    Container(
                      padding: REdgeInsets.symmetric(vertical: 4, horizontal: 8),
                      decoration: BoxDecoration(
                        color: AppColors.lightYellowColor,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: CustomTextWidget(
                        text:
                        "$remainingVotes ${remainingVotes == 1 ? "vote" : "votes"} remaining",
                        fontColor: AppColors.yellowColor,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w400,
                        fontFamily: fontFamily,
                      ),
                    ),

                  if (remainingVotes > 0) 8.verticalSpace,
                  CustomTextWidget(
                    text: poll.title ?? "Poll",
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                    fontColor: AppColors.lightBlack,
                    fontFamily: fontFamily,
                  ),
                  12.verticalSpace,
                  GestureDetector(
                    onTap: (){
                      Get.toNamed(VotingSecondAdminScreen.name);
                    },
                    child: CustomTextWidget(
                      text: "How it works",
                      fontWeight: FontWeight.w400,
                      fontSize: 10.sp,
                      fontColor: AppColors.greyColor200,
                      fontFamily: fontFamily,
                      textDecoration: TextDecoration.underline,
                    ),
                  ),
                  Divider(
                    color: AppColors.greyColor.withOpacity(0.3),
                    thickness: 1,
                  ),
                  8.verticalSpace,
                  Obx(() {
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.turnChangeRequests.length,
                      itemBuilder: (context, index) {
                        final req = controller.turnChangeRequests[index];
                        final fromUserId = req.fromUser?.id;
                        final toUserId = req.toUser?.id;

                        final fromMember = controller.members.firstWhereOrNull(
                              (m) => m.userId?.id == fromUserId,
                        );
                        final toMember = controller.members.firstWhereOrNull(
                              (m) => m.userId?.id == toUserId,
                        );

                        final fromTurn = fromMember?.turn ?? req.fromUserTurn ?? 0;
                        final toTurn = toMember?.turn ?? req.toUserTurn ?? 0;



                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: TurnChangeRequestTile(
                            fromName: controller.currentUserId.toString() == req.fromUser?.id.toString()
                                ? "You"
                                : req.fromUser?.fullName ?? "N/A",
                            fromImage: ApiSecrets.imageUrlFor(req.fromUser?.profilePic ?? ""),
                            toName: req.toUser?.fullName ?? "N/A",
                            toImage: ApiSecrets.imageUrlFor(req.toUser?.profilePic ?? ""),
                            fromTurnNumber: fromTurn,
                            toTurnNumber: toTurn,
                            onAgree: () {
                              controller.voteForChangeReq(pollId: req.pollId!, option: "Agree");
                            },
                            onDisagree: () {
                              controller.voteForChangeReq(pollId: req.pollId!, option: "Disagree");
                            },
                          ),
                        );
                      },
                    );
                  }),

                  // Obx(() {
                  //   return ListView.builder(
                  //     shrinkWrap: true,
                  //     physics: const NeverScrollableScrollPhysics(),
                  //     itemCount: controller.turnChangeRequests.length,
                  //     itemBuilder: (context, index) {
                  //       final req = controller.turnChangeRequests[index];
                  //       final fromUserId = req.fromUser?.id;
                  //       final toUserId = req.toUser?.id;
                  //       final fromTurn = req.fromUserTurn ??
                  //           controller.members
                  //               .firstWhereOrNull((m) => m.userId?.id == fromUserId)
                  //               ?.turn ??
                  //           0;
                  //
                  //       final toTurn = req.toUserTurn ??
                  //           controller.members
                  //               .firstWhereOrNull((m) => m.userId?.id == toUserId)
                  //               ?.turn ??
                  //           0;
                  //
                  //       return Padding(
                  //         padding: const EdgeInsets.only(bottom: 12.0),
                  //         child: TurnChangeRequestTile(
                  //           fromName: controller.currentUserId.toString() == req.fromUser?.id.toString()
                  //               ? "You"
                  //               : req.fromUser?.fullName ?? "N/A",
                  //           fromImage: ApiSecrets.imageUrlFor(req.fromUser?.profilePic ?? ""),
                  //           toName: req.toUser?.fullName ?? "N/A",
                  //           toImage: ApiSecrets.imageUrlFor(req.toUser?.profilePic ?? ""),
                  //           fromTurnNumber: req.fromUserTurn ?? 0,
                  //           toTurnNumber: req.toUserTurn ?? 0,
                  //           onAgree: () {
                  //             controller.voteForChangeReq(pollId: poll.id!, option: "Agree");
                  //           },
                  //           onDisagree: () {
                  //             controller.voteForChangeReq(pollId: poll.id!, option: "Disagree");
                  //           },
                  //         ),
                  //       );
                  //     },
                  //   );
                  // }),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          );
        },
        onClosing: () {},
      ),
      backgroundColor: Colors.white,
    );
  }

  AppBar _buildAppBar() {
    final isOwner = controller.isOwner;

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
            InkWell(
              onTap: () {
                Get.back();
              },
              child: SvgPicture.asset(Assets.svgBackIcon),
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Align(
                alignment: isOwner ? Alignment.center : Alignment.center,
                child: CustomTextWidget(
                  text: controller.args.circle.title.toString(),
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                  fontColor: Colors.black,
                  fontFamily: fontFamily,
                ),
              ),
            ),
            if (!isOwner) ...[
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () {
                  showReportBottomSheet(
                    title: "Report Circle",
                    reasons: reportTypes,
                    onReasonSelected: (reason) {
                      controller.reportCircle(
                        circleId: controller.args.circleId,
                        reportType: reason,
                      );
                    },
                  );
                },
                child: SvgPicture.asset(Assets.svgReport),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void showReportBottomSheet({
    required String title,
    required List<String> reasons,
    required Function(String) onReasonSelected,
  }) {
    Get.bottomSheet(
      BottomSheet(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        ),
        constraints: const BoxConstraints.tightFor(width: double.maxFinite),
        onClosing: () {},
        builder: (_) {
          return SingleChildScrollView(
            child: Padding(
              padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextWidget(
                    text: title,
                    fontWeight: FontWeight.w600,
                    fontSize: 16.sp,
                    fontColor: AppColors.lightBlack,
                    fontFamily: fontFamily,
                  ),
                  const Divider(color: AppColors.greyColor),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: reasons.length,
                    separatorBuilder: (_, __) =>
                        const Divider(color: AppColors.greyColor),
                    itemBuilder: (_, index) {
                      return GestureDetector(
                        onTap: () {
                          Get.back();
                          onReasonSelected(reasons[index]);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12.0),
                          child: CustomTextWidget(
                            text: reasons[index],
                            fontWeight: FontWeight.w400,
                            fontSize: 16.sp,
                            fontColor: AppColors.redColor,
                            fontFamily: fontFamily,
                          ),
                        ),
                      );
                    },
                  ),
                  20.verticalSpace,
                  CustomPrimaryButton(
                    buttonName: "Cancel",
                    onTap: () => Get.back(),
                    bgColor: AppColors.primaryLight,
                    borderColor: AppColors.primaryLight,
                    textColor: AppColors.white,
                  ),
                ],
              ),
            ),
          );
        },
      ),
      isScrollControlled: true,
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
