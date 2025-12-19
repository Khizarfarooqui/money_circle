 import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/secrets/api_secrets.dart';
import 'package:financial_familia/theme/app_colors.dart';
import 'package:financial_familia/utils/custom_scaffold.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../../common_widgets/custom_outlined_button.dart';
import '../../generated/assets.dart';
import '../../theme/text_styles.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_text_widget.dart';
import '../../widgets/custom_textfield.dart';
import 'controller/personal_information_controller.dart';


// Get Page
class PersonalInformationScreenGetPage extends GetPage {
  PersonalInformationScreenGetPage() : super(
      name: PersonalInformationScreen.name,
      page: () => const PersonalInformationScreen(),
      binding: BindingsBuilder(() => Get.put<PersonalInformationController>(PersonalInformationController()),
      ));
}

// Screen
class PersonalInformationScreen extends GetView<PersonalInformationController> {

  static const String name = '/personal_information_screen';
  const PersonalInformationScreen({super.key,});


  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      showShadow: true,
      titleText: "Personal information",
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 16.0,vertical: 24.0),
          child: SingleChildScrollView(
            child: Obx(()=>
               Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(
                          ()=> Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.grey, width: 1),
                              image: controller.selectedImage.value != null
                                  ? DecorationImage(
                                image: FileImage(controller.selectedImage.value!),
                                fit: BoxFit.cover,
                              )
                                  : controller.previousImage.value != null
                                  ? DecorationImage(
                                image: NetworkImage(ApiSecrets.imageUrlFor(controller.previousImage.value)),
                                fit: BoxFit.cover,
                              )
                                  : null,
                            ),
                            child: controller.selectedImage.value == null &&
                                controller.previousImage.value == null
                                ? const Center(
                              child: Icon(Icons.photo, size: 18, color: Colors.grey),
                            )
                                : null,
                          ),
                          12.horizontalSpace,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Change profile picture",
                                style: TextStyles.fieldLabel,
                              ),
                              8.verticalSpace,
                              Text(
                                "Maximum file size is 8 MB",
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: AppColors.greyColor,
                                  fontFamily: fontFamily,
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: controller.isEditable.value
                                ? () {
                              showImageSourceBottomSheet();
                            }
                                : null,
                            child: Container(
                              width: 50,
                              height: 60,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Center(
                                child: SvgPicture.asset(Assets.svgUpload),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    20.verticalSpace,
                    CustomTextField(
                      validator: (value) => value == null || value.trim().isEmpty ? 'This field cannot be empty' : null,
                      controller: controller.fullNameTEC,
                      textFieldName: "First or full name",
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),],
                      enabled: controller.isEditable.value,
                    ),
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
                          key: ValueKey(controller.countryIsoCode.value),
                          enabled: controller.isEditable.value,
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

                            controller.setCountryByPhone(phone.completeNumber ?? "");
                          },
                          // onChanged: (phone) {
                          //   controller.phoneError.value = '';
                          //   controller.countryIsoCode.value = phone.countryISOCode;
                          //   controller.countryCode.value = phone.countryCode;
                          //   controller.phoneNumber.value = phone.number;
                          // },
                        ),
                        // CustomPhoneField(
                        //   initialValue: controller.completePhoneNumber.value,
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
                    20.verticalSpace,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      bottomMenu: Padding(
        padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
        child: Obx(() => CustomOutlinedButton(
          height: 41,
          onTap: () {
            if (controller.isEditable.value) {
              controller.onPressEditProfile();
            } else {
              controller.isEditable.value = true;
            }
          },
          text: controller.isEditable.value ? 'Save' : 'Edit Profile',
          textColor: AppColors.white,
          borderColor: AppColors.lightSurfaceGray,
          enabledColor: AppColors.primaryLight,
        ))

      ),
    );
  }
  Future<void> showImageSourceBottomSheet() async {
    Get.bottomSheet(
      BottomSheet(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        ),
        constraints: const BoxConstraints.tightFor(width: double.maxFinite),
        builder: (_) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                decoration: const BoxDecoration(
                  color: AppColors.lightSurfaceBlue,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                  ),
                ),
                child: Padding(
                  padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
                  child: Row(
                    children: [
                      const CustomTextWidget(
                        text: "Select Image Source",
                        fontWeight: FontWeight.w400,
                        fontSize: 14.0,
                        fontColor: Colors.black,
                        fontFamily: fontFamily,
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: const CustomTextWidget(
                          text: "Cancel",
                          fontWeight: FontWeight.w400,
                          fontSize: 14.0,
                          fontColor: AppColors.redColor,
                          fontFamily: fontFamily,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Options
              InkWell(
                onTap: () {
                  Get.back();
                  controller.pickImage(ImageSource.camera);
                },
                child: const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                    "Take Photo",
                    style: TextStyle(fontSize: 16, color: Colors.black),
                  ),
                ),
              ),
              const Divider(height: 1, color: Colors.grey),

              InkWell(
                onTap: () {
                  Get.back();
                  controller.pickImage(ImageSource.gallery);
                },
                child: const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                    "Choose from Gallery",
                    style: TextStyle(fontSize: 16, color: Colors.black),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          );
        },
        onClosing: () {},
      ),
      backgroundColor: Colors.white,
    );
  }
}
