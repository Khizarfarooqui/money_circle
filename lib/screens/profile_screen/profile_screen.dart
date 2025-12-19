import 'package:financial_familia/screens/delete_account/delete_account_screen.dart';
import 'package:financial_familia/screens/notification_screen/notification_screen.dart';
import 'package:financial_familia/screens/personal_information/personal_information_screen.dart';
import 'package:financial_familia/theme/app_colors.dart';
import '../../common_imports.dart';
import '../../common_widgets/custom_outlined_button.dart';
import '../../dialogs/app_dialogs.dart';
import '../../generated/assets.dart';
import '../../secrets/api_secrets.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../utils/frequent_functions.dart';
import '../../widgets/custom_text_widget.dart';
import '../choose_your_plan/choose_your_plan_screen.dart';
import '../profile_customisation/profile_customisation_screen.dart';
import '../subscription_plan/subscription_plan_screen.dart';
import 'controller/profile_controller.dart';

// Get Page
class ProfileScreenGetPage extends GetPage {
  ProfileScreenGetPage()
      : super(
    name: ProfileScreen.name,
    page: () => const ProfileScreen(),
    binding: BindingsBuilder(() => Get.put<ProfileController>(ProfileController())),
  );
}

// Screen
class ProfileScreen extends GetView<ProfileController> {
  static const String name = '/profile_screen';
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      showShadow: true,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProfileCard(),
                24.verticalSpace,
                CustomTextWidget(
                  text: "Account",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  fontColor: AppColors.lightBlack,
                ),
                12.verticalSpace,
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.appbarBackgroundColor,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Column(
                    children: [
                      _buildOptionTile("Personal information", () => Get.toNamed(PersonalInformationScreen.name)),
                      const Divider(),
                      _buildOptionTile("Invite friends", () {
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
                                        final link = controller.referalCode ?? "";
                                        final textController = TextEditingController(text: link);
                                        AppDialog.customAlertDialog(
                                            userName: controller.userNameTEC ?? "",
                                            imagePath: controller.imagePath ?? "",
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
                      },),
                      const Divider(),
                      _buildOptionTile("Profile customisation", () => Get.toNamed(ProfileCustomisationScreen.name)),
                      const Divider(),
                      _buildOptionTile("Delete my account", () => Get.toNamed(DeleteAccountScreen.name)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    final badge = (controller.savedPlanTitle?.trim().isNotEmpty ?? false)
        ? controller.savedPlanTitle!
        : 'Bronze';
    return Container(
      decoration: BoxDecoration(
        color: AppColors.appbarBackgroundColor,
        borderRadius: BorderRadius.circular(8.0),
      ),
      padding: REdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAdmin(
            imageUrl: controller.selectedImage.value?.path ?? '',
            name: controller.fullNameTEC.text,
            email: controller.emailTEC.text,
            badge: controller.savedPlanTitle,
          ),
          15.verticalSpace,
          CustomOutlinedButton(
            height: 41,
            onTap: () {
              Get.toNamed(SubscriptionPlanScreen.name);
              // ChooseYourPlanScreenGetPage.toNamed(
              //   arg: ChooseYourPlanArgs(currentPlanTitle: controller.savedPlanTitle),
              // );
            },
            text: 'Upgrade',
            textColor: AppColors.lightBlack,
            borderColor: AppColors.darkSurfaceBlue,
            enabledColor: AppColors.darkSurfaceBlue,
          ),
        ],
      ),
    );
  }

  Widget _buildOptionTile(String title, VoidCallback onTap) {
    return Column(
      children: [
        Padding(
          padding: REdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: GestureDetector(
            onTap: onTap,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: CustomTextWidget(
                    text: title,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    fontColor: AppColors.greyColor400,
                  ),
                ),
                SvgPicture.asset(Assets.svgRightArrow),
              ],
            ),
          ),
        ),
      ],
    );
  }

}
Widget _imageWidget(String imageUrl) {
  return Image.network(
    ApiSecrets.imageUrlFor(imageUrl),
    width: 48,
    height: 48,
    fit: BoxFit.cover,
    // Loader while image loads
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
    // Fallback if image fails
    errorBuilder: (_, __, ___) => _defaultAvatar(),
  );
}

// Widget _imageWidget(String imageUrl) {
//     return Image.network(
//       "${ApiSecrets.imageUrlFor(imageUrl)}",
//       width: 48,
//       height: 48,
//       fit: BoxFit.cover,
//       errorBuilder: (_, __, ___) => _defaultAvatar(),
//     );
// }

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
  required String email,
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
          CustomTextWidget(
            text: email,
            fontSize: 12.sp,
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
            onTap: () {
              Get.toNamed(NotificationScreen.name);
            },
            child: SvgPicture.asset(
              Assets.svgNotification,
              width: 24,
              height: 24,
            ),
          ),
        ],
      ),
    ),
  );
}
