import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/theme/app_colors.dart';

import '../../common_widgets/custom_outlined_button.dart';
import '../../dialogs/app_dialogs.dart';
import '../../generated/assets.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/custom_text_widget.dart';
import 'controller/my_stripe_account_controller.dart';


// Get Page
class MyStripeAccountScreenGetPage extends GetPage {
  MyStripeAccountScreenGetPage() : super(
      name: MyStripeAccountScreen.name,
      page: () => const MyStripeAccountScreen(),
      binding: BindingsBuilder(() => Get.put<MyStripeAccountController>(MyStripeAccountController()),
      ));
}

// Screen
class MyStripeAccountScreen extends GetView<MyStripeAccountController> {
  static const String name = '/my_stripe_account_screen';
  const MyStripeAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      showShadow: true,
      titleText: "My Stripe account",
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
          child: SingleChildScrollView(
            child: Obx(() {
              final isConnected = controller.isConnected.value;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Image.asset(
                      Assets.pngStr1,
                    ),
                  ),
                  16.verticalSpace,
                  isConnected ?
                  CustomTextWidget(
                    text: "Your connected account",
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    fontColor: AppColors.lightBlack,
                  ):
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTextWidget(
                        text: "No account connected",
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        fontColor: AppColors.lightBlack,
                      ),
                      8.verticalSpace,
                      CustomTextWidget(
                        text: "To start receiving and sending payment link your stripe account.",
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: AppColors.lightBlack,
                      ),
                      16.verticalSpace,
                      CustomTextWidget(
                        text: "What to expect",
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        fontColor: AppColors.lightBlack,
                      ),
                      8.verticalSpace,
                      CustomTextWidget(
                        text:
                        "• You’ll be redirected to Stripe\n"
                            "• Login to your Stripe account, or create an account if you don’t have one\n"
                            "• Approve necessary permissions to access your account\n"
                            "• If authorization is successful, you’ll be redirected back to Financial Familia to start sending and receiving payments",
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: AppColors.lightBlack,
                      ),

                    ],
                  ),
                  8.verticalSpace,
                  if (isConnected)
                    CustomTextWidget(
                      text: "carolina.perez@gmail.com",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      fontColor: AppColors.lightBlack,
                    ),
                ],
              );
            }),
          ),
        ),
      ),
      bottomMenu: Obx(() {
        final isConnected = controller.isConnected.value;
        return Padding(
          padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
          child: CustomOutlinedButton(
            height: 41,
            onTap: () {
              if (isConnected) {
                AppDialog.disconnectedStripeDialog(onTap: () { controller.toggleConnection(); });

              } else {
              }
            },
            text: isConnected ? 'Disconnect Stripe' : 'Continue',
            textColor: AppColors.white,
            borderColor: isConnected ? AppColors.redColor : AppColors.lightSurfaceGray,
            enabledColor:
            isConnected ? AppColors.redColor : AppColors.primaryLight,
          ),
        );
      }),
    );
  }
}

