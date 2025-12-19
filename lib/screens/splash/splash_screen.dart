import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/generated/assets.dart';
import 'package:financial_familia/theme/app_colors.dart';
import 'package:flutter/services.dart';

import 'controller/splash_controller.dart';

// Get Page
class SplashGetPage extends GetPage<SplashController> {
  SplashGetPage()
      : super(
    name: SplashScreen.name,
    page: () => const SplashScreen(),
    binding: BindingsBuilder(() => Get.put(SplashController())),
  );
}

// Screen
class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  static const String name = '/splash_screen';

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: AppColors.primary,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: SizedBox(
          width: double.infinity,
          height: 0.4.sh,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Image.asset(
              Assets.pngLogo,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
