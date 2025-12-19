import 'dart:developer';

import 'package:financial_familia/theme/app_colors.dart';
import '../../common_imports.dart';
import '../../generated/assets.dart';
import '../../secrets/api_secrets.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/circle_card_widget.dart';
import '../../widgets/custom_text_widget.dart';
import '../../widgets/finished_circle_widget.dart';
import '../circle_page/circle_screen.dart';
import '../create_money_circle_screen/create_money_circle_screen.dart';
import 'controller/other_user_profile_controller.dart';

// Get Page
class OtherUserProfileGetPage extends GetPage {
  OtherUserProfileGetPage()
      : super(
      name: OtherUserProfileScreen.name,
      page: () => OtherUserProfileScreen(
        args: Get.arguments as OtherUserProfileArgs,
      ),
      binding: BindingsBuilder(
            () => Get.put<OtherUserProfileController>( OtherUserProfileController(
          args: Get.arguments as OtherUserProfileArgs,
        ),
              tag: (Get.arguments as OtherUserProfileArgs).userId,
            ),

      ));

  static toNamed({required OtherUserProfileArgs arg}) {
    Get.toNamed(OtherUserProfileScreen.name, arguments: arg);
  }
}

// Argument
class OtherUserProfileArgs {
  final String userId;
  OtherUserProfileArgs({required this.userId});
}


// Screen
class OtherUserProfileScreen extends StatelessWidget {
  final OtherUserProfileArgs args;
  final controller = Get.find<OtherUserProfileController>(tag: (Get.arguments as OtherUserProfileArgs).userId,);
  static const String name = '/other_user_profile_screen';
   OtherUserProfileScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      showShadow: true,
      titleText: "Profile",
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                24.verticalSpace,
                _buildProfileCard(),
                24.verticalSpace,
                CustomTextWidget(
                  text: "Circles you’re in together",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  fontColor: AppColors.lightBlack,
                ),
                24.verticalSpace,
                Obx(() {
                  if (controller.circles.isEmpty) {
                    return Center(
                      child: CustomTextWidget(
                        text: "No circles to show",
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                        fontColor: AppColors.lightBlack,
                        fontFamily: fontFamily,
                      ),
                    );
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.circles.length,
                    itemBuilder: (context, index) {
                      final circle = controller.circles[index];
                      final isOwner = circle.members?.any(
                            (m) => m.role?.toLowerCase() == "owner" &&
                            m.userId?.id?.toString() == controller.currentUserId.value,
                      ) ?? false;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: CircleCardWidget(
                          circleName: circle.title ?? '',
                          totalAmount: "${circle.amount}",
                          monthlyAmount: circle.turnAmount ?? 0.0,
                          startLabel: controller.formatMonthYear(circle.startDate),
                          endLabel: controller.formatMonthYear(circle.endDate),
                          nextPayIn: controller.formatMonthYear(circle.nextPayinDate),
                          duration: circle.totalTurns,
                          completedCount: controller.getCompletedCount(
                            DateTime.parse(circle.startDate ?? DateTime.now().toString()),
                            circle.type ?? "",
                            circle.totalTurns ?? 0,
                          ),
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

                          status: circle.status?.toLowerCase() == "completed"
                              ? "finished"
                              : "active",
                        ),
                      );
                    },
                  );
                }),

              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return Obx(() {
      if (controller.fullName.value.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      final badge = controller.planTitle.value.isNotEmpty
          ? controller.planTitle.value
          : 'Bronze';

      return Container(
        decoration: BoxDecoration(
          color: AppColors.appbarBackgroundColor,
          borderRadius: BorderRadius.circular(8.0),
        ),
        padding: REdgeInsets.symmetric(vertical: 16.0,horizontal: 16.0),
        child: _buildAdmin(
          imageUrl: controller.profilePic.value.isNotEmpty
              ? ApiSecrets.imageUrlFor(controller.profilePic.value)
              : Assets.pngDp,
          name: controller.fullName.value,
          badge: badge,
          rating: controller.rating.value,
        ),
      );
    });
  }


}

Widget _imageWidget(String imageUrl) {
  return Image.network(
    imageUrl,
    width: 48,
    height: 48,
    fit: BoxFit.cover,
    loadingBuilder: (context, child, loadingProgress) {
      if (loadingProgress == null) return child;
      return const SizedBox(
        width: 48,
        height: 48,
        child: Center(
          child: SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.grey,
            ),
          ),
        ),
      );
    },
    errorBuilder: (_, __, ___) => _defaultAvatar(),
  );
}


Widget _defaultAvatar() {
  return Image.asset(
    Assets.pngDp,
    width: 48,
    height: 48,
    fit: BoxFit.cover,
  );
}

Widget _buildAdmin({
  required String imageUrl,
  required String name,
  required int rating,
  String? badge,
}) {
  final displayBadge = (badge?.trim().isNotEmpty ?? false) ? badge!.trim() : 'Bronze';

  Color badgeColor;
  switch (displayBadge.toLowerCase()) {
    case 'gold':
      badgeColor = AppColors.yellowColor;
      break;
    case 'silver':
      badgeColor = AppColors.greyColor;
      break;
    case 'bronze':
      badgeColor = AppColors.greyColor;
      break;
    default:
      badgeColor = AppColors.greyColor;
  }

  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Stack(
        clipBehavior: Clip.none,
        children: [
          ClipOval(
            child: _imageWidget(imageUrl),
          ),
          Positioned(
            bottom: -10,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                constraints: const BoxConstraints(minWidth: 40),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: badgeColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: FittedBox(
                  child: CustomTextWidget(
                    text: displayBadge,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w400,
                    fontFamily: fontFamily,
                    fontColor: AppColors.lightBlack,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      8.horizontalSpace,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextWidget(
            text: name,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            fontFamily: fontFamily,
            fontColor: AppColors.lightBlack,
          ),
          4.verticalSpace,
          Row(
            children: List.generate(
              rating,
                  (index) => Padding(
                padding: const EdgeInsets.only(right: 2.0),
                child: SvgPicture.asset(
                  Assets.svgStar,
                  width: 14,
                  height: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    ],
  );
}

