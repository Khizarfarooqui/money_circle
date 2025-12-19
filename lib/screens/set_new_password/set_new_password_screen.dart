import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/screens/profile_screen/profile_screen.dart';
import 'package:financial_familia/theme/app_colors.dart';

import '../../common_widgets/custom_outlined_button.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/password_text_field.dart';
import 'controller/set_new_password_controller.dart';


// Get Page
class SetNewPasswordScreenGetPage extends GetPage {
  SetNewPasswordScreenGetPage() : super(
      name: SetNewPasswordScreen.name,
    page: () => SetNewPasswordScreen(
      // args: Get.arguments as SetNewPasswordArgs,
    ),
      binding: BindingsBuilder(
            () => Get.lazyPut<SetNewPasswordController>(() => SetNewPasswordController(
          // args: Get.arguments as SetNewPasswordArgs,
        )),
      ));


  // static toNamed({required SetNewPasswordArgs arg}) {
  //   Get.toNamed(SetNewPasswordScreen.name, arguments: arg);
  // }
}

// ------Argument------
// class SetNewPasswordArgs {
//   final bool isFromAuth;
//
//   SetNewPasswordArgs({
//     this.isFromAuth = false,
//   });
// }


// Screen
class SetNewPasswordScreen extends GetView<SetNewPasswordController> {
  // final SetNewPasswordArgs args;

  static const String name = '/set_new_password_screen';
  const SetNewPasswordScreen({super.key,});


  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      showShadow: true,
      titleText: "Set new password",
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 16.0,vertical: 24.0),
          child: SingleChildScrollView(
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    passwordCriteria,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: const Color(0xFF898989),
                    ),
                  ),
                  12.verticalSpace,
                  Obx(() => PasswordTextField(
                    controller: controller.newPasswordTEC,
                    hintText: "Password",
                    textFieldName: "Password",
                    obsecure: controller.obsecurePassword,
                    error: controller.passwordError.value,
                    onTextChange: (_) => controller.validatePasswords(),
                  )),
                  20.verticalSpace,
                  Obx(() {
                    return PasswordTextField(
                      controller: controller.confirmNewPasswordTEC,
                      hintText: "Password",
                      textFieldName: "Confirm password",
                      obsecure: controller.obsecureConfirmPassword,
                      error: controller.confirmPasswordError(),
                      onTextChange: (_) => controller.validatePasswords(),
                    );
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
        onTap: controller.onPressContinue,
          text: 'Save password',
          textColor: AppColors.white,
          borderColor: AppColors.lightSurfaceGray,
          enabledColor: AppColors.primaryLight,
        ),
      ),
    );
  }
}
