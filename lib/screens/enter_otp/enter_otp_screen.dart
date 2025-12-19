import 'dart:developer';

import 'package:financial_familia/utils/constants.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../common_widgets/app_logo_widget.dart';
import '../../common_widgets/title_widget.dart';
import '../../models/response/forgotPasswordOtpResponse/verify_otp_response.dart';
import '../../theme/app_colors.dart';
import '../../utils/enum/otp_for.dart';
import '../../widgets/custom_primary_button.dart';
import 'controller/enter_otp_controller.dart';

const String _otpScreenRoute = '/otp_screen';

// ------Get Page------
class OtpGetPage extends GetPage {
  OtpGetPage()
      : super(
    name: _otpScreenRoute,
    page: () => const OtpScreen(),
    binding: BindingsBuilder.put(
            () => OtpController(Get.arguments as OtpScreenArgs)),
  );

  static Future toNamed({required OtpScreenArgs arguments}) async {
    await Get.toNamed(_otpScreenRoute, arguments: arguments);
  }
}

// ------Argument------
class OtpScreenArgs {
  final String phoneNumber;
  final String countryCode;
  final OtpFor otpFor;
  final Function(dynamic? responseData) onSubmit;

  OtpScreenArgs({
    required this.phoneNumber,
    required this.countryCode,
    required this.otpFor,
    required this.onSubmit,
  });
}

// ------Screen------
class OtpScreen extends GetView<OtpController> {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      // appBar: AppBarNoTitle(),
      body: Padding(
        padding: REdgeInsets.symmetric(horizontal: 16),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              30.verticalSpace,
              const AppLogoWidget(),
              24.verticalSpace,
              const TitleWidget(
                text: "Enter OTP",
              ),
              30.verticalSpace,
              LayoutBuilder(builder: (_, c) {
                final gap = 12.w;
                final gapAll = 12.w * (OtpController.otpLength - 1);
                final fieldSize = ((c.maxWidth - gapAll) / OtpController.otpLength) * 0.8;
          
                return ObxValue((RxString error) {
                  final errMsg = error();
                  return PinCodeTextField(
                    enablePinAutofill: true,
                    autoDisposeControllers: false,
                    keyboardType: TextInputType.number,
                    controller: controller.otpFieldEditingController,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    length: OtpController.otpLength,
                    appContext: context,
                    cursorColor: Colors.grey.shade500,
                    textStyle: TextStyle(
                      color: (errMsg.isNotEmpty)
                          ? AppColors.redColor
                          : AppColors.primary,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: fontFamily,
                    ),
                    cursorHeight: 32.r,
                    separatorBuilder: (_, i) => SizedBox(width: gap),
                    pinTheme: PinTheme.defaults(
                      fieldHeight: fieldSize,
                      fieldWidth: fieldSize,
                      borderWidth: 0.5,
                      activeBorderWidth: 1,
                      inactiveBorderWidth: 0.5,
                      errorBorderWidth: 0.5,
                      errorBorderColor: AppColors.redColor,
                      selectedBorderWidth: 1,
                      borderRadius:
                      const BorderRadius.all(Radius.circular(5.0)).r,
                      inactiveColor: AppColors.greyColor,
                      activeColor: (errMsg.isNotEmpty)
                          ? AppColors.redColor
                          : AppColors.primary,
                      selectedColor: (errMsg.isNotEmpty)
                          ? AppColors.redColor
                          : AppColors.primary,
                      disabledColor: AppColors.greyColor,
                      shape: PinCodeFieldShape.box,
                    ),
                    onChanged: controller.onOtpTextChange,
                  );
                }, controller.errorMessage);
              }),
              Obx(
                    () => controller.errorMessage.value.isNotEmpty
                    ? Text(
                  controller.errorMessage.value,
                  style: TextStyle(color: Colors.red, fontSize: 13.sp),
                )
                    : const SizedBox(),
              ),
              24.verticalSpace,
              Obx(() {
                return controller.isOtpIncorrect.value
                    ? Text(
                  "Incorrect OTP",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontFamily: fontFamily,
                    fontWeight: FontWeight.w400,
                    color: Colors.red,
                  ),
                )
                    : RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontFamily: fontFamily,
                      fontWeight: FontWeight.w400,
                      color: AppColors.lightBlack,
                    ),
                    children: [
                      const TextSpan(text: "Didn’t receive OTP? "),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.baseline,
                        baseline: TextBaseline.alphabetic,
                        child: GestureDetector(
                          onTap: controller.showResend.value
                              ? () {
                            log("Tapped resend");
                            controller.resendOTP();
                          }
                              : null,
                          child: Text(
                            "Send again",
                            style: TextStyle(
                              color: controller.showResend.value
                                  ? Get.theme.primaryColor
                                  : AppColors.greyColor,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
              40.verticalSpace,
              CustomPrimaryButton(
                  buttonName: "Continue",
                  onTap: controller.onPressContinue,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
