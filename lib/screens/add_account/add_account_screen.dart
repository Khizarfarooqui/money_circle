
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../../common_imports.dart';
import '../../generated/assets.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/custom_text_widget.dart';
import 'controller/add_account_controller.dart';

// Get Page
class AddAccountScreenGetPage extends GetPage {
  AddAccountScreenGetPage() : super(
      name: AddAccountScreen.name,
      page: () => const AddAccountScreen(),
      binding: BindingsBuilder(() => Get.put<AddAccountController>(AddAccountController()),
      ));

}

// Screen

class AddAccountScreen extends GetView<AddAccountController> {
  static const String name = '/add_account_screen';

  const AddAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: false,
      showAppBar: false,
      body: SafeArea(
        child: Obx(() {
          if (controller.showWebView.value) {
            return Column(
              children: [
                AppBar(
                  backgroundColor: AppColors.primaryLight,
                  title: const Text(
                    "Stripe Onboarding",
                    style: TextStyle(color: Colors.white),
                  ),
                  leading: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => controller.showWebView.value = false,
                  ),
                ),
                Expanded(
                  child: InAppWebView(
                    initialUrlRequest: URLRequest(
                      url: WebUri(controller.stripeUrl.value),
                    ),
                    initialSettings: InAppWebViewSettings(
                      javaScriptEnabled: true,
                      useShouldOverrideUrlLoading: true,
                      clearCache: true,
                      mediaPlaybackRequiresUserGesture: false,
                      allowsInlineMediaPlayback: true,
                    ),
                    onWebViewCreated: (webViewController) {
                      controller.webViewController = webViewController;
                    },
                    onLoadStart: (controllerRef, uri) {
                      controller.handleUrlChanged(uri);
                    },
                    onLoadStop: (controllerRef, uri) {
                      controller.handleUrlChanged(uri);
                    },
                    onLoadError: (controllerRef, uri, code, message) {
                      debugPrint("❌ WebView Load Error: $message");
                      "Failed to load page".showErrorToast();
                    },
                  ),
                ),
              ],
            );
          }

          return Padding(
            padding: REdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: SvgPicture.asset(Assets.svgArrowLeftCircle),
                        ),
                        8.verticalSpace,
                        CustomTextWidget(
                          text: "Add account",
                          fontWeight: FontWeight.w600,
                          fontSize: 24.sp,
                          fontColor: AppColors.white,
                          fontFamily: fontFamily,
                        ),
                        10.verticalSpace,
                        CustomTextField(
                          bgColor: AppColors.white,
                          controller: controller.searchTEC,
                          hintText: "Search available methods",
                          prefixIcon: SvgPicture.asset(Assets.svgSearch),
                        ),
                      ],
                    ),
                  ),
                ),
                30.verticalSpace,
                GestureDetector(
                  onTap: () {
                    // controller.isChecked.value = true;
                    controller.connectStripeAccount();
                  },
                  child: Stack(
                    children: [
                      Container(
                        width: 190,
                        height: 200,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.appbarBackgroundColor,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.4),
                              blurRadius: 10,
                              spreadRadius: 2,
                              offset: const Offset(-4, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Image.asset(Assets.pngStripe),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Obx(
                              () => Checkbox(
                            value: controller.isChecked.value,
                                onChanged: (value) {
                                  if (value == true) {
                                    controller.connectStripeAccount();
                                  }
                                },
                            // onChanged: (value) {
                            //   controller.isChecked.value = value!;
                            //   controller.connectStripeAccount();
                            // },
                            activeColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(3.0),
                            ),
                            splashRadius: 1.0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}





