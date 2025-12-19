import 'dart:async';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:financial_familia/utils/constants.dart' show splashTimeoutInSec;
import '../../../services/local_storage_service.dart';
import '../../../theme/scaffold_color.dart';
import '../../dashboard/dashboard_screen.dart';
import '../../entry_screen/entry_screen.dart';
import '../../setup_account/setup_account_screen.dart';

class SplashController extends GetxController with GetTickerProviderStateMixin {
  Timer? _timer;
  int _progress = 1;


  @override
  void onInit() {
    super.onInit();
    createFcmToken();
    _startApp();

    splashTimeoutInSec.seconds.delay(() {});
  }

  void _startApp() {
    _timer = Timer.periodic(
      const Duration(milliseconds: 350),
          (Timer timer) {
        _progress += 1;
        if (_progress >= 8) {
          _progress = 8;
          timer.cancel();
          _navigateAfterSplash();
        }
      },
    );
  }

  void _navigateAfterSplash() async {
    await Future.delayed(const Duration(seconds: 1));

    final hasToken = LocalStorageService.token != null;
    final hasUser = LocalStorageService.userData != null;
    final isProfileSetup = LocalStorageService.isProfileSetup;

    if (hasToken && hasUser && isProfileSetup) {
      final savedColorHex = LocalStorageService.backgroundColor;

      if (savedColorHex.isNotEmpty) {
        final colorTheme = Get.find<ColorTheme>();
        try {
          if (savedColorHex.startsWith('#')) {
            final String hexColor = savedColorHex.substring(1);
            final int colorValue = int.parse(hexColor, radix: 16);
            final Color color = hexColor.length == 6
                ? Color(0xFF000000 + colorValue)
                : Color(colorValue);

            colorTheme.setColor(color);
            print('Applied background color: $savedColorHex');
          }
        } catch (e) {
          print('Error applying saved background color: $e');
        }
      }
      Get.offAllNamed(DashboardScreen.name);
    } else {
      Get.offAllNamed(EntryScreen.name);
    }
  }

  Future<void> createFcmToken() async {
    try {
      final token = await FirebaseMessaging.instance.getToken();
      if (token != null && token.isNotEmpty) {
        debugPrint("FCM Token generated: $token");
      } else {
        debugPrint("FCM Token is null or empty");
      }
    } catch (e) {
      debugPrint("Error fetching FCM token: $e");
    }
  }

}
