import 'dart:io';
import 'package:financial_familia/screens/change_password/change_password_screen.dart';
import 'package:financial_familia/screens/contact_us/contact_us_screen.dart';
import 'package:financial_familia/screens/login/login_screen.dart';
import 'package:financial_familia/screens/notification_screen/notification_screen.dart';
import 'package:financial_familia/screens/terms&condition/terms_condition_screen.dart';
import 'package:financial_familia/theme/app_colors.dart';
import '../../common_imports.dart';
import '../../common_widgets/custom_outlined_button.dart';
import '../../dialogs/app_dialogs.dart';
import '../../generated/assets.dart';
import '../../secrets/api_secrets.dart';
import '../../services/local_storage_service.dart';
import '../../theme/scaffold_color.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/custom_text_widget.dart';
import '../add_account/add_account_screen.dart';
import '../linked_payment_method/linked_payment_method_screen.dart';
import '../subscription_plan/subscription_plan_screen.dart';
import 'controller/settings_controller.dart';

// Get Page
class SettingsScreenGetPage extends GetPage {
  SettingsScreenGetPage()
      : super(
    name: SettingsScreen.name,
    page: () => const SettingsScreen(),
    binding: BindingsBuilder(() => Get.put<SettingsController>(SettingsController())),
  );
}

// Screen
class SettingsScreen extends GetView<SettingsController> {
  static const String name = '/settings_screen';
  const SettingsScreen({super.key});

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
                CustomTextWidget(
                  text: "Security",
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
                      _buildOptionTile("Change password", () => Get.toNamed(ChangePasswordScreen.name)),
                   ],
                  ),
                ),
                24.verticalSpace,
                CustomTextWidget(
                  text: "Payment",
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
                      _buildOptionTile("Linked payment methods", () => Get.toNamed(LinkedPaymentMethodScreen.name)),
                      const Divider(),

                      _buildOptionTile("My Stripe account", () => Get.toNamed(AddAccountScreen.name)),
                      const Divider(),

                      _buildOptionTile("Subscription plan", () => Get.toNamed(SubscriptionPlanScreen.name)),
                    ],
                  ),
                ),
                24.verticalSpace,
                CustomTextWidget(
                  text: "Support",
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
                      _buildOptionTile("Contact us", () => Get.toNamed(ContactUsScreen.name)),
                      const Divider(),

                      _buildOptionTile("Terms and conditions", () =>  TermsConditionGetPage.toNamed(
                          arg: TermsConditionArgs(isButtonVisible: false))),
                      const Divider(),
                      _buildOptionTile(
                        "Log out",
                            () {
                          AppDialog.alertAndLogout(() async {
                            await LocalStorageService.clearToken();
                            await LocalStorageService.clearSavedCredentials();
                            await LocalStorageService.clear;
                            Get.find<ColorTheme>().resetColor();
                            LoginScreenGetPage.offAllName(
                                arg: LoginArgs(fromLogout: true));
                          });
                        },
                      ),


                    ],
                  ),
                ),
                24.verticalSpace,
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
            onTap: () {},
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
