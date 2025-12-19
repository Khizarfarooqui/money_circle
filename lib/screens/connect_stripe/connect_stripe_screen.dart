
import '../../common_imports.dart';
import '../../generated/assets.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/custom_text_widget.dart';
import 'controller/connect_stripe_controller.dart';

// Get Page
class ConnectStripeScreenGetPage extends GetPage {
  ConnectStripeScreenGetPage() : super(
      name: ConnectStripeScreen.name,
      page: () => const ConnectStripeScreen(),
      binding: BindingsBuilder(() => Get.put<ConnectStripeController>(ConnectStripeController()),
      ));

}

// Screen
class ConnectStripeScreen extends GetView<ConnectStripeController> {
  static const String name = '/connect_stripe_screen';

  const ConnectStripeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
          child: Obx(() {
            switch (controller.stripeState.value) {
              case StripeConnectionState.connecting:
                return _buildConnectingView();
              case StripeConnectionState.success:
                return _buildSuccessView();
              case StripeConnectionState.failed:
                return _buildFailedView();
            }
          }),
        ),
      ),
    );
  }

  Widget _buildConnectingView() {
    return Column(
      children:  [
        Image.asset(Assets.pngStr1),
        CustomTextWidget(
          text: "Your Stripe account is successfully linked!",
          fontWeight: FontWeight.w600,
          fontSize: 24.sp,
          fontColor: AppColors.greenColor,
          fontFamily: fontFamily,
        ),
        CustomTextWidget(
          text: "You can now start sending and receiving payments",
          fontWeight: FontWeight.w400,
          fontSize: 16.sp,
          fontColor: AppColors.darkGreenColor,
          fontFamily: fontFamily,
        ),
      ],
    );
  }

  Widget _buildSuccessView() {
    return Column(
      children:  [
        Image.asset(Assets.pngStr2),
        CustomTextWidget(
          text: "Failed to link your Stripe account",
          fontWeight: FontWeight.w600,
          fontSize: 24.sp,
          fontColor: AppColors.redColor,
          fontFamily: fontFamily,
        ),
      ],
    );
  }

  Widget _buildFailedView() {
    return Column(
      children:  [
        Image.asset(Assets.pngStr3),
        CustomTextWidget(
          text: "Your Stripe account is successfully linked!",
          fontWeight: FontWeight.w600,
          fontSize: 24.sp,
          fontColor: AppColors.greenColor,
          fontFamily: fontFamily,
        ),
        CustomTextWidget(
          text: "You can now start sending and receiving payments",
          fontWeight: FontWeight.w400,
          fontSize: 16.sp,
          fontColor: AppColors.darkGreenColor,
          fontFamily: fontFamily,
        ),
      ],
    );
  }
}



