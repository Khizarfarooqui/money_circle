

import 'dart:developer';

import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/screens/forgotPassword/forgot_password_screen.dart';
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
import '../../widgets/custom_checkbox_widget.dart';
import '../../widgets/custom_text_widget.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/password_text_field.dart';
import '../create_account/create_account_screen.dart';
import 'controllers/login_controller.dart';

// Get Page
class LoginScreenGetPage extends GetPage {
  LoginScreenGetPage()
      : super(
    name: LoginScreen.name,
    page: () => LoginScreen(
      args: Get.arguments as LoginArgs,
    ),
    binding: BindingsBuilder(
          () => Get.lazyPut<LoginController>(
            () => LoginController(
          args: Get.arguments as LoginArgs,
        ),
      ),
    ),
  );

  static toNamed({required LoginArgs arg}) {
    Get.toNamed(LoginScreen.name, arguments: arg);
  }
  static offAllName({required LoginArgs arg}) {
    Get.offAllNamed(LoginScreen.name, arguments: arg);
  }

}

// Argument
class LoginArgs {
  final bool fromLogout;

  LoginArgs({
    required this.fromLogout,
  });
}


// Screen
class LoginScreen extends GetView<LoginController> {
  final LoginArgs args;

  static const String name = '/login_screen';
  const LoginScreen({super.key, required this.args});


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
                            Image.asset(Assets.pngAppLogo, width: 64, height: 34),
                            spaceH2,
                            TitleWidget(
                              text: "Login to your account",
                              showBackIcon: args.fromLogout ? false : true,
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
                                IntlPhoneField  (
                                  controller: controller.phoneNoTEC,
                                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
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
                                      borderSide: const BorderSide(color: AppColors.greyColor),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: const BorderSide(color: Colors.grey),
                                    ),
                                  ),
                                  initialCountryCode: 'GB',
                                    onChanged: (phone) {
                                      controller.phoneError.value = '';
                                      controller.countryCode.value = phone.countryCode;
                                      controller.phoneNumber.value = phone.number;
                                      LocalStorageService.saveCountryCode(phone.countryCode);
                                      LocalStorageService.savePhoneNum(phone.number);
                                    },

                                    onSaved: (phone) {
                                      if (phone != null) {
                                        controller.countryCode.value = phone.countryCode;
                                        controller.phoneNumber.value = phone.number;
                                        log("login save county code: ${phone.countryCode}");
                                        LocalStorageService.saveCountryCode(phone.countryCode);
                                        LocalStorageService.savePhoneNum(phone.number);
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
                                    child: RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: controller.phoneError.value == "This phone number isn’t registered, create account."
                                                ? "This phone number isn’t registered, "
                                                : controller.phoneError.value,
                                            style: TextStyle(color: AppColors.redColor, fontSize: 12.sp, fontFamily: fontFamily),
                                          ),
                                          if (controller.phoneError.value == "This phone number isn’t registered, create account.")
                                            TextSpan(
                                              text: "create account.",
                                              style: TextStyle(
                                                color: AppColors.lightBlack,
                                                fontSize: 12.sp,
                                                fontFamily: fontFamily
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {
                                                  Get.offAllNamed(CreateAccountScreen.name); // Change to your actual sign-up route
                                                },
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),

                              ],
                            )),

                            // CustomTextField(
                            //   textFieldName: "Email",
                            //   maxLength: 200,
                            //   controller: controller.emailTEC,
                            //   hintText: 'Value',
                            //   validator: (value) => value == null || value.trim().isEmpty ? 'Enter email' : null,
                            // ),
                            Obx(
                                  () => Align(
                                alignment: Alignment.centerLeft,
                                child:
                                (controller.emailError.value
                                    .isNotNullOrEmpty())
                                    ? Text(
                                  controller.emailError.value,
                                  style: TextStyles.validationError,
                                )
                                    : noWidget,
                              ),
                            ),
                            spaceH1,

                            Obx(() {
                              return PasswordTextField(
                                controller: controller.passwordTEC,
                                hintText: "Password",
                                textFieldName: "Password",
                                obsecure: controller.obsecurePassword,
                                error: controller.passwordError(),
                                onTextChange:
                                    (_) => controller.validatePasswords(),
                              );
                            }),
                            8.verticalSpace,
                            Row(
                              children: [
                                Obx(() {
                                  return CustomCheckboxWidget(
                                    isChecked: controller.rememberMe(),
                                    text: 'Remember me',
                                    onTap: controller.rememberMe.toggle,
                                  );
                                }),
                                const Spacer(),
                                GestureDetector(
                                    onTap: () {
                                      Get.toNamed(ForgotPasswordScreen.name);
                                    },
                                    child: const CustomTextWidget(
                                      text: "Forgot password?",
                                    )),
                              ],
                            ),
                            spaceH1,
                            if(args.fromLogout)
                            Padding(
                              padding: const EdgeInsets.only(top: 16,bottom: 16,),
                              child: RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    color: AppColors.lightBlack,
                                    fontSize: 12.sp,
                                    fontFamily: fontFamily,
                                  ),
                                  children: [
                                    const TextSpan(
                                      text: "Don’t have an account? ",
                                    ),
                                    TextSpan(
                                      text: "Create account",
                                      style: const TextStyle(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          Get.toNamed(CreateAccountScreen.name);
                                        },
                                    ),
                                  ],
                                ),
                              ),
                            ),


                            const Expanded(child: noWidget),

                            /// Register Button
                            CustomOutlinedButton(
                              onTap: controller.loginWithPhonePassword,
                              text: 'Log in',
                              textColor: AppColors.white,
                              borderColor: AppColors.lightSurfaceGray,
                              enabledColor: AppColors.primaryLight,
                            ),
                            spaceH2,
                            Align(
                              alignment: Alignment.center,
                              child: Text('or continue with',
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
                                    onTap: () {},
                                    type: SocialButtonType.google,
                                  ),
                                ),
                                16.horizontalSpace,
                                Expanded(
                                  child: SocialIconButton(
                                    onTap: () {},
                                    type: SocialButtonType.apple,
                                  ),
                                ),
                              ],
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
}
