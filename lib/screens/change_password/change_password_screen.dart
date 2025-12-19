import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/theme/app_colors.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../../common_widgets/custom_outlined_button.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/custom_phone_field.dart';
import '../../widgets/custom_text_widget.dart';
import '../../widgets/custom_textfield.dart';
import 'controller/change_password_controller.dart';


// Get Page
class ChangePasswordScreenGetPage extends GetPage {
  ChangePasswordScreenGetPage() : super(
      name: ChangePasswordScreen.name,
      page: () => const ChangePasswordScreen(),
      binding: BindingsBuilder(() => Get.put<ChangePasswordController>(ChangePasswordController()),
      ));
}

// Screen
class ChangePasswordScreen extends GetView<ChangePasswordController> {

  static const String name = '/change_password_screen';
  const ChangePasswordScreen({super.key,});


  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      showShadow: true,
      titleText: "Change password",
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 16.0,vertical: 24.0),
          child: SingleChildScrollView(
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextWidget(
                    text: "Please enter your registered email address to send you a one time password.",
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                    fontColor: AppColors.lightBlack,
                    fontFamily: fontFamily,
                  ),
                  20.verticalSpace,
                  // CustomTextField(
                  //   controller: controller.phoneNoTEC,
                  //   textFieldName: "Phone number",
                  //   enabled: false,
                  // ),
                  Obx(() => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IntlPhoneField(
                        enabled: false,
                        key: ValueKey(controller.countryIsoCode.value),
                        controller: controller.phoneNoTEC,
                        initialCountryCode: controller.countryIsoCode.value,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        decoration: InputDecoration(
                          counterText: '',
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
                        onChanged: (phone) {
                          controller.phoneError.value = '';
                          controller.countryIsoCode.value = phone.countryISOCode;
                          controller.countryCode.value = phone.countryCode;
                          controller.phoneNumber.value = phone.number;
                        },
                      ),

                      // IntlPhoneField(
                      //   enabled: false,
                      //   controller: controller.phoneNoTEC,
                      //   inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      //   decoration: InputDecoration(
                      //     counterText: '',
                      //     labelText: null,
                      //     filled: true,
                      //     fillColor: Colors.white,
                      //     border: OutlineInputBorder(
                      //       borderRadius: BorderRadius.circular(10),
                      //     ),
                      //     enabledBorder: OutlineInputBorder(
                      //       borderRadius: BorderRadius.circular(10),
                      //       borderSide: const BorderSide(color: AppColors.greyColor),
                      //     ),
                      //     focusedBorder: OutlineInputBorder(
                      //       borderRadius: BorderRadius.circular(10),
                      //       borderSide: const BorderSide(color: Colors.grey),
                      //     ),
                      //   ),
                      //   initialCountryCode: controller.countryCode.value,
                      //   onChanged: (phone) {
                      //     controller.phoneError.value = '';
                      //     controller.countryCode.value = phone.countryCode;
                      //     controller.phoneNumber.value = phone.number;
                      //   },
                      //   // onChanged: (phone) {
                      //   //   controller.phoneError.value = '';
                      //   //   controller.completePhoneNumber.value = phone.completeNumber;
                      //   // },
                      //   onSaved: (phone) {
                      //     controller.completePhoneNumber.value = phone?.completeNumber ?? '';
                      //   },
                      // ),
                      // CustomPhoneField(
                      //   initialValue: controller.completePhoneNumber.value,
                      //   enabled: false,
                      //   onChanged: (value) {
                      //     controller.completePhoneNumber.value = value;
                      //   },
                      // ),
                      if (controller.phoneError.value.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            controller.phoneError.value,
                            style: TextStyle(color: AppColors.redColor, fontSize: 12),
                          ),
                        ),
                    ],
                  )),
                  // CustomTextField(
                  //   textFieldName: "Email address",
                  //   controller: controller.emailTEC,
                  //   hintText:  "value",
                  //   validator: (v) => controller.validateEmail(v ?? ''),
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomMenu: Padding(
        padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
        child: CustomOutlinedButton(
          height: 41,
          onTap: (){
            controller.onPressContinue();
          },
          text: 'Continue',
          textColor: AppColors.white,
          borderColor: AppColors.lightSurfaceGray,
          enabledColor: AppColors.primaryLight,
        ),
      ),
    );
  }
}
