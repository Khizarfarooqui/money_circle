import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/dialogs/app_dialogs.dart';
import 'package:financial_familia/theme/app_colors.dart';

import '../../common_widgets/custom_outlined_button.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/custom_text_widget.dart';
import '../../widgets/custom_textfield.dart';
import 'controller/delete_account_controller.dart';


// Get Page
class DeleteAccountScreenGetPage extends GetPage {
  DeleteAccountScreenGetPage() : super(
      name: DeleteAccountScreen.name,
      page: () => const DeleteAccountScreen(),
      binding: BindingsBuilder(() => Get.put<DeleteAccountController>(DeleteAccountController()),
      ));
}

// Screen
class DeleteAccountScreen extends GetView<DeleteAccountController> {

  static const String name = '/delete_account_screen';
  const DeleteAccountScreen({super.key,});


  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      showShadow: true,
      titleText: "Delete account",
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
                    text: "We’re sorry to see you go. We would love to get your feedback so we can improve Financial Familia in the future.",
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                    fontColor: AppColors.lightBlack,
                    fontFamily: fontFamily,
                  ),
                  12.verticalSpace,
                  CustomTextField(
                    textFieldName: 'Any feedback is appreciated!',
                    isOptional: true,
                    controller: controller.feedbackTEC,
                    hintText:  "Please leave comments here",
                    maxLines: 6,
                    bgColor: AppColors.appbarBackgroundColor,
                    borderColor: AppColors.appbarBackgroundColor,
                  ),
                  20.verticalSpace,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(
                            () => Checkbox(
                          value: controller.isChecked.value,
                          onChanged: (onChanged) {
                            controller.isChecked.value = onChanged!;
                          },
                          activeColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(3.0),
                          ),
                          splashRadius: 1.0,
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: controller.isChecked.toggle,
                          child: CustomTextWidget(
                            text:
                            "I understand that deleting my account will permanently remove all my data and that this action cannot be undone.",
                            fontColor: AppColors.lightBlack,
                            fontFamily: fontFamily,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Obx(() => controller.checkboxError.value.isNotEmpty
                      ? Padding(
                    padding: EdgeInsets.only(left: 8.w, top: 4.h),
                    child: CustomTextWidget(
                      text: controller.checkboxError.value,
                      fontColor: AppColors.redColor,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  )
                      : SizedBox.shrink()),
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
          onTap: () {
            controller.onPressDeleteButton();
          },

          text: 'Delete my account',
          textColor: AppColors.white,
          borderColor: AppColors.redColor,
          enabledColor: AppColors.redColor,
        ),
      ),
    );
  }
}
