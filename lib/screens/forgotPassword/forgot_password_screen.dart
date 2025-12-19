import 'dart:developer';

import 'package:financial_familia/utils/constants.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../../common_widgets/custom_outlined_button.dart';
import '../../common_widgets/title_widget.dart';
import '../../generated/assets.dart';
import '../../theme/app_colors.dart';
import '../../widgets/custom_text_widget.dart';
import '../create_account/create_account_screen.dart';
import 'controller/forgot_password_controller.dart';

// Get Page
class ForgotPasswordScreenGetPage extends GetPage {
  ForgotPasswordScreenGetPage()
      : super(
            name: ForgotPasswordScreen.name,
            page: () => ForgotPasswordScreen(),
            binding: BindingsBuilder(
              () =>
                  Get.put<ForgotPasswordController>(ForgotPasswordController()),
            ));
}

// Screen
class ForgotPasswordScreen extends GetView<ForgotPasswordController> {
  static const String name = '/forgot_password_screen';
  const ForgotPasswordScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Form(
                    key: controller.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(Assets.pngAppLogo, width: 64, height: 34),
                        spaceH2,
                        const TitleWidget(
                          text: "Forgot Password",
                        ),
                        spaceH2,
                        20.verticalSpace,
                        CustomTextWidget(
                          text: "Phone number",
                          fontFamily: fontFamily,
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                          fontColor: AppColors.primary,
                        ),
                        Obx(() => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                IntlPhoneField(
                                    controller: controller.phoneNoTEC,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly
                                    ],
                                    decoration: InputDecoration(
                                      counterText: '',
                                      labelText: null,
                                      filled: true,
                                      fillColor: Colors.white,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide: const BorderSide(
                                            color: AppColors.greyColor),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide: const BorderSide(
                                            color: Colors.grey),
                                      ),
                                    ),
                                    initialCountryCode: 'GB',
                                  onChanged: (phone) {
                                    controller.phoneError.value = '';
                                    controller.countryCode.value = phone.countryCode;
                                    controller.phoneNumber.value = phone.number;
                                  },
                                  onSaved: (phone) {
                                    if (phone != null) {
                                      controller.countryCode.value = phone.countryCode;
                                      controller.phoneNumber.value = phone.number;
                                    }
                                  },
                                ),
                                if (controller.phoneError.value.isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: controller.phoneError.value ==
                                                    "This phone number isn’t registered, create account."
                                                ? "This phone number isn’t registered, "
                                                : controller.phoneError.value,
                                            style: TextStyle(
                                                color: AppColors.redColor,
                                                fontSize: 12.sp,
                                                fontFamily: fontFamily),
                                          ),
                                          if (controller.phoneError.value ==
                                              "This phone number isn’t registered, create account.")
                                            TextSpan(
                                              text: "create account.",
                                              style: TextStyle(
                                                  color: AppColors.lightBlack,
                                                  fontSize: 12.sp,
                                                  fontFamily: fontFamily),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {
                                                  Get.offAllNamed(
                                                      CreateAccountScreen.name);
                                                },
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                              ],
                            )),
                        spaceH1,
                      ],
                    ),
                  ),
                ),
              ),
              CustomOutlinedButton(
                onTap: () {
                  controller.onSubmit();
                },
                text: 'Continue',
                textColor: AppColors.white,
                borderColor: AppColors.lightSurfaceGray,
                enabledColor: AppColors.primaryLight,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
