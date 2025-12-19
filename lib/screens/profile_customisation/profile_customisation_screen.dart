import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/theme/app_colors.dart';
import '../../common_widgets/custom_outlined_button.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/custom_text_widget.dart';
import 'controller/profile_customisation_controller.dart';


// Get Page
class ProfileCustomisationScreenGetPage extends GetPage {
  ProfileCustomisationScreenGetPage() : super(
      name: ProfileCustomisationScreen.name,
      page: () => const ProfileCustomisationScreen(),
      binding: BindingsBuilder(() => Get.put<ProfileCustomisationController>(ProfileCustomisationController()),
      ));
}

// Screen
class ProfileCustomisationScreen extends GetView<ProfileCustomisationController> {
  static const String name = '/profile_customisation_screen';
  const ProfileCustomisationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      showShadow: true,
      titleText: "Profile customisation",
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextWidget(
                  text: "Customise",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  fontColor: AppColors.lightBlack,
                ),
                8.verticalSpace,
                CustomTextWidget(
                  text: "Choose a colour from below to apply to your profile background",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  fontColor: AppColors.lightBlack,
                ),
                24.verticalSpace,
            Obx(() => Padding(
              padding: REdgeInsets.symmetric(horizontal: 16.0),
              child: Wrap(
                spacing: 44,
                runSpacing: 24,
                children: List.generate(controller.colors.length, (index) {
                  final color = controller.colors[index];
                  final isSelected = controller.selectedIndex.value == index;
                  final isEnabled = controller.isButtonEnabled.value;

                  return GestureDetector(
                    onTap: isEnabled
                        ? () => controller.selectColor(index)
                        : null,
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: (isSelected || index == 0)
                            ? Border.all(color: AppColors.greyColor300, width: 1)
                            : null,
                        boxShadow: isSelected
                            ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            offset: const Offset(0, 2),
                            blurRadius: 6,
                          )
                        ]
                            : [],
                      ),
                      child: isSelected
                          ? const Center(
                        child: Icon(Icons.check,
                            size: 20, color: AppColors.greyColor300),
                      )
                          : null,
                    ),
                  );
                }),
              ),
            )),
            ],
            ),
          ),
        ),
      ),
      bottomMenu:Obx(()=>
        Padding(
          padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
          child: CustomOutlinedButton(
            height: 41,
            onTap: controller.isButtonEnabled.value
                ? () {
              controller.onPressButton();
            }
                : null,
            text: 'Continue',
            textColor: controller.isButtonEnabled.value
                ? AppColors.white : AppColors.white,
            borderColor: controller.isButtonEnabled.value
                ? AppColors.primary : AppColors.greyColor,
            enabledColor: controller.isButtonEnabled.value
                ? AppColors.primary : AppColors.greyColor,
          ),
        ),
      ),
    );
  }
}

