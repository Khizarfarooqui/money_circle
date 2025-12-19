import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/screens/messages_screen/controller/messages_controller.dart';
import 'package:financial_familia/screens/profile_screen/controller/profile_controller.dart';
import 'package:financial_familia/screens/profile_screen/profile_screen.dart';
import 'package:financial_familia/screens/settings_screen/controller/settings_controller.dart';
import 'package:financial_familia/screens/settings_screen/settings_screen.dart';
import '../../generated/assets.dart';
import '../../theme/app_colors.dart';
import '../create_money_circle_screen/create_money_circle_screen.dart';
import '../home_page/controller/home_controller.dart';
import '../home_page/home_screen.dart';
import '../messages_screen/messages_screen.dart';
import 'controller/dashboard_controller.dart';
import 'custom_bottom_navbar.dart';

// Get Page
class DashboardGetPage extends GetPage {
  DashboardGetPage() : super(
    name: DashboardScreen.name,
    page: () => const DashboardScreen(),
    binding: BindingsBuilder((){
      Get.put<DashboardScreenController>(DashboardScreenController());
      Get.lazyPut<SettingsController>(() => SettingsController());
      Get.lazyPut<HomeController>(() => HomeController());
      Get.lazyPut<HomeController>(() => HomeController());
      Get.lazyPut<MessagesController>(() => MessagesController());
      Get.lazyPut<ProfileController>(() => ProfileController());
    }
    ),
  );
}

class DashboardScreen extends GetView<DashboardScreenController>{
  static const String name = '/dashboard_screen';

  const DashboardScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Obx(() =>
        Scaffold(
          backgroundColor: AppColors.white,
          body: PageView(
            physics: const NeverScrollableScrollPhysics(),
            controller: controller.pageController,
            onPageChanged: (index) {
              controller.selectedIndex.value = index;
            },
            children: const [
              SettingsScreen(),
              HomeScreen(),
              HomeScreen(),
              MessagesScreen(),
              ProfileScreen(),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            backgroundColor: AppColors.primaryLight,
            shape: const CircleBorder(),
            onPressed: () {
              // FrequentFunctions.openSheet(
              //   Stack(
              //     clipBehavior: Clip.none,
              //     children: [
              //       Container(
              //         width: Get.width,
              //         padding: const EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 16),
              //         decoration: const BoxDecoration(
              //           color: AppColors.white,
              //         ),
              //         child: Column(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           mainAxisSize: MainAxisSize.min,
              //           children: [
              //             50.verticalSpace,
              //              const CustomTextWidget(
              //               text: 'Get 1 free month of Financial Familia when you invite 5 friends!',
              //               fontColor: AppColors.lightBlack,
              //               fontFamily: fontFamily,
              //               fontWeight: FontWeight.w600,
              //               fontSize: 24,
              //             ),
              //             20.verticalSpace,
              //             CustomOutlinedButton(
              //               onTap: (){
              //                 AppDialog.customAlertDialog("charlie");
              //               },
              //               text: 'Share invite link',
              //               textColor: AppColors.white,
              //               enabledColor: AppColors.primaryLight,
              //             ),
              //             20.verticalSpace,
              //             Divider(
              //               color: AppColors.greyColor.withOpacity(0.3),
              //               thickness: 1,
              //             ),
              //             const CustomTextWidget(
              //               text: 'Your invitees',
              //               fontColor: Colors.black,
              //               fontFamily: fontFamily,
              //               fontWeight: FontWeight.w500,
              //               fontSize: 16,
              //             ),
              //             12.verticalSpace,
              //             const Row(
              //               children: [
              //                 CustomTextWidget(
              //                   text: 'Active invitations',
              //                   fontColor: Colors.black,
              //                   fontFamily: fontFamily,
              //                   fontWeight: FontWeight.w400,
              //                   fontSize: 14,
              //                 ),
              //                 Spacer(),
              //                 CustomTextWidget(
              //                   text: '0',
              //                   fontColor: Colors.black,
              //                   fontFamily: fontFamily,
              //                   fontWeight: FontWeight.w700,
              //                   fontSize: 14,
              //                 ),
              //               ],
              //             ),
              //             12.verticalSpace,
              //           ],
              //         ),
              //       ),
              //       Positioned(
              //         top: -50,
              //         left: Get.width / 2 - 45,
              //         child: Container(
              //           width: 90,
              //           height: 90,
              //           decoration: BoxDecoration(
              //             color: AppColors.darkSurfaceBlue,
              //             shape: BoxShape.circle,
              //             boxShadow: [
              //               BoxShadow(
              //                 color: Colors.black.withOpacity(0.1),
              //                 blurRadius: 8,
              //                 offset: const Offset(0, 4),
              //               ),
              //             ],
              //           ),
              //           child: Center(
              //             child: Image.asset(
              //               Assets.pngShareArrow
              //             ),
              //           ),
              //         ),
              //       ),
              //     ],
              //   ),
              // );
              CreateMoneyCircleScreenGetPage.toNamed(
                arg: CreateMoneyCircleArgs(),
              );

            },
            child: SvgPicture.asset(
              Assets.svgIconPlus,
              width: 25,
              height: 25,
              color: Colors.white,
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
          bottomNavigationBar: BottomCustomNavBar(
            currentIndex: controller.selectedIndex.value,
            selectedIndex: (int index) {
              controller.selectedIndex.value = index;
              controller.pageController.animateToPage(
                index,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
          ),
        ),
    );
  }


}