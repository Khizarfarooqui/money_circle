import 'package:financial_familia/theme/app_colors.dart';
import '../../common_imports.dart';
import '../../generated/assets.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/custom_text_widget.dart';
import 'controller/successful_invite_controller.dart';

// Get Page
class SuccessfulInviteScreenGetPage extends GetPage {
  SuccessfulInviteScreenGetPage()
      : super(
    name: SuccessfulInviteScreen.name,
    page: () => const SuccessfulInviteScreen(),
    binding: BindingsBuilder(() =>
        Get.put<SuccessfulInviteController>(SuccessfulInviteController())),
  );
}

// Screen
class SuccessfulInviteScreen extends GetView<SuccessfulInviteController> {
  static const String name = '/successful_invite_screen';
  const SuccessfulInviteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  Assets.svgFirework,
                ),
                24.verticalSpace,
                 CustomTextWidget(
                  text: 'Successfully invited 5 friends',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                   fontColor: AppColors.darkGreenColor,
                   fontFamily: fontFamily,
                ),
                8.verticalSpace,

                 CustomTextWidget(
                  text: 'You’re enjoying 1 free month of\nFinancial Familia!',
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                  fontColor: AppColors.darkGreenColor,
                  textAlign: TextAlign.center,
                  fontFamily: fontFamily,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
