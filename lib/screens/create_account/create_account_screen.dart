

import 'dart:developer';
import 'dart:io';

import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/theme/app_colors.dart';
import 'package:financial_familia/utils/constants.dart';
import 'package:financial_familia/utils/extensions/object_extension.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../../common_widgets/custom_outlined_button.dart';
import '../../common_widgets/social_icon_button.dart';
import '../../common_widgets/title_widget.dart';
import '../../generated/assets.dart';
import '../../services/local_storage_service.dart';
import '../../theme/text_styles.dart';
import '../../utils/enum/social_button_type.dart';
import '../../widgets/custom_phone_field.dart';
import '../../widgets/custom_text_widget.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/password_text_field.dart';
import '../login/login_screen.dart';
import 'controller/create_account_controller.dart';

// Get Page
class CreateAccountScreenGetPage extends GetPage {
  CreateAccountScreenGetPage()
    : super(
        name: CreateAccountScreen.name,
        page: () => CreateAccountScreen(),
        binding: BindingsBuilder(
          () => Get.put<CreateAccountController>(CreateAccountController()),
        ),
      );
}

// Screen
class CreateAccountScreen extends GetView<CreateAccountController> {
  static const String name = '/create_account_screen';
  const CreateAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: SizedBox(
                    width: double.infinity,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                        vertical: verticalPadding,
                      ),
                      child: Form(
                        key: controller.formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              Assets.pngAppLogo,
                              width: 64,
                              height: 34,
                            ),
                            spaceH2,
                            const TitleWidget(
                              text: "Create Account",
                              showBackIcon: true,
                            ),
                            spaceH2,
                            // CustomTextField(
                            //   textFieldName: "Email address",
                            //   controller: controller.emailTEC,
                            //   hintText:  "value",
                            //   validator: (v) => controller.validateEmail(v ?? ''),
                            // ),
                            20.verticalSpace,
                            CustomTextWidget(
                              text: "Phone number",
                              fontFamily: fontFamily,
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                              fontColor: AppColors.primary,
                            ),
                            Obx(
                              () => Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // CustomPhoneField(
                                  //   onChanged: (value) {
                                  //     controller.completePhoneNumber.value = value;
                                  //   },
                                  // ),
                                  IntlPhoneField(
                                    controller: controller.phoneNoTEC,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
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
                                          color: AppColors.greyColor,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide: const BorderSide(
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                      initialCountryCode: 'GB',
                                      onChanged: (phone) {
                                    controller.phoneError.value = '';
                                    controller.completePhoneNumber.value = phone.completeNumber;
                                    // controller.countryCode.value = phone.countryCode;
                                    controller.phoneNumber.value = phone.number;
                                    log("number: ${phone.number}");
                                    log("code: ${phone.countryCode}");
                                  },

                                  onSaved: (phone) {
                                        if (phone != null) {
                                          controller.countryCode.value = phone.countryCode;
                                          controller.phoneNumber.value = phone.number;

                                          // LocalStorageService.saveCountryCode(phone.countryCode);
                                          // LocalStorageService.savePhoneNum(phone.number);
                                        }
                                      }
                                    // onChanged: (phone) {
                                    //   controller.phoneError.value = '';
                                    //   controller.completePhoneNumber.value = phone.completeNumber;
                                    // },
                                    // onSaved: (phone) {
                                    //   controller.completePhoneNumber.value = phone?.completeNumber ?? '';
                                    // },
                                  ),

                                  if (controller.phoneError.value.isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4),
                                      child: Text(
                                        controller.phoneError.value,
                                        style: TextStyle(
                                          color: AppColors.redColor,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            Obx(
                              () => Align(
                                alignment: Alignment.centerLeft,
                                child:
                                    (controller.emailError.value
                                            .isNotNullOrEmpty())
                                        ? Text(
                                          controller.emailTextError.value,
                                          style: TextStyles.validationError,
                                        )
                                        : noWidget,
                              ),
                            ),
                            spaceH1,
                            Obx(
                              () => PasswordTextField(
                                controller: controller.passwordTEC,
                                hintText: "Password",
                                textFieldName: "Password",
                                obsecure: controller.obsecurePassword,
                                error: controller.passwordError.value,
                                onTextChange:
                                    (_) => controller.validatePasswordField(),
                              ),
                            ),
                            8.verticalSpace,
                            Text(
                              passwordCriteria,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: const Color(0xFF898989),
                              ),
                            ),
                            20.verticalSpace,
                            Obx(() {
                              return PasswordTextField(
                                controller: controller.confirmPasswordTEC,
                                hintText: "Password",
                                textFieldName: "Confirm password",
                                obsecure: controller.obsecureConfirmPassword,
                                error: controller.confirmPasswordError(),
                                onTextChange:
                                    (_) => controller.validateConfirmPasswordField(),
                              );
                            }),
                            20.verticalSpace,
                            CustomTextField(
                              textFieldName: "Referral code (optional)",
                              controller: controller.refCodeTEC,
                              hintText: "value",
                            ),
                            spaceH2,

                            /// Fills the remaining space
                            const Expanded(child: noWidget),

                            /// Register Button
                            CustomOutlinedButton(
                              onTap: controller.onSubmit,
                              text: 'Register',
                              textColor: AppColors.white,
                              borderColor: AppColors.lightSurfaceGray,
                              enabledColor: AppColors.primaryLight,
                            ),
                            spaceH2,
                            Align(
                              alignment: Alignment.center,
                              child: Text(
                                'or continue with',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: AppColors.lightBlack,
                                  fontFamily: fontFamily,
                                ),
                              ),
                            ),
                            spaceH2,
                            Row(
                              children: [
                                Expanded(
                                  child: SocialIconButton(
                                    onTap: controller.loginWithGoogle,
                                    type: SocialButtonType.google,
                                  ),
                                ),
                                if (Platform.isIOS)
                                16.horizontalSpace,
                                if (Platform.isIOS)
                                Expanded(
                                  child: SocialIconButton(
                                    onTap: controller.loginWithApple,
                                    type: SocialButtonType.apple,
                                  ),
                                ),
                              ],
                            ),
                            spaceH4,
                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                text:
                                    'By using Bark & Rescue you agree to our ',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: AppColors.lightSurfaceGray,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'Terms & Conditions ',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: Colors.grey.shade600,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: fontFamily,
                                    ),
                                  ),
                                  TextSpan(
                                    text: 'and ',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: Colors.grey.shade600,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  TextSpan(
                                    text: 'Privacy policy ',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: Colors.grey.shade600,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  TextSpan(
                                    text: 'of our company.',
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: AppColors.lightSurfaceGray,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  _gotoLogin() {
    // Get.offAllNamed(OnBoardingScreen.name);
    LoginScreenGetPage.toNamed(
        arg: LoginArgs(fromLogout: false));
  }
}
