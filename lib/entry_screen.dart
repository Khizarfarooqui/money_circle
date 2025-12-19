

import 'package:money_circle/theme/app_colors.dart';
import 'package:money_circle/utils/constants.dart';

import 'common_imports.dart';
import 'generated/assets.dart';

class EnterScreen extends StatelessWidget {
  const EnterScreen({super.key});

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
                CommonButton(
                  onTap: () {
                    // Get.toNamed(AppRoutes.signUpScreen);
                  },
                  text: 'Get Started',
                  enabledColor: AppColors.white,
                  textColor: AppColors.primary,
                ),
                spaceH2,
                CustomOutlinedButton(
                  onTap: () {
                    // Get.toNamed(AppRoutes.loginScreen);
                  },
                  text: "I already have an account",
                  textColor: AppColors.white,
                  borderColor: AppColors.lightSurfaceGray,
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
