import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/theme/app_colors.dart';
import 'package:financial_familia/utils/constants.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import '../../common_widgets/app_logo_widget.dart';
import '../../common_widgets/custom_outlined_button.dart';
import '../../common_widgets/title_widget.dart';
import '../../generated/assets.dart';
import '../../theme/text_styles.dart';
import '../../widgets/custom_text_widget.dart';
import '../../widgets/custom_textfield.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import 'controller/setup_account_controller.dart';


// Get Page
class SetupAccountScreenGetPage extends GetPage {
  SetupAccountScreenGetPage() : super(
      name: SetupAccountScreen.name,
      page: () => SetupAccountScreen(),
      binding: BindingsBuilder(() => Get.put<SetupAccountController>(SetupAccountController()),
      ));
}

// Screen
class SetupAccountScreen extends GetView<SetupAccountController> {

  static const String name = '/setup_account_screen';
  const SetupAccountScreen({super.key,});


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
                            const AppLogoWidget(),
                            24.verticalSpace,
                            const TitleWidget(
                              text: "Setup Account",
                            ),
                            30.verticalSpace,
                            Obx(() => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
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
                                            : null,
                                      ),
                                      child: controller.selectedImage.value == null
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
                                          "Upload profile picture",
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
                                      onTap: showImageSourceBottomSheet,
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
                                if (controller.imageError.value.isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: Text(
                                      controller.imageError.value,
                                      style: TextStyle(
                                        color: AppColors.redColor,
                                        fontSize: 12.sp,
                                        fontFamily: fontFamily,
                                      ),
                                    ),
                                  ),
                              ],
                            )),
                            20.verticalSpace,
                            CustomTextField(
                              controller: controller.fullNameTEC,
                              textFieldName: "Full name",
                              hintText: "Your name",
                              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))],
                              onChanged: (_) => controller.validateFullNameField(),
                            ),
                            Obx(() => controller.fullNameError.value.isNotEmpty
                                ? Padding(
                              padding: const EdgeInsets.only(top: 4.0, left: 8),
                              child: Text(
                                controller.fullNameError.value,
                                style: TextStyle(color: AppColors.redColor, fontSize: 12),
                              ),
                            )
                                : SizedBox.shrink()),
                            20.verticalSpace,
                            CustomTextWidget(
                              text: "Nickname or alias",
                              fontFamily: fontFamily,
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                              fontColor: AppColors.primary,
                            ),
                            CustomTextWidget(
                              text: "This is how your name will appear in circles",
                              fontFamily: fontFamily,
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                              fontColor: AppColors.greyColor,
                            ),
                            CustomTextField(
                              controller: controller.nickNameTEC,
                              hintText: "Your nickname",
                              onChanged: (_) => controller.validateNickNameField(),
                            ),
                            Obx(() => controller.nickNameError.value.isNotEmpty
                                ? Padding(
                              padding: const EdgeInsets.only(top: 4.0, left: 8),
                              child: Text(
                                controller.nickNameError.value,
                                style: TextStyle(color: AppColors.redColor, fontSize: 12),
                              ),
                            )
                                : SizedBox.shrink()),

                            20.verticalSpace,
                            CustomTextField(
                              controller: controller.emailTEC,
                              textFieldName: "Email",
                              hintText: "you@example.com",
                              onChanged: (_) => controller.validateEmail(controller.emailTEC.text),
                            ),
                            Obx(() => controller.emailError.value.isNotEmpty
                                ? Padding(
                              padding: const EdgeInsets.only(top: 4.0, left: 8),
                              child: Text(
                                controller.emailError.value,
                                style: const TextStyle(color: AppColors.redColor, fontSize: 12),
                              ),
                            )
                                : SizedBox.shrink()),

                            20.verticalSpace,
                            CustomOutlinedButton(
                              onTap: (){
                                controller.onPressContinue();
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
                  ),
                ),
              ),
            );
          },
        ),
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
