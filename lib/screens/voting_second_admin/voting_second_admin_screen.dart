import '../../common_imports.dart';
import '../../common_widgets/custom_outlined_button.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/custom_text_widget.dart';
import 'controller/voting_second_admin_controller.dart';

// Get Page
class VotingSecondAdminScreenGetPage extends GetPage {
  VotingSecondAdminScreenGetPage() : super(
      name: VotingSecondAdminScreen.name,
      page: () => const VotingSecondAdminScreen(),
      binding: BindingsBuilder(() => Get.put<VotingSecondAdminController>(VotingSecondAdminController()),
      ));

}

// Screen
class VotingSecondAdminScreen extends GetView<VotingSecondAdminController> {
  static const String name = '/voting_second_admin_screen';

  const VotingSecondAdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextWidget(
                  text: "Voting for a second admin",
                  fontWeight: FontWeight.w600,
                  fontSize: 24.sp,
                  fontColor: AppColors.primary,
                  fontFamily: fontFamily,
                ),
                12.verticalSpace,
                CustomTextWidget(
                  text: '• You’ll be able to see all members (except the admin) of the circle',
                  fontFamily: fontFamily,
                  fontColor: AppColors.lightBlack,
                  fontWeight: FontWeight.w400,
                  fontSize: 16.sp,
                ),
                CustomTextWidget(
                  text: '• You can vote for yourself or any member that you think can take over in case the circle admin can’t manage the circle.',
                  fontFamily: fontFamily,
                  fontColor: AppColors.lightBlack,
                  fontWeight: FontWeight.w400,
                  fontSize: 16.sp,
                ),
                CustomTextWidget(
                  text: '• Only vote for someone you personally know or is trustworthy!',
                  fontFamily: fontFamily,
                  fontColor: AppColors.lightBlack,
                  fontWeight: FontWeight.w400,
                  fontSize: 16.sp,
                ),
                CustomTextWidget(
                  text: '• Once all the votes are in, the admin will confirm or deny the member’s decision.',
                  fontFamily: fontFamily,
                  fontColor: AppColors.lightBlack,
                  fontWeight: FontWeight.w400,
                  fontSize: 16.sp,
                ),
                CustomTextWidget(
                  text: '• Your circle will be set a second admin.',
                  fontFamily: fontFamily,
                  fontColor: AppColors.lightBlack,
                  fontWeight: FontWeight.w400,
                  fontSize: 16.sp,
                ),
                CustomTextWidget(
                  text: '• Sit back, relax, and wait for your turn!',
                  fontFamily: fontFamily,
                  fontColor: AppColors.lightBlack,
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                ),

              ],
            )
          )
        ),
      ),
      bottomMenu: Padding(
        padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
        child: CustomOutlinedButton(
          height: 44,
          onTap: (){
            Get.back();
          },
          text: 'Got it',
          textColor: AppColors.white,
          borderColor: AppColors.lightSurfaceGray,
          enabledColor: AppColors.primaryLight,
        ),
      ),
    );
  }
}



