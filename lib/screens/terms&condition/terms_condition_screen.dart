import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../common_widgets/common_button.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/custom_text_widget.dart';
import 'controller/terms_condition_controller.dart';

// Get Page
class TermsConditionGetPage extends GetPage {
  TermsConditionGetPage()
      : super(
      name: TermsConditionScreen.name,
      page: () => TermsConditionScreen(
        args: Get.arguments as TermsConditionArgs,
      ),
      binding: BindingsBuilder(
            () => Get.lazyPut<TermsConditionController>(() => TermsConditionController(
          args: Get.arguments as TermsConditionArgs,
        )),
      ));

  static toNamed({required TermsConditionArgs arg}) {
    Get.toNamed(TermsConditionScreen.name, arguments: arg);
  }
}

// Argument
class TermsConditionArgs {
  final bool isButtonVisible;

  TermsConditionArgs({
    required this.isButtonVisible,
  });
}

// Screen
class TermsConditionScreen extends GetView<TermsConditionController> {
  final TermsConditionArgs args;

  static const String name = '/termsCondition_screen';
  const TermsConditionScreen({super.key, required this.args});


  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      showShadow: true,
      titleText: "Terms & Condition",
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 12.0),
          child: SingleChildScrollView(
            controller: controller.scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextWidget(
                  text: "Lorem ipsum dolor",
                  fontFamily: fontFamily,
                  fontWeight: FontWeight.w500,
                  fontSize: 16.sp,
                ),
                14.verticalSpace,
                CustomTextWidget(
                  text:
                  "It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for 'lorem ipsum' will uncover many web sites still in their infancy.",
                  fontFamily: fontFamily,
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                ),
                34.verticalSpace,
                CustomTextWidget(
                  text: "Lorem ipsum dolor",
                  fontFamily: fontFamily,
                  fontWeight: FontWeight.w500,
                  fontSize: 16.sp,
                ),
                14.verticalSpace,
                CustomTextWidget(
                  text:
                  "It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for 'lorem ipsum' will uncover many web sites still in their infancy.",
                  fontFamily: fontFamily,
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                ),
                14.verticalSpace,
                CustomTextWidget(
                  text:
                  "It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for 'lorem ipsum' will uncover many web sites still in their infancy.",
                  fontFamily: fontFamily,
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                ),
                14.verticalSpace,
                CustomTextWidget(
                  text:
                  "It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for 'lorem ipsum' will uncover many web sites still in their infancy.",
                  fontFamily: fontFamily,
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                ),
                14.verticalSpace,
                CustomTextWidget(
                  text:
                  "It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for 'lorem ipsum' will uncover many web sites still in their infancy.",
                  fontFamily: fontFamily,
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                ),
                28.verticalSpace,
              ],
            ),
          ),
        ),
      ),
      bottomMenu: args.isButtonVisible
          ? Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        color: AppColors.appbarBackgroundColor,
        child: Column(
          mainAxisSize: MainAxisSize.min, // auto height
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 12.0,
                  color: Colors.black,
                  fontFamily: fontFamily,
                ),
                children: [
                   TextSpan(
                    text:
                    "By clicking Accept, I acknowledge that I have read and agree to Financial Familia’s Terms and Conditions. ",
                     style:  TextStyle(
                       fontSize: 14.sp,
                     ),
                  ),
                  TextSpan(
                    text: "[Download Terms and Conditions Here]",
                    style:  TextStyle(
                      decoration: TextDecoration.underline,
                      color: AppColors.greyColor300,
                      fontSize: 14.sp,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        controller.onDownloadTerms();
                      },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12.0),
            Obx(() => CommonButton(
              onTap: () {
                if (controller.isAtBottom.value) {
                  controller.onAccept();
                }
                // Else do nothing
              },
              text: 'Accept',
              enabledColor: controller.isAtBottom.value
                  ? AppColors.primary
                  : AppColors.greyColor300,
              textColor: AppColors.white,
            )),
            16.verticalSpace,
          ],
        ),
      )
          : const SizedBox.shrink(),

    );
  }
}
