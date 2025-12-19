import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class FrequentFunctions {
  FrequentFunctions._();

  static FrequentFunctions? _instance;

  bool isUpdatingLocation = false;

  static FrequentFunctions getInstance() {
    _instance ??= FrequentFunctions._();
    return _instance!;
  }

  static logout() async {
    // try {
    //   final RepositoryService repository = Get.find<RepositoryService>();
    //   await repository.logoutApi().showLoader();
    // } catch (e) {
    //   debugPrint("logout() error: $e");
    // }

    // final email = LocalStorage.email;
    // LocalStorage.clear;
    // if (email.isNotNullOrEmpty()) LocalStorage.saveEmail(email);
    // Get.offAllNamed(AppRoutes.FIRST);
  }

  static showToast(String message, [Toast duration = Toast.LENGTH_LONG]) {
    _showColoredToast(message, duration);
  }

  static showSuccessToast(
    String message, [
    Toast duration = Toast.LENGTH_LONG,
  ]) {
    _showColoredToast(message, duration, Colors.green, Colors.white);
  }

  static showErrorToast(String message, [Toast duration = Toast.LENGTH_LONG]) {
    _showColoredToast(message, duration, Colors.red, Colors.white);
  }

  static _showColoredToast(
    String message, [
    Toast duration = Toast.LENGTH_LONG,
    Color? bgColor,
    Color? textColor,
  ]) {
    // showToast("Error", message, Icons.error, Colors.red);
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: bgColor,
      textColor: textColor,
      toastLength: duration,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: (duration == Toast.LENGTH_SHORT) ? 1 : 5,
      fontSize: 15.0,
    );
  }

  //eg: a = ["A", "B", "C"], b = ["1", "2"]
  // zip(a, b) => ["A", "1", "B", "2", "C"]
  static Iterable<T> zip<T>(Iterable<T> a, Iterable<T> b) sync* {
    final ita = a.iterator;
    final itb = b.iterator;
    bool hasa, hasb;
    while ((hasa = ita.moveNext()) | (hasb = itb.moveNext())) {
      if (hasa) yield ita.current;
      if (hasb) yield itb.current;
    }
  }

  static Widget centerText({required String text, TextStyle? style}) {
    return Center(child: Text(text, textAlign: TextAlign.center, style: style));
  }

  static Future<bool> get hasInternetConnection async {
    final List<ConnectivityResult> connectivityResult =
        await (Connectivity().checkConnectivity());
    return connectivityResult.contains(ConnectivityResult.mobile) ||
        connectivityResult.contains(ConnectivityResult.wifi) ||
        connectivityResult.contains(ConnectivityResult.ethernet);
  }

  static String formatNumberText(String value) {
    final v = _formatNumberText(value);
    if (v.contains('.0')) {
      return v.replaceAll('.0', '');
    } else {
      return v;
    }
  }

  static String _formatNumberText(
    String currentBalance, [
    int decimalDigits = 0,
  ]) {
    try {
      // suffix = {' ', 'k', 'M', 'B', 'T', 'P', 'E'};
      num value = num.parse(currentBalance);

      if (value < 1000) {
        // less than a thousand
        return value.toStringAsFixed(decimalDigits);
      } else if (value >= 1000 && value < 1000000) {
        // less than a million
        double result = value / 1000;
        return "${result.toStringAsFixed(decimalDigits)}K";
      } else if (value >= 1000000 && value < (1000000 * 10 * 100)) {
        // less than 100 million
        double result = value / 1000000;
        return "${result.toStringAsFixed(decimalDigits)}M";
      } else if (value >= (1000000 * 10 * 100) &&
          value < (1000000 * 10 * 100 * 100)) {
        // less than 100 billion
        double result = value / (1000000 * 10 * 100);
        return "${result.toStringAsFixed(decimalDigits)}B";
      } else if (value >= (1000000 * 10 * 100 * 100) &&
          value < (1000000 * 10 * 100 * 100 * 100)) {
        // less than 100 trillion
        double result = value / (1000000 * 10 * 100 * 100);
        return "${result.toStringAsFixed(decimalDigits)}T";
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return currentBalance;
  }

  static String toTwoDigits(number) => NumberFormat("00").format(number);

  static Future openSheet(Widget content) async {
    Get.focusScope?.unfocus();
    return await Get.bottomSheet(
      content,
      clipBehavior: Clip.none,
      isScrollControlled: true,
      enableDrag: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.transparent,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)).r,
      ),
    );
  }

  static String formattedFileSize(int fileSizeInBytes) {
    if (fileSizeInBytes < 1024) {
      return '$fileSizeInBytes bytes';
    } else if (fileSizeInBytes < 1024 * 1024) {
      double fileSizeInKB = fileSizeInBytes / 1024;
      return '${fileSizeInKB.toStringAsFixed(2)} kb';
    } else if (fileSizeInBytes < 1024 * 1024 * 1024) {
      double fileSizeInMB = fileSizeInBytes / (1024 * 1024);
      return '${fileSizeInMB.toStringAsFixed(2)} mb';
    } else {
      double fileSizeInGB = fileSizeInBytes / (1024 * 1024 * 1024);
      return '${fileSizeInGB.toStringAsFixed(2)} gb';
    }
  }

  static String hmTimeText(Duration duration) {
    if (duration.inHours == 0) {
      return "${duration.inMinutes} minutes";
    }

    final minutes = duration.inMinutes - (duration.inHours * 60);
    return "${duration.inHours} hours $minutes minutes";
  }

  static final _dayMap = {1: 'st', 2: 'nd', 3: 'rd'};

  static String daySuffix(int day) => _dayMap[day] ?? 'th';

  /// Generates a cryptographically secure random nonce, to be included in a
  /// credential request.
  String generateNonce([int length = 32]) {
    const charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(
      length,
      (_) => charset[random.nextInt(charset.length)],
    ).join();
  }

  /// Returns the sha256 hash of [input] in hex notation.
  String sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }
}
