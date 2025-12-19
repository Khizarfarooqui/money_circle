
import 'package:financial_familia/screens/voting_second_admin/voting_second_admin_screen.dart';
import 'package:financial_familia/widgets/circle_user_tile.dart';
import '../../common_imports.dart';
import '../../common_widgets/custom_outlined_button.dart';
import '../../dialogs/app_dialogs.dart';
import '../../generated/assets.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/circle_vote_user_tile.dart';
import '../../widgets/custom_text_widget.dart';
import '../../widgets/progress_timeline.dart';
import '../create_money_circle_screen/create_money_circle_screen.dart';
import 'controller/in_a_circle_controller.dart';

// Get Page
class InACircleScreenGetPage extends GetPage {
  InACircleScreenGetPage() : super(
      name: InACircleScreen.name,
      page: () => const InACircleScreen(),
      binding: BindingsBuilder(() => Get.put<InACircleController>(InACircleController()),
      ));

}

// Screen
class InACircleScreen extends GetView<InACircleController> {
  static const String name = '/in_a_circle_screen';

  const InACircleScreen({super.key});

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
            child: Column(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        CustomTextWidget(
                          text: "£20,000",
                          fontWeight: FontWeight.w600,
                          fontSize: 16.0,
                          fontColor: Colors.black,
                          fontFamily: fontFamily,
                        ),
                        Spacer(),
                        CustomTextWidget(
                          text: "£2,500 ",
                          fontWeight: FontWeight.w700,
                          fontSize: 12.0,
                          fontColor: Colors.black,
                          fontFamily: fontFamily,
                        ),
                        CustomTextWidget(
                          text: "Monthly",
                          fontWeight: FontWeight.w400,
                          fontSize: 12.0,
                          fontColor: Colors.black,
                          fontFamily: fontFamily,
                        ),
                      ],
                    ),
                    12.verticalSpace,
                    Obx(() => ProgressTimeline(
                      duration: controller.duration.value,
                      completedCount: 2,
                      myTurn: 0,
                      startLabel: "Sep 2024",
                      endLabel: "Dec 2024",
                      showNowIndicator: false,
                      showMyTurnPointer: true,
                      pointerIndex: 5, frequency: '',
                    )),
                    12.verticalSpace,
                    const CustomTextWidget(
                      text: "Next pay-in: March 15th, 2024",
                      fontWeight: FontWeight.w400,
                      fontSize: 10.0,
                      fontColor: AppColors.lightBlack,
                      fontFamily: fontFamily,
                    ),
                    8.verticalSpace,
                    Divider(
                      color: AppColors.greyColor.withOpacity(0.3),
                      thickness: 1,
                    ),
                    8.verticalSpace,
                    const Row(
                      children: [
                        CustomTextWidget(
                          text: "Polls",
                          fontWeight: FontWeight.w600,
                          fontSize: 16.0,
                          fontColor: Colors.black,
                          fontFamily: fontFamily,
                        ),
                        Spacer(),
                        CustomTextWidget(
                          text: "1 ",
                          fontWeight: FontWeight.w700,
                          fontSize: 12.0,
                          fontColor: AppColors.greyColor,
                          fontFamily: fontFamily,
                        ),
                        CustomTextWidget(
                          text: "active polls",
                          fontWeight: FontWeight.w400,
                          fontSize: 12.0,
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
                      child:  Padding(
                        padding: REdgeInsets.symmetric(vertical: 14.0, horizontal: 14.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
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
                            CustomTextWidget(
                              text: "Choose from members who should be a second admin.",
                              fontWeight: FontWeight.w400,
                              fontSize: 16.sp,
                              fontColor: AppColors.lightBlack,
                              fontFamily: fontFamily,
                            ),
                            14.verticalSpace,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(
                                  child: GestureDetector(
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
                                ),
                                Expanded(
                                  child: CustomOutlinedButton(
                                    height: 44,
                                    onTap: _voteMember,
                                    text: 'Vote',
                                    textColor: AppColors.white,
                                    borderColor: AppColors.lightSurfaceGray,
                                    enabledColor: AppColors.primaryLight,
                                  ),
                                ),
                              ],
                            ),

                          ],
                        ),
                      ),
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
                      child:  Padding(
                        padding: REdgeInsets.symmetric(vertical: 14.0, horizontal: 14.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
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
                            CustomTextWidget(
                              text: "Choose from members who should be a second admin.",
                              fontWeight: FontWeight.w400,
                              fontSize: 16.sp,
                              fontColor: AppColors.lightBlack,
                              fontFamily: fontFamily,
                            ),
                            14.verticalSpace,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(
                                  child: CustomOutlinedButton(
                                    height: 44,
                                    onTap: (){},
                                    text: 'Close voting',
                                    textColor: AppColors.white,
                                    borderColor: AppColors.redColor,
                                    enabledColor: AppColors.redColor,
                                  ),
                                ),
                                8.horizontalSpace,
                                Expanded(
                                  child: CustomOutlinedButton(
                                    height: 44,
                                    onTap: (){},
                                    text: 'View',
                                    textColor: AppColors.white,
                                    borderColor: AppColors.lightSurfaceGray,
                                    enabledColor: AppColors.primaryLight,
                                  ),
                                ),
                              ],
                            ),

                          ],
                        ),
                      ),
                    ),
                    8.verticalSpace,
                    Divider(
                      color: AppColors.greyColor.withOpacity(0.3),
                      thickness: 1,
                    ),
                    8.verticalSpace,
                    const Row(
                      children: [
                        CustomTextWidget(
                          text: "Members",
                          fontWeight: FontWeight.w600,
                          fontSize: 16.0,
                          fontColor: Colors.black,
                          fontFamily: fontFamily,
                        ),
                        Spacer(),
                        CustomTextWidget(
                          text: "8 ",
                          fontWeight: FontWeight.w700,
                          fontSize: 12.0,
                          fontColor: AppColors.greyColor,
                          fontFamily: fontFamily,
                        ),
                        CustomTextWidget(
                          text: "active polls",
                          fontWeight: FontWeight.w400,
                          fontSize: 12.0,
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
                  _buildAdmin(
                    imageUrl: Assets.pngDp,
                    role: 'Circle owner',
                    name: 'Aliza Hoskins',
                  ),
                ],
              ),
            ),
                    8.verticalSpace,
                    CustomTextWidget(
                      text: "All members",
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                      fontColor: Colors.black,
                      fontFamily: fontFamily,
                    ),
                    8.verticalSpace,
            ListView.builder(
              itemCount: controller.users.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final user = controller.users[index];
                return CircleUserTile(
                  username: user['username'],
                  profileImageUrl: user['profileImageUrl'],
                  isYou: user['isYou'],
                  isCircleOwner: user['isCircleOwner'],
                  isSecondAdmin: false,
                  joinedDate: "",
                  rating: 3,
                  onProfileTap: () {  },
                );
              },
            ),
                    30.verticalSpace,
                    Column(
                      children: [
                        CustomOutlinedButton(
                          height: 41,
                          onTap: (){
                            // Get.toNamed(CreateMoneyCircleScreen.name);
                          },
                          text: 'Message group',
                          textColor: AppColors.white,
                          borderColor: AppColors.lightSurfaceGray,
                          enabledColor: AppColors.primaryLight,
                        ),
                        8.verticalSpace,
                        CustomOutlinedButton(
                          height: 41,
                          onTap: (){
                            AppDialog.showCircleActionDialog(
                              isLeaving: false,
                              inviterName: "Charlie",
                              circleName: "Christmas presents",
                              status: "Active",
                              totalAmount: "12,000",
                              monthlyAmount: "3,000",
                              frequency: "Monthly",
                              dateRange: "March 2024 - December 2024",
                              description: "Accept the invite to view more money circle details...",
                              imagePath: '',
                              onCardTap: () {  },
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
                ),

              ],
            ),
          )
        ),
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
          child: Image.asset(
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
                borderRadius: BorderRadius.circular(18),
              ),
              child: CustomTextWidget(
                text: role,
                fontColor: AppColors.darkGreenColor,
                fontSize: 10.sp,
                fontWeight: FontWeight.w400,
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {
                Get.back();
              },
              child: SvgPicture.asset(
                Assets.svgBackIcon,
              ),
            ),
             CustomTextWidget(
              text: "Christmas presents",
              fontWeight: FontWeight.w600,
              fontSize: 16.sp,
              fontColor: Colors.black,
              fontFamily: fontFamily,
            ),
            GestureDetector(
              onTap: () => Get.back(),
              child: SvgPicture.asset(Assets.svgReport),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _voteMember() async {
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
                  Container (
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
                  CustomTextWidget(
                    text: "Choose from members who should be a second admin.",
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                    fontColor: AppColors.lightBlack,
                    fontFamily: fontFamily,
                  ),
                  12.verticalSpace,
                  CustomTextWidget(
                    text: "How it works",
                    fontWeight: FontWeight.w400,
                    fontSize: 10.sp,
                    fontColor: AppColors.greyColor200,
                    fontFamily: fontFamily,
                    textDecoration: TextDecoration.underline,
                  ),
                  Divider(
                    color: AppColors.greyColor.withOpacity(0.3),
                    thickness: 1,
                  ),
                  8.verticalSpace,
                  ListView.builder(
                    itemCount: controller.users.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final user = controller.users[index];
                      return CircleVoteUserTile(
                        username: "Alex",
                        profileImageUrl: Assets.pngDp,
                        isYou: false,
                        hasVoted: false,
                        voteCount: 0,
                        onVote: () {
                        }, onProfileTap: () {  },
                      );
                    },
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



