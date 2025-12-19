import 'package:financial_familia/screens/notification_screen/notification_screen.dart';
import 'package:financial_familia/theme/app_colors.dart';
import 'package:financial_familia/utils/constants.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:financial_familia/widgets/custom_text_widget.dart';
import '../../common_imports.dart';
import '../../common_widgets/custom_outlined_button.dart';
import '../../dialogs/app_dialogs.dart';
import '../../generated/assets.dart';
import '../../models/response/dashboard/dashboard_data.dart';
import '../../utils/custom_scaffold.dart';
import '../../utils/frequent_functions.dart';
import '../../widgets/circle_card_widget.dart';
import '../../widgets/custom_textfield.dart';
import '../circle_page/circle_screen.dart';
import '../create_money_circle_screen/create_money_circle_screen.dart';
import 'controller/home_controller.dart';

// Get Page
class HomeScreenGetPage extends GetPage {
  HomeScreenGetPage()
    : super(
        name: HomeScreen.name,
        page: () => const HomeScreen(),
        binding: BindingsBuilder(
          () => Get.put<HomeController>(HomeController()),
        ),
      );
}

// Screen
class HomeScreen extends GetView<HomeController> {
  static const String name = '/home_screen';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: false,
      showShadow: true,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: RefreshIndicator(
            onRefresh: () async {
              await controller.getDashboard();
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Container(
                height: Get.height * 0.2,
                width: Get.width,
                decoration: BoxDecoration(
                  color: AppColors.lightGreenColor,
                  borderRadius: BorderRadius.circular(8.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      offset: const Offset(2, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    /// Left logo
                    Positioned(
                      left: -20,
                      top: 0,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          onTap: () {
                          },
                          child: Image.asset(
                            Assets.pngLogoDesign,
                            height: 104,
                            width: 180,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
            
                    /// Right images
                    Positioned(
                      top: 10,
                      right: 0,
                      bottom: 0,
                      child: Stack(
                        children: [
                          Container(
                            width: 96,
                            height: 96,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: AssetImage(Assets.pngImg2),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Obx(() {
                            final isGold = controller.subscriptionTitle.value == "Gold";
                            return Positioned(
                              bottom: -10,
                              left: 5,
                              child: GestureDetector(
                                onTap: isGold ? null : () => controller.getAdvertise(),
                                behavior: HitTestBehavior.opaque,
                                child: Container(
                                  width: 96,
                                  height: 96,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        isGold ? Assets.pngImg1 : Assets.pngAdLink,
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                    Padding(
                      padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CustomTextWidget(
                            text: "Invite your friends",
                            fontWeight: FontWeight.w600,
                            fontSize: 16.sp,
                            fontColor: AppColors.darkGreenColor,
                            fontFamily: fontFamily,
                          ),
                          8.verticalSpace,
                          SizedBox(
                            width: Get.width * 0.7,
                            child: CustomTextWidget(
                              text:
                              "Start money circles with your friends & family, meet your financial goals",
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                              fontColor: AppColors.darkGreenColor,
                              fontFamily: fontFamily,
                            ),
                          ),
                          16.verticalSpace,
                          Align(
                            alignment: Alignment.centerLeft,
                            child: GestureDetector(
                              onTap: () {
                                FrequentFunctions.openSheet(
                                  Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      Container(
                                        width: Get.width,
                                        padding: const EdgeInsets.only(
                                          top: 40,
                                          left: 16,
                                          right: 16,
                                          bottom: 16,
                                        ),
                                        decoration: const BoxDecoration(
                                          color: AppColors.white,
                                        ),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            50.verticalSpace,
                                            const CustomTextWidget(
                                              text:
                                              'Get 1 free month of Financial Familia when you invite 5 friends!',
                                              fontColor: AppColors.lightBlack,
                                              fontFamily: fontFamily,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 24,
                                            ),
                                            20.verticalSpace,
                                            CustomOutlinedButton(
                                              onTap: () {
                                                final link = controller.referalCode.value ?? "";
                                                final textController = TextEditingController(text: link);
                                                AppDialog.customAlertDialog(
                                                    userName: controller.userNameTEC.value,
                                                    imagePath: controller.imagePath.value,
                                                    textController: textController
                                                );
                                              },
                                              text: 'Share invite link',
                                              textColor: AppColors.white,
                                              enabledColor: AppColors.primaryLight,
                                            ),
                                            20.verticalSpace,
                                            Divider(
                                              color: AppColors.greyColor.withOpacity(0.3),
                                              thickness: 1,
                                            ),
                                            const CustomTextWidget(
                                              text: 'Your invitees',
                                              fontColor: Colors.black,
                                              fontFamily: fontFamily,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 16,
                                            ),
                                            12.verticalSpace,
                                            const Row(
                                              children: [
                                                CustomTextWidget(
                                                  text: 'Active invitations',
                                                  fontColor: Colors.black,
                                                  fontFamily: fontFamily,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 14,
                                                ),
                                                Spacer(),
                                                CustomTextWidget(
                                                  text: '0',
                                                  fontColor: Colors.black,
                                                  fontFamily: fontFamily,
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 14,
                                                ),
                                              ],
                                            ),
                                            12.verticalSpace,
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        top: -50,
                                        left: Get.width / 2 - 45,
                                        child: Container(
                                          width: 90,
                                          height: 90,
                                          decoration: BoxDecoration(
                                            color: AppColors.darkSurfaceBlue,
                                            shape: BoxShape.circle,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black.withOpacity(0.1),
                                                blurRadius: 8,
                                                offset: const Offset(0, 4),
                                              ),
                                            ],
                                          ),
                                          child: Center(
                                            child: Image.asset(
                                              Assets.pngShareArrow,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.greenColor,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: AppColors.darkGreenColor,
                                  ),
                                ),
                                child: CustomTextWidget(
                                  text: "Invite",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColor: AppColors.white,
                                  fontFamily: fontFamily,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
                16.verticalSpace,
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: ()=> FocusScope.of(context).unfocus(),
                  child: Row(
                    children: [
                      Expanded(
                        child: Obx(() {
                          return CustomTextField(
                            focusNode: controller.circleLinkFocus,
                            bgColor: AppColors.white,
                            controller: controller.circleLinkTEC,
                            hintText: 'Paste money circle link',
                            suffixIcon: controller.circleLink.value.isNotEmpty
                                ? GestureDetector(
                              onTap: () {
                                controller.circleLinkTEC.clear();
                                controller.circleLink.value = '';
                              },
                              child: const Icon(Icons.clear, color: Colors.grey, size: 20),
                            )
                                : null,
                          );
                        }),
                      ),
                      8.horizontalSpace,

                      GestureDetector(
                        onTap: () async {
                          final link = controller.circleLinkTEC.text.trim();
                          final circle = controller.dashboardCircle.value;
                          final inviter = controller.dashboardCircle.value?.members
                              ?.firstWhereOrNull((m) => m.role?.toLowerCase() == 'owner');
                          final inviterName = inviter?.userId?.fullName ?? "-";
                          final inviterImage = inviter?.userId?.profilePic?.isNotEmpty == true
                              ? inviter!.userId!.profilePic!
                              : Assets.svgUser;

                          if (link.isEmpty) {
                            "Please enter circle link".showErrorToast();
                            return;
                          }
                          final bool isValidLink = link.startsWith("http") ||
                              link.contains("financialfamilia/circle/");

                          if (!isValidLink) {
                            "Invalid link format. Please enter a valid money circle link.".showErrorToast();
                            return;
                          }
                          final success = await controller.getCircleByUrl(url: link);
                          // await controller.getCircleByUrl(url: link);
                          controller.circleLinkFocus.unfocus();
                          if(success) {
                            AppDialog.showCircleActionDialog(
                              isLeaving: false,
                              inviterName: inviterName,
                              circleName: controller.circleTitle.value.isEmpty
                                  ? "-"
                                  : controller.circleTitle.value,
                              status: controller.circleStatus.value.isEmpty
                                  ? "-"
                                  : controller.circleStatus.value,
                              totalAmount: controller.circleTotalAmount.value
                                  .isEmpty ? "-" : controller.circleTotalAmount
                                  .value,
                              monthlyAmount: controller.circleTurnAmount.value
                                  .isEmpty
                                  ? "-"
                                  : (double.tryParse(
                                  controller.circleTurnAmount.value)
                                  ?.toStringAsFixed(2)
                                  ?? controller.circleTurnAmount.value),
                              frequency: controller.circleType.value.isEmpty
                                  ? "-"
                                  : controller.circleType.value,
                              dateRange: controller.circleDateRange.isEmpty
                                  ? "-"
                                  : controller.circleDateRange,
                              description: "Accept the invite to view more money circle details, including next payin and your turn.",
                              imagePath: inviterImage,
                              onCardTap: () {
                                if (controller.dashboardCircle.value != null) {
                                  CircleScreenGetPage.toNamed(
                                    arg: CircleScreenArgs(
                                      circle: controller.dashboardCircle
                                          .value ?? DashboardCircle(),
                                      circleId: controller.circleId.value,
                                    ),
                                  );
                                } else {
                                  print("dashboardCircle is null");
                                }
                              },
                              onJoinTap: () {
                                final inviteLink = controller.dashboardCircle
                                    .value?.inviteLink;
                                if (inviteLink != null &&
                                    inviteLink.isNotEmpty) {
                                  controller.acceptInviteLink(
                                      inviteLink: inviteLink);
                                  Get.back();
                                  controller.getDashboard();
                                } else {
                                  "Invite link not found".showErrorToast();
                                }
                              },

                            );
                          }
                        },
                        child: Container(
                          height: 45,
                          alignment: Alignment.center,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.darkGreenColor),
                          ),
                          child: CustomTextWidget(
                            text: "Join with link",
                            fontWeight: FontWeight.w600,
                            fontSize: 16.sp,
                            fontColor: AppColors.white,
                            fontFamily: fontFamily,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                8.verticalSpace,
                  Divider(
                    color: AppColors.greyColor.withOpacity(0.3),
                    thickness: 1,
                  ),
                  8.verticalSpace,
                   Row(
                    children: [
                      const CustomTextWidget(
                        text: "Your money circles",
                        fontWeight: FontWeight.w600,
                        fontSize: 16.0,
                        fontColor: AppColors.primaryLight,
                        fontFamily: fontFamily,
                      ),
                      Spacer(),
                      Obx(() => CustomTextWidget(
                        text: "${controller.activeCircles.length} active",
                        fontWeight: FontWeight.w400,
                        fontSize: 16.0,
                        fontColor: AppColors.greyColor,
                        fontFamily: fontFamily,
                      )),
                    ],
                  ),
                  8.verticalSpace,
                  Obx(() {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// ------------------ Active Circles ------------------
                        if (controller.activeCircles.isNotEmpty) ...[
                          // const CustomTextWidget(
                          //   text: "Active Circles",
                          //   fontWeight: FontWeight.w600,
                          //   fontSize: 16.0,
                          //   fontColor: AppColors.primaryLight,
                          //   fontFamily: fontFamily,
                          // ),
                          // 12.verticalSpace,
                          // ListView.builder(
                          //   shrinkWrap: true,
                          //   physics: const NeverScrollableScrollPhysics(),
                          //   itemCount: controller.activeCircles.length,
                          //   itemBuilder: (context, index) {
                          //     final circle = controller.activeCircles[index];
                          //     final isOwner = circle.members?.any(
                          //           (m) => m.role?.toLowerCase() == "owner" &&
                          //           m.userId?.id?.toString() == controller.currentUserId.value,
                          //     ) ?? false;
                          //
                          //     return Padding(
                          //       padding: const EdgeInsets.only(bottom: 12.0),
                          //       child: CircleCardWidget(
                          //         circleName: circle.title ?? '',
                          //         totalAmount: "${circle.amount}",
                          //         monthlyAmount: circle.turnAmount ?? 0.0,
                          //         startLabel: controller.formatMonthYear(circle.startDate),
                          //         endLabel: controller.formatMonthYear(circle.endDate),
                          //         nextPayIn: controller.formatMonthYear(circle.nextPayinDate),
                          //         duration: circle.totalTurns,
                          //         completedCount: controller.getCompletedCount(
                          //           DateTime.parse(circle.startDate ?? DateTime.now().toString()),
                          //           circle.type ?? "",
                          //           circle.totalTurns ?? 0,
                          //         ),
                          //         myTurn: circle.members
                          //             ?.firstWhereOrNull(
                          //               (e) => e.userId?.id.toString() == controller.currentUserId.value,
                          //         )
                          //             ?.turn,
                          //         frequency: circle.type ?? '',
                          //         onViewTap: () {
                          //           CircleScreenGetPage.toNamed(
                          //             arg: CircleScreenArgs(circle: circle, circleId: circle.id ?? ""),
                          //           );
                          //         },
                          //         onEditTap: () {
                          //           CreateMoneyCircleScreenGetPage.toNamed(
                          //             arg: CreateMoneyCircleArgs(circle: circle, isEdit: true),
                          //           );
                          //         },
                          //         showEdit: isOwner,
                          //         status: "active",
                          //       ),
                          //     );
                          //   },
                          // ),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: controller.activeCircles.reversed.length,
                            itemBuilder: (context, index) {
                              final circles = controller.activeCircles.reversed.toList();
                              final circle = circles[index];
                              final isOwner = circle.members?.any(
                                    (m) =>
                                m.role?.toLowerCase() == "owner" &&
                                    m.userId?.id?.toString() == controller.currentUserId.value,
                              ) ?? false;

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12.0),
                                child: CircleCardWidget(
                                  circleName: circle.title ?? '',
                                  totalAmount: "${circle.amount}",
                                  monthlyAmount: circle.turnAmount ?? 0.0,
                                  startLabel: controller.formatMonthYear(circle.startDate),
                                  endLabel: controller.formatMonthYear(circle.endDate),
                                  nextPayIn: controller.formatMonthYear(circle.nextPayinDate),
                                  duration: circle.totalTurns,
                                  completedCount: circle.currentTurn ?? 0,
                                  // completedCount: controller.getCompletedCount(
                                  //   DateTime.parse(circle.startDate ?? DateTime.now().toString()),
                                  //   circle.type ?? "",
                                  //   circle.totalTurns ?? 0,
                                  // ),
                                  myTurn: circle.members
                                      ?.firstWhereOrNull(
                                        (e) => e.userId?.id.toString() == controller.currentUserId.value,
                                  )
                                      ?.turn,
                                  frequency: circle.type ?? '',
                                  onViewTap: () {
                                    CircleScreenGetPage.toNamed(
                                      arg: CircleScreenArgs(circle: circle, circleId: circle.id ?? ""),
                                    );
                                  },
                                  onEditTap: () {
                                    CreateMoneyCircleScreenGetPage.toNamed(
                                      arg: CreateMoneyCircleArgs(circle: circle, isEdit: true),
                                    );
                                  },
                                  showEdit: isOwner,
                                  status: "active",
                                ),
                              );
                            },
                          ),
                          24.verticalSpace,
                        ] else ...[
                          Center(
                            child: CustomTextWidget(
                              text: "You don’t have any active money circles yet, join or create a money circle to get started.",
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                              fontColor: AppColors.lightBlack,
                              fontFamily: fontFamily,
                            ),
                          ),
                          24.verticalSpace,
                        ],

                        /// ------------------ History Circles ------------------
                        if (controller.historyCircles.isNotEmpty) ...[
                          const CustomTextWidget(
                            text: "History",
                            fontWeight: FontWeight.w600,
                            fontSize: 16.0,
                            fontColor: AppColors.primaryLight,
                            fontFamily: fontFamily,
                          ),
                          12.verticalSpace,
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: controller.historyCircles.length,
                            itemBuilder: (context, index) {
                              final circle = controller.historyCircles[index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: CircleCardWidget(
                                  circleName: circle.title ?? '',
                                  totalAmount: "${circle.amount}",
                                  monthlyAmount: double.tryParse("${circle.turnAmount}") ?? 0,
                                  startLabel: controller.formatMonthYear(circle.startDate),
                                  endLabel: controller.formatMonthYear(circle.endDate),
                                  duration: circle.totalTurns,
                                  completedCount: circle.totalTurns ?? 0,
                                  myTurn: circle.members
                                      ?.firstWhereOrNull(
                                        (e) => e.userId?.id.toString() == controller.currentUserId.value,
                                  )
                                      ?.turn,
                                  onViewTap: () {
                                    CircleScreenGetPage.toNamed(
                                      arg: CircleScreenArgs(circle: circle, circleId: circle.id ?? ""),
                                    );
                                  },
                                  onEditTap: null,
                                  frequency: circle.type ?? "",
                                  status: "finished",
                                  showEdit: false,
                                ),
                              );
                            },
                          ),
                        ],
                      ],
                    );
                  }),


                  //       ],
                  //     ],
                  //   );
                  // }),
            
            
                ],
              ),
            ),
          ),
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
          border: Border(bottom: BorderSide(color: Colors.grey, width: 2)),
        ),
      ),
      title: Padding(
        padding: REdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          children: [
            Image.asset(
              Assets.pngAppLogo,
              width: 64,
              height: 34,
            ),

            const Spacer(),

            Obx(() {
              final count = controller.unreadCount.value;
              return InkWell(
                onTap: () async {
                  await Get.toNamed(NotificationScreen.name);
                  controller.getUnreadCount();
                },
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    SvgPicture.asset(
                      Assets.svgNotification,
                      width: 24,
                      height: 24,
                    ),
                    if (count > 0)
                      Positioned(
                        right: -4,
                        top: -4,
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                          child: Center(
                            child: Text(
                              count.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

}

// AppBar _buildAppBar() {
//   return AppBar(
//     automaticallyImplyLeading: false,
//     backgroundColor: AppColors.appbarBackgroundColor,
//     surfaceTintColor: AppColors.appbarBackgroundColor,
//     elevation: 0,
//     centerTitle: false,
//     toolbarHeight: 66,
//     titleSpacing: 0,
//     flexibleSpace: Container(
//       decoration: const BoxDecoration(
//         border: Border(bottom: BorderSide(color: Colors.grey, width: 2)),
//       ),
//     ),
//     title: Padding(
//       padding: REdgeInsets.symmetric(horizontal: 16.0),
//       child: Row(
//         children: [
//           GestureDetector(
//             onTap: () => Get.back(),
//             child: Image.asset(Assets.pngAppLogo, width: 64, height: 34),
//           ),
//           const Spacer(),
//           InkWell(
//             onTap: () {
//               Get.toNamed(NotificationScreen.name);
//             },
//             child: SvgPicture.asset(
//               Assets.svgNotification,
//               width: 24,
//               height: 24,
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }
