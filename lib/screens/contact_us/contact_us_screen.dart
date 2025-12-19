import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/theme/app_colors.dart';

import '../../common_widgets/custom_outlined_button.dart';
import '../../generated/assets.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/custom_text_widget.dart';
import '../../widgets/custom_textfield.dart';
import 'controller/contact_us_controller.dart';


// Get Page
class ContactUsScreenGetPage extends GetPage {
  ContactUsScreenGetPage() : super(
      name: ContactUsScreen.name,
      page: () => ContactUsScreen(),
      binding: BindingsBuilder(() => Get.put<ContactUsController>(ContactUsController()),
      ));
}

// Screen
class ContactUsScreen extends GetView<ContactUsController> {

  static const String name = '/contact_us_screen';
  const ContactUsScreen({super.key,});


  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      showShadow: true,
      titleText: "Contact us",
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
                    text: "Please be as detailed as possible, what did you expect to happen and what happened instead?",
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                    fontColor: AppColors.lightBlack,
                    fontFamily: fontFamily,
                  ),
                  12.verticalSpace,
                  Obx(
                        () => GestureDetector(
                      onTap: controller.pickImageFromGallery,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 280,
                            decoration: BoxDecoration(
                              color: AppColors.appbarBackgroundColor,
                              borderRadius: BorderRadius.circular(5),
                              image: controller.selectedImage.value != null
                                  ? DecorationImage(
                                image: FileImage(controller.selectedImage.value!),
                                fit: BoxFit.cover,
                              )
                                  : null,
                            ),
                            child: controller.selectedImage.value == null
                                ? Center(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(Assets.svgImageUpload),
                                  10.verticalSpace,
                                  CustomTextWidget(
                                    text: "Attach an image",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14.sp,
                                    fontColor: AppColors.lightBlack,
                                    fontFamily: fontFamily,
                                  ),
                                ],
                              ),
                            )
                                : null,
                          ),
                          if (controller.imageError.value.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: CustomTextWidget(
                                text: controller.imageError.value,
                                fontWeight: FontWeight.w400,
                                fontSize: 12.sp,
                                fontColor: AppColors.redColor,
                                fontFamily: fontFamily,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  16.verticalSpace,
                  CustomTextWidget(
                    text: "Type your issue",
                    fontWeight: FontWeight.w500,
                    fontSize: 12.sp,
                    fontColor: AppColors.lightBlack,
                    fontFamily: fontFamily,
                  ),
                  CustomTextField(
                    controller: controller.issueTEC,
                    hintText:  "Type here",
                    maxLines: 5,
                    bgColor: AppColors.appbarBackgroundColor,
                    borderColor: AppColors.appbarBackgroundColor,
                  ),
                  Obx(() {
                    if (controller.issueError.value.isNotEmpty) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: CustomTextWidget(
                          text: controller.issueError.value,
                          fontWeight: FontWeight.w400,
                          fontSize: 12.sp,
                          fontColor: AppColors.redColor,
                          fontFamily: fontFamily,
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  }),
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
          text: 'Send report',
          textColor: AppColors.white,
          borderColor: AppColors.lightSurfaceGray,
          enabledColor: AppColors.primaryLight,
        ),
      ),
    );
  }
}
