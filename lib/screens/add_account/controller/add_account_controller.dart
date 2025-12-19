import 'package:dio/dio.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import '../../../repositories/stripe_repository.dart';
import '../../../services/local_storage_service.dart';
class AddAccountController extends GetxController {
  final TextEditingController searchTEC = TextEditingController();
  final _stripeRepo = StripeRepository();

  RxBool isChecked = false.obs;
  RxString stripeUrl = "".obs;
  RxBool showWebView = false.obs;

  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    _loadStripeConnectionStatus();
  }

  /// ✅ Load saved Stripe connection state when screen opens
  void _loadStripeConnectionStatus() {
    isChecked.value = LocalStorageService.isStripeConnected;
  }

  Future<void> connectStripeAccount() async {
    try {
      final response = await _stripeRepo.createStripeAccount().showLoader();

      if (response.success == true) {
        response.message.showSuccessToast();
      } else {
        response.message.showErrorToast();
        return;
      }

      final String? url = response.data?.onboardingUrl;
      debugPrint("Stripe Onboarding URL (from backend): $url");

      if (url == null || url.isEmpty) {
        "Stripe link is missing.".showErrorToast();
        return;
      }

      stripeUrl.value = url;
      showWebView.value = true;
    } catch (e) {
      debugPrint("Stripe Connect Error: $e");
      if (e is DioException) {
        final msg = e.response?.data['message'] ?? "Stripe connection failed.";
        msg.toString().showErrorToast();
      } else {
        "Something went wrong.".showErrorToast();
      }
    }
  }

  /// ✅ Handle Stripe WebView redirects
  void handleUrlChanged(Uri? uri) {
    if (uri == null) return;

    final url = uri.toString();
    debugPrint("🌐 Stripe WebView URL Changed: $url");

    if (url.contains("onboarding_complete") || url.contains("success")) {
      "Stripe onboarding completed!".showSuccessToast();

      showWebView.value = false;
      isChecked.value = true;
      LocalStorageService.saveStripeConnected(true); // ✅ Save locally

      Future.delayed(const Duration(seconds: 1), () {
        Get.offAllNamed(DashboardScreen.name);
      });
    }

    if (url.contains("onboarding_cancelled") || url.contains("cancel")) {
      "Onboarding cancelled.".showErrorToast();
      showWebView.value = false;
    }
  }
}

// class AddAccountController extends GetxController {
//   final TextEditingController searchTEC = TextEditingController();
//   final _stripeRepo = StripeRepository();
//
//   RxBool isChecked = false.obs;
//   RxString stripeUrl = "".obs;
//   RxBool showWebView = false.obs;
//
//   InAppWebViewController? webViewController;
//
//   Future<void> connectStripeAccount() async {
//     try {
//       final response = await _stripeRepo.createStripeAccount().showLoader();
//
//       if (response.success == true) {
//         response.message.showSuccessToast();
//       } else {
//         response.message.showErrorToast();
//         return;
//       }
//
//       final String? url = response.data?.onboardingUrl;
//       debugPrint("Stripe Onboarding URL (from backend): $url");
//
//       if (url == null || url.isEmpty) {
//         "Stripe link is missing.".showErrorToast();
//         return;
//       }
//
//       stripeUrl.value = url;
//       showWebView.value = true;
//     } catch (e) {
//       debugPrint("Stripe Connect Error: $e");
//       if (e is DioException) {
//         final msg = e.response?.data['message'] ?? "Stripe connection failed.";
//         msg.toString().showErrorToast();
//       } else {
//         "Something went wrong.".showErrorToast();
//       }
//     }
//   }
//
//   void handleUrlChanged(Uri? uri) {
//     if (uri == null) return;
//
//     debugPrint("🌐 Stripe WebView URL Changed: $uri");
//
//     if (uri.toString().contains("onboarding_complete") ||
//         uri.toString().contains("success")) {
//       "Stripe onboarding completed!".showSuccessToast();
//       showWebView.value = false;
//     }
//
//     // Future.delayed(const Duration(seconds: 1), () {
//     //   Get.offAllNamed(DashboardScreen.name);
//     // });
//
//     if (uri.toString().contains("onboarding_cancelled") ||
//         uri.toString().contains("cancel")) {
//       "Onboarding cancelled.".showErrorToast();
//       showWebView.value = false;
//     }
//   }
// }
