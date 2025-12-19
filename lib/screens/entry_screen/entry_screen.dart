import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/screens/login/login_screen.dart';
import 'package:financial_familia/theme/app_colors.dart';
import 'package:financial_familia/utils/constants.dart';
import '../../common_widgets/custom_outlined_button.dart';
import '../../generated/assets.dart';
import '../create_account/create_account_screen.dart';
import 'controllers/entry_controller.dart';

// Get Page
class EntryScreenGetPage extends GetPage {
  EntryScreenGetPage() : super(
      name: EntryScreen.name,
      page: () => EntryScreen(),
    binding: BindingsBuilder(() => Get.lazyPut<EntryController>(() => EntryController())),
  );
}

// Screen
class EntryScreen extends GetView<EntryController> {

  static const String name = '/entry_screen';
  const EntryScreen({super.key,});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            spaceH4,
            Container(
              color: AppColors.primary,
              child: Center(
                child: SizedBox(
                  width: double.maxFinite,
                  height: 0.4.sh,
                  child: Image.asset(
                    Assets.pngLogo,
                    fit: BoxFit.contain,
                  ).paddingSymmetric(horizontal: 20),
                ),
              ),
            ),

            Column(
              children: [
                CustomOutlinedButton(
                  onTap: () {
                    Get.toNamed(CreateAccountScreen.name);
                  },
                  text: "Get Started",
                  textColor: AppColors.primaryLight,
                  borderColor: AppColors.white,
                  enabledColor: AppColors.white,
                ),
                spaceH2,
                CustomOutlinedButton(
                  onTap: () {
                    LoginScreenGetPage.toNamed(
                        arg: LoginArgs(fromLogout: false));
                  },
                  text: "I already have an account",
                  textColor: AppColors.white,
                  borderColor: AppColors.primaryLight,
                  enabledColor: AppColors.primaryLight,
                ),
                spaceH2,
              ],
            ),
          ],
        ).paddingSymmetric(horizontal: 10, vertical: 6),
      ),
    );
  }
}
