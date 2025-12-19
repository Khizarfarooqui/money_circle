import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/theme/app_colors.dart';
import '../../common_widgets/custom_outlined_button.dart';
import '../../common_widgets/title_widget.dart';
import '../../generated/assets.dart';
import '../../utils/constants.dart';
import '../../widgets/password_text_field.dart';
import 'controller/new_password_controller.dart';


// Get Page
class NewPasswordScreenGetPage extends GetPage {
  NewPasswordScreenGetPage() : super(
      name: NewPasswordScreen.name,
      page: () => const NewPasswordScreen(),
      binding: BindingsBuilder(() => Get.put<NewPasswordController>(NewPasswordController(args: Get.arguments as NewPasswordArgs)),
      ));

  static toNamed({required NewPasswordArgs arg}) {
    Get.toNamed(NewPasswordScreen.name, arguments: arg);
  }
}



// ------Argument------
class NewPasswordArgs {
  final String phoneNumber;
  final String countryCode;

  NewPasswordArgs({
    required this.phoneNumber,
    required this.countryCode,
  });
}

// Screen
class NewPasswordScreen extends GetView<NewPasswordController> {

  static const String name = '/new_password_screen';
  const NewPasswordScreen({super.key,});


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
                          text: "New Password",
                        ),
                        spaceH2,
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
                          onTextChange: (_) => controller.validatePasswordField(),
                        )),
                        20.verticalSpace,
                        Obx(() {
                          return PasswordTextField(
                            controller: controller.confirmNewPasswordTEC,
                            hintText: "Password",
                            textFieldName: "Confirm password",
                            obsecure: controller.obsecureConfirmPassword,
                            error: controller.confirmPasswordError(),
                            onTextChange: (_) => controller.validateConfirmPasswordField(),
                          );
                        }),

                      ],
                    ),
                  ),
                ),
              ),
              CustomOutlinedButton(
                onTap: () {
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
    );
  }
}
