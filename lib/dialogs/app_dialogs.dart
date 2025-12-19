import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../common_imports.dart';
import '../common_widgets/custom_outlined_button.dart';
import '../generated/assets.dart';
import '../secrets/api_secrets.dart';
import '../utils/constants.dart';
import '../widgets/custom_text_widget.dart';

class AppDialog {
  AppDialog._();

  static String areYouSureText = "Are you sure?";
  static bool alreadyShownUnauthorizedAlert = false;

  static Widget titleText(String title) {
    return Text(
      title,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w700,
        color: Get.theme.primaryColor,
      ),
    );
  }

  static Widget messageText(String message) {
    return Text(
      message,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        color: Colors.black,
      ),
    );
  }

  static Widget buttonsBar({
    String button1Text = "No",
    String button2Text = "Yes",
    VoidCallback? onButton1Tap,
    required VoidCallback onButton2Tap,
  }) {
    return SizedBox(
      width: double.maxFinite,
      height: 48.h,
      child: Row(
        children: [
          Expanded(
            child: CustomOutlinedButton(
              onTap: () {
                if (onButton1Tap == null) {
                  Get.back();
                } else {
                  onButton1Tap();
                }
              },
              text: button1Text,
              textColor: AppColors.white,
              width: 120.w,
              borderColor: Get.theme.primaryColor,
            ),
          ),
          16.horizontalSpace,
          Expanded(
            child: CommonButton(
              width: 120.w,
              onTap: onButton2Tap,
              text: button2Text,
              enabledColor: Get.theme.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  static Future showUnauthorizedAlert() async {
    if (alreadyShownUnauthorizedAlert) {
      return;
    }

    alreadyShownUnauthorizedAlert = true;
    await Get.dialog(
      WillPopScope(
        onWillPop: () async => false,
        child: UnconstrainedBox(
          child: SizedBox(
            width: 1.0.sw,
            child: AlertDialog(
              shape: 32.toRoundedRectRadius(),
              contentPadding: REdgeInsets.symmetric(
                horizontal: 32,
                vertical: 32,
              ),
              insetPadding: REdgeInsets.symmetric(horizontal: 24, vertical: 24),
              backgroundColor: Colors.white,
              content: Column(
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    color: Colors.red,
                    size: 65.r,
                  ),
                  24.verticalSpace,
                  titleText("Session Expired"),
                  12.verticalSpace,
                  messageText(
                    "Your session has been expired. Please log-in again to continue using the app.",
                  ),
                  48.verticalSpace,
                  CommonButton(
                    width: 120.w,
                    onTap: () {
                      Get.back();
                      alreadyShownUnauthorizedAlert = false;
                      // FrequentFunctions.logout();
                    },
                    text: "Log In",
                    enabledColor: Get.theme.primaryColor,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      barrierDismissible: false,
    ).then((value) {
      alreadyShownUnauthorizedAlert = false;
    });
  }

  static Future alertAndLogout(VoidCallback onTapYes) {
    return _showLogoutAlert(onTapYes);
  }

  static Future _showLogoutAlert(Function() onTapYes) async {
    return openAlertDialog(
      title: "Logout!",
      message: "$areYouSureText Do you really want to logout from the app?",
      onYesTap: onTapYes,
    );
  }

  static Future showAlertBeforeGoingBack(
    String message,
    Future Function() onTap,
  ) async {
    await Get.dialog(
      CupertinoAlertDialog(
        title: const Text("Alert!"),
        content: Text(message),
        actions: <Widget>[
          CupertinoDialogAction(
            child: const Text("Open Settings"),
            onPressed: () async {
              await onTap();
            },
          ),
        ],
      ),
    );
  }

  static Future<bool> showAlertAppExit() async {
    var isOk = false;

    await Get.generalDialog(
      barrierLabel: "",
      barrierDismissible: true,
      pageBuilder: (_, a1, a2) {
        return Center(
          child: Card(
            shape: 32.toRoundedRectRadius(),
            color: Colors.white,
            margin: REdgeInsets.symmetric(horizontal: 24),
            child: Padding(
              padding: REdgeInsets.symmetric(horizontal: 24.0, vertical: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(width: double.maxFinite, height: 12.h),
                  titleText(areYouSureText),
                  SizedBox(width: double.maxFinite, height: 16.h),
                  titleText("Do you really want to exit from the app?"),
                  SizedBox(width: double.maxFinite, height: 32.h),
                  buttonsBar(
                    onButton2Tap: () async {
                      isOk = true;
                      Get.back();
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    return isOk;
  }
  static Future customDeleteAlertDialog({required VoidCallback onYesTap}) {
    return Get.generalDialog(
      barrierLabel: "",
      barrierDismissible: true,
      pageBuilder: (_, a1, a2) {
        return Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            color: Colors.white,
            margin: REdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.lightSurfaceBlue,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                  child: Padding(
                    padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
                    child: Row(
                      children: [
                        const CustomTextWidget(
                          text: "Delete linked card",
                          fontWeight: FontWeight.w400,
                          fontSize: 14.0,
                          fontColor: Colors.black,
                          fontFamily: fontFamily,
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: const CustomTextWidget(
                            text: "Cancel",
                            fontWeight: FontWeight.w400,
                            fontSize: 14.0,
                            fontColor: AppColors.redColor,
                            fontFamily: fontFamily,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
                  child: Column(
                    children: [
                      CustomTextWidget(
                        text:
                        "Are you sure you want to delete your linked card? Your subscription will not renew until you link another payment method.",
                        fontWeight: FontWeight.w400,
                        fontSize: 10.sp,
                        fontColor: AppColors.lightBlack,
                        fontFamily: fontFamily,
                      ),
                      20.verticalSpace,
                      CustomOutlinedButton(
                        height: 44,
                        onTap: onYesTap,
                        text: 'Yes, delete',
                        textColor: AppColors.white,
                        enabledColor: AppColors.primaryLight,
                      ),
                      12.verticalSpace,
                      CustomPrimaryButton(
                        buttonHeight: 44,
                        onTap: () {
                          Get.back();
                        },
                        buttonName: 'Cancel',
                        textColor: AppColors.primaryLight,
                        bgColor: AppColors.greyColor100,
                        borderColor: Colors.transparent,
                      ),
                      12.verticalSpace,
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Future customCloseVotingAlertDialog({required VoidCallback onYesTap}) {
    return Get.generalDialog(
      barrierLabel: "",
      barrierDismissible: true,
      pageBuilder: (_, a1, a2) {
        return Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            color: Colors.white,
            margin: REdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.lightSurfaceBlue,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                  child: Padding(
                    padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
                    child: Row(
                      children: [
                        const CustomTextWidget(
                          text: "Close Voting?",
                          fontWeight: FontWeight.w400,
                          fontSize: 14.0,
                          fontColor: Colors.black,
                          fontFamily: fontFamily,
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: const CustomTextWidget(
                            text: "Cancel",
                            fontWeight: FontWeight.w400,
                            fontSize: 14.0,
                            fontColor: AppColors.redColor,
                            fontFamily: fontFamily,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
                  child: Column(
                    children: [
                      CustomTextWidget(
                        text:
                        "Are you sure you want to close voting? This poll will be permanently deleted.",
                        fontWeight: FontWeight.w400,
                        fontSize: 10.sp,
                        fontColor: AppColors.lightBlack,
                        fontFamily: fontFamily,
                      ),
                      20.verticalSpace,
                      CustomOutlinedButton(
                        height: 44,
                        onTap: onYesTap,
                        text: 'Yes, Close',
                        textColor: AppColors.white,
                        enabledColor: AppColors.redColor,
                        borderColor: AppColors.redColor,
                      ),
                      12.verticalSpace,
                      CustomPrimaryButton(
                        buttonHeight: 44,
                        onTap: () {
                          Get.back();
                        },
                        buttonName: 'Cancel',
                        textColor: AppColors.primaryLight,
                        bgColor: AppColors.greyColor100,
                        borderColor: Colors.transparent,
                      ),
                      12.verticalSpace,
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }


  static Future leaveGroupAlertDialog({required VoidCallback onYesTap}) {
    return Get.generalDialog(
      barrierLabel: "",
      barrierDismissible: true,
      pageBuilder: (_, a1, a2) {
        return Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            color: Colors.white,
            margin: REdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.lightSurfaceBlue,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                  child: Padding(
                    padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
                    child: Row(
                      children: [
                        const CustomTextWidget(
                          text: "Leave group?",
                          fontWeight: FontWeight.w400,
                          fontSize: 14.0,
                          fontColor: Colors.black,
                          fontFamily: fontFamily,
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: const CustomTextWidget(
                            text: "Cancel",
                            fontWeight: FontWeight.w400,
                            fontSize: 14.0,
                            fontColor: AppColors.redColor,
                            fontFamily: fontFamily,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
                  child: Column(
                    children: [
                      CustomTextWidget(
                        text:
                        "Are you sure you want to leave this group? You will lose access to all group activities and updates once you leave",
                        fontWeight: FontWeight.w400,
                        fontSize: 10.sp,
                        fontColor: AppColors.lightBlack,
                        fontFamily: fontFamily,
                      ),
                      20.verticalSpace,
                      CustomOutlinedButton(
                        height: 44,
                        onTap: onYesTap,
                        text: 'Yes, leave',
                        textColor: AppColors.white,
                        enabledColor: AppColors.primaryLight,
                      ),
                      12.verticalSpace,
                      CustomPrimaryButton(
                        buttonHeight: 44,
                        onTap: () {
                          Get.back();
                        },
                        buttonName: 'Cancel',
                        textColor: AppColors.primaryLight,
                        bgColor: AppColors.greyColor100,
                        borderColor: Colors.transparent,
                      ),
                      12.verticalSpace,
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Future alertAndDeleteUser(VoidCallback onTapYes) {
    return Get.generalDialog(
      barrierLabel: "",
      barrierDismissible: true,
      pageBuilder: (_, a1, a2) {
        return Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            color: Colors.white,
            margin: REdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.lightSurfaceBlue,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                  child: Padding(
                    padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
                    child: Row(
                      children: [
                        const CustomTextWidget(
                          text: "Delete account",
                          fontWeight: FontWeight.w400,
                          fontSize: 14.0,
                          fontColor: Colors.black,
                          fontFamily: fontFamily,
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: Get.back,
                          child: const CustomTextWidget(
                            text: "Cancel",
                            fontWeight: FontWeight.w400,
                            fontSize: 14.0,
                            fontColor: AppColors.redColor,
                            fontFamily: fontFamily,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
                  child: Column(
                    children: [
                      CustomTextWidget(
                        text:
                        "Are you sure you want to delete your account? This action cannot be undone.",
                        fontWeight: FontWeight.w400,
                        fontSize: 10.sp,
                        fontColor: AppColors.lightBlack,
                        fontFamily: fontFamily,
                      ),
                      20.verticalSpace,
                      CustomOutlinedButton(
                        height: 44,
                        onTap: () {
                          Get.back();
                          onTapYes();
                        },
                        text: 'Yes, delete my account',
                        textColor: AppColors.white,
                        enabledColor: AppColors.primaryLight,
                      ),
                      12.verticalSpace,
                      CustomPrimaryButton(
                        buttonHeight: 44,
                        onTap: Get.back,
                        buttonName: 'Cancel',
                        textColor: AppColors.primaryLight,
                        bgColor: AppColors.greyColor100,
                        borderColor: Colors.transparent,
                      ),
                      12.verticalSpace,
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }



  static Future customAlertDialog({
    required String userName,
    required String imagePath,
    required TextEditingController textController,
  }) {
    return Get.generalDialog(
      barrierLabel: "",
      barrierDismissible: true,
      pageBuilder: (_, a1, a2) {
        return Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            color: Colors.white,
            margin: REdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🔹 Header
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.lightSurfaceBlue,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                  child: Padding(
                    padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
                    child: Row(
                      children: [
                        const CustomTextWidget(
                          text: "Share invite link",
                          fontWeight: FontWeight.w400,
                          fontSize: 14.0,
                          fontColor: Colors.black,
                          fontFamily: fontFamily,
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: const CustomTextWidget(
                            text: "Cancel",
                            fontWeight: FontWeight.w400,
                            fontSize: 14.0,
                            fontColor: AppColors.redColor,
                            fontFamily: fontFamily,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // 🔹 Body
                Padding(
                  padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          // ✅ Profile Image
                          Container(
                            width: 32,
                            height: 32,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                            ),
                            child: ClipOval(
                              child: Image.network(
                                "${ApiSecrets.imageUrlFor(imagePath)}",
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    SvgPicture.asset(Assets.svgUser), // fallback
                              ),
                            ),
                          ),
                          12.horizontalSpace,

                          // ✅ User Info
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const CustomTextWidget(
                                text: "Invited by",
                                fontWeight: FontWeight.w400,
                                fontSize: 10.0,
                                fontColor: AppColors.lightBlack,
                                fontFamily: fontFamily,
                              ),
                              CustomTextWidget(
                                text: userName,
                                fontWeight: FontWeight.w600,
                                fontSize: 16.0,
                                fontColor: AppColors.lightBlack,
                                fontFamily: fontFamily,
                              ),
                            ],
                          ),
                        ],
                      ),

                      16.verticalSpace,

                      const CustomTextWidget(
                        text:
                        "Send this link to your friends to join Financial Familia and get a month free!",
                        fontWeight: FontWeight.w400,
                        fontSize: 10.0,
                        fontColor: Colors.black,
                        fontFamily: fontFamily,
                      ),

                      8.verticalSpace,

                      CustomTextField(
                        controller: textController,
                        readOnly: true,
                        hintText: "Enter invite link", // optional
                      ),

                      20.verticalSpace,

                      CustomOutlinedButton(
                        height: 44,
                        onTap: () {
                          Clipboard.setData(ClipboardData(text: textController.text));
                        },
                        text: 'Copy link',
                        textColor: AppColors.white,
                        enabledColor: AppColors.primaryLight,
                      ),
                      12.verticalSpace,
                      CustomOutlinedButton(
                        height: 44,
                        onTap: () async {
                          final link = textController.text.trim();
                          if (link.isNotEmpty) {
                            await Share.share(
                              link,
                              subject: "Join me on Financial Familia!",
                            );
                          }
                        },
                        text: 'Send in messages',
                        textColor: AppColors.lightBlack,
                        enabledColor: AppColors.appbarBackgroundColor,
                        borderColor: AppColors.appbarBackgroundColor,
                      ),
                      12.verticalSpace,
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }


  static Future disconnectedStripeDialog({required VoidCallback onTap}) {
    return Get.generalDialog(
      barrierLabel: "",
      barrierDismissible: true,
      pageBuilder: (_, a1, a2) {
        return Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            color: Colors.white,
            margin: REdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.lightSurfaceBlue,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                  child:  Padding(
                    padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
                    child:  Row(
                      children: [
                        const CustomTextWidget(
                          text: "Disconnect Stripe account",
                          fontWeight: FontWeight.w400,
                          fontSize: 14.0,
                          fontColor: Colors.black,
                          fontFamily: fontFamily,
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: (){
                            Get.back();
                          },
                          child: const CustomTextWidget(
                            text: "Cancel",
                            fontWeight: FontWeight.w400,
                            fontSize: 14.0,
                            fontColor: AppColors.redColor,
                            fontFamily: fontFamily,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
                  child: Column(
                    children: [
                      const CustomTextWidget(
                        text: "Are you sure you want to disconnect your Stripe account? You won’t be able to receive payments until a new account is linked.",
                        fontWeight: FontWeight.w400,
                        fontSize: 10.0,
                        fontColor: AppColors.lightBlack,
                        fontFamily: fontFamily,
                      ),
                      11.verticalSpace,
                      CustomOutlinedButton(
                        height: 44,
                        onTap: (){
                          Get.back();
                          onTap();
                        },
                        text: 'Yes, disconnect',
                        textColor: AppColors.white,
                        enabledColor: AppColors.primaryLight,
                      ),
                      12.verticalSpace,
                      CommonButton(
                        height: 44,
                        onTap: (){
                          Get.back();
                        },
                        text: 'Cancel',
                        textColor: AppColors.lightBlack,
                        enabledColor: AppColors.greyColor100,
                      ),
                      12.verticalSpace,
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Future showCircleActionDialog({
    required bool isLeaving,
    required String inviterName,
    required String circleName,
    required String status,
    required String totalAmount,
    required String monthlyAmount,
    required String frequency,
    required String dateRange,
    required String description,
    required String imagePath,
    required VoidCallback onCardTap,
     VoidCallback? onJoinTap,
     VoidCallback? onLeaveTap,
  }) {
    return Get.generalDialog(
      barrierLabel: "",
      barrierDismissible: true,
      pageBuilder: (_, a1, a2) {
        return Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            color: Colors.white,
            margin: REdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.lightSurfaceBlue,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                  child: Padding(
                    padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
                    child: Row(
                      children: [
                        const CustomTextWidget(
                          text: "Share invite link",
                          fontWeight: FontWeight.w400,
                          fontSize: 14.0,
                          fontColor: Colors.black,
                          fontFamily: fontFamily,
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: const CustomTextWidget(
                            text: "Cancel",
                            fontWeight: FontWeight.w400,
                            fontSize: 14.0,
                            fontColor: AppColors.redColor,
                            fontFamily: fontFamily,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Body
                Padding(
                  padding: REdgeInsets.symmetric(horizontal: 14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      16.verticalSpace,

                      if (!isLeaving)
                        Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                              ),
                              child: ClipOval(
                                child: Image.network(
                                  ApiSecrets.imageUrlFor(imagePath),
                                  fit: BoxFit.cover,
                                  loadingBuilder: (context, child, loadingProgress) {
                                    if (loadingProgress == null) return child;
                                    return const Center(
                                      child: SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    );
                                  },
                                  errorBuilder: (_, __, ___) => SvgPicture.asset(Assets.svgUser),
                                ),
                              ),
                              // ClipOval(
                              //   child: Image.network(
                              //     ApiSecrets.imageUrlFor(imagePath),
                              //     fit: BoxFit.cover,
                              //     errorBuilder: (_, __, ___) =>
                              //         SvgPicture.asset(Assets.svgUser),
                              //   ),
                              // ),
                            ),
                            12.horizontalSpace,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const CustomTextWidget(
                                  text: "Invited by",
                                  fontWeight: FontWeight.w400,
                                  fontSize: 10.0,
                                  fontColor: AppColors.lightBlack,
                                  fontFamily: fontFamily,
                                ),
                                CustomTextWidget(
                                  text: inviterName,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.0,
                                  fontColor: AppColors.lightBlack,
                                  fontFamily: fontFamily,
                                ),
                              ],
                            ),
                          ],
                        ),

                      16.verticalSpace,

                      // Circle card
                      GestureDetector(
                        onTap: onCardTap,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.lightSurfaceBlue,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Padding(
                            padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                status.isNotEmpty
                                    ? Container(
                                  padding: REdgeInsets.symmetric(vertical: 8, horizontal: 9),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightYellowColor,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: CustomTextWidget(
                                    text: status,
                                    fontColor: AppColors.yellowColor,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: fontFamily,
                                  ),
                                )
                                    : const SizedBox.shrink(),
                                Row(
                                  children: [
                                    CustomTextWidget(
                                      text: circleName,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16.0,
                                      fontColor: Colors.black,
                                      fontFamily: fontFamily,
                                    ),
                                    const Spacer(),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        CustomTextWidget(
                                          text: "£$totalAmount",
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                          fontColor: Colors.black,
                                          fontFamily: fontFamily,
                                        ),
                                        Row(
                                          children: [
                                            CustomTextWidget(
                                              text: "£$monthlyAmount ",
                                              fontWeight: FontWeight.w700,
                                              fontSize: 10.sp,
                                              fontColor: AppColors.greyColor,
                                              fontFamily: fontFamily,
                                            ),
                                            CustomTextWidget(
                                              text: frequency,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 10.sp,
                                              fontColor: AppColors.greyColor,
                                              fontFamily: fontFamily,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                16.verticalSpace,
                                CustomTextWidget(
                                  text: dateRange,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 10.0,
                                  fontColor: Colors.black,
                                  fontFamily: fontFamily,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      16.verticalSpace,

                      CustomTextWidget(
                        text: description,
                        fontWeight: FontWeight.w400,
                        fontSize: 10.0,
                        fontColor: Colors.black,
                        fontFamily: fontFamily,
                      ),

                      16.verticalSpace,
                      if (!isLeaving)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start, // align to top
                        children: [
                          CustomTextWidget(
                            text: "Late policy: ",
                            fontWeight: FontWeight.w700,
                            fontSize: 10.0.sp,
                            fontColor: Colors.black,
                            fontFamily: fontFamily,
                          ),
                          Expanded(
                            child: CustomTextWidget(
                              text: "24 hour lateness will lead to cancelling your place in this circle.",
                              fontWeight: FontWeight.w400,
                              fontSize: 10.0.sp,
                              fontColor: Colors.black,
                              fontFamily: fontFamily,
                            ),
                          ),
                        ],
                      ),



                      20.verticalSpace,
                      CustomOutlinedButton(
                        height: 44,
                        onTap: isLeaving ? onLeaveTap : onJoinTap,
                        text: isLeaving ? 'Accept and leave' : 'Accept and join',
                        textColor: AppColors.white,
                        enabledColor: (isLeaving ? onLeaveTap : onJoinTap) == null
                            ? AppColors.greyColor
                            : isLeaving ? AppColors.redColor : AppColors.primary,
                        borderColor: (isLeaving ? onLeaveTap : onJoinTap) == null
                            ? Colors.grey
                            : isLeaving ? AppColors.redColor : AppColors.primary,
                      ),
                      // CustomOutlinedButton(
                      //   height: 44,
                      //   onTap: isLeaving ? onLeaveTap : onJoinTap,
                      //   text: isLeaving ? 'Accept and leave' : 'Accept and join',
                      //   textColor: AppColors.white,
                      //   enabledColor: isLeaving ? AppColors.redColor : AppColors.primary,
                      //   borderColor: isLeaving ? AppColors.redColor : AppColors.primary,
                      // ),

                      12.verticalSpace,
                      CustomOutlinedButton(
                        height: 44,
                        onTap: () => Get.back(),
                        text: 'Cancel',
                        textColor: AppColors.lightBlack,
                        enabledColor: AppColors.appbarBackgroundColor,
                        borderColor: Colors.transparent,
                      ),
                      12.verticalSpace,
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  //
  // static Future customInviteDialog() {
  //   return Get.generalDialog(
  //     barrierLabel: "",
  //     barrierDismissible: true,
  //     pageBuilder: (_, a1, a2) {
  //       return Center(
  //         child: Card(
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(8),
  //           ),
  //           color: Colors.white,
  //           margin: REdgeInsets.symmetric(horizontal: 16),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               Container(
  //                 decoration: const BoxDecoration(
  //                   color: AppColors.lightSurfaceBlue,
  //                   borderRadius: BorderRadius.only(
  //                     topLeft: Radius.circular(8),
  //                     topRight: Radius.circular(8),
  //                   ),
  //                 ),
  //                 child:  Padding(
  //                   padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
  //                   child:  Row(
  //                     children: [
  //                       const CustomTextWidget(
  //                         text: "Share invite link",
  //                         fontWeight: FontWeight.w400,
  //                         fontSize: 14.0,
  //                         fontColor: Colors.black,
  //                         fontFamily: fontFamily,
  //                       ),
  //                       const Spacer(),
  //                       GestureDetector(
  //                         onTap: (){
  //                           Get.back();
  //                         },
  //                         child: const CustomTextWidget(
  //                           text: "Cancel",
  //                           fontWeight: FontWeight.w400,
  //                           fontSize: 14.0,
  //                           fontColor: AppColors.redColor,
  //                           fontFamily: fontFamily,
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //               Padding(
  //                 padding: REdgeInsets.symmetric(vertical: 13.0, horizontal: 14.0),
  //                 child: Column(
  //                   children: [
  //                     Row(
  //                       children: [
  //                         Container(
  //                           width: 32,
  //                           height: 32,
  //                           decoration: const BoxDecoration(
  //                             shape: BoxShape.circle,
  //                           ),
  //                           child: Image.asset(Assets.pngDp),
  //                         ),
  //                         12.horizontalSpace,
  //                         const Column(
  //                           crossAxisAlignment: CrossAxisAlignment.start,
  //                           children: [
  //                             CustomTextWidget(
  //                               text: "Invited by",
  //                               fontWeight: FontWeight.w400,
  //                               fontSize: 10.0,
  //                               fontColor: AppColors.lightBlack,
  //                               fontFamily: fontFamily,
  //                             ),
  //                             CustomTextWidget(
  //                               text: "Charlie",
  //                               fontWeight: FontWeight.w600,
  //                               fontSize: 16.0,
  //                               fontColor: AppColors.lightBlack,
  //                               fontFamily: fontFamily,
  //                             ),
  //                           ],
  //                         ),
  //                       ],
  //                     ),
  //                     16.verticalSpace,
  //                     Container(
  //                       decoration:  BoxDecoration(
  //                         color: AppColors.lightSurfaceBlue,
  //                         borderRadius: BorderRadius.circular(8),
  //                       ),
  //                       child: Padding(
  //                         padding: REdgeInsets.symmetric(vertical: 16.0, horizontal:  16.0),
  //                         child: Column(
  //                           crossAxisAlignment: CrossAxisAlignment.start,
  //                           children: [
  //                             const Row(
  //                               children: [
  //                                 CustomTextWidget(
  //                                   text: "Santina’s wedding",
  //                                   fontWeight: FontWeight.w600,
  //                                   fontSize: 16.0,
  //                                   fontColor: Colors.black,
  //                                   fontFamily: fontFamily,
  //                                 ),
  //                                 Spacer(),
  //                                 Column(
  //                                   crossAxisAlignment: CrossAxisAlignment.end,
  //                                   children: [
  //                                     CustomTextWidget(
  //                                       text: "£12,000",
  //                                       fontWeight: FontWeight.w400,
  //                                       fontSize: 16.0,
  //                                       fontColor: Colors.black,
  //                                       fontFamily: fontFamily,
  //                                     ),
  //                                     Row(
  //                                       children: [
  //                                         CustomTextWidget(
  //                                           text: "£3,000 ",
  //                                           fontWeight: FontWeight.w700,
  //                                           fontSize: 10.0,
  //                                           fontColor: AppColors.greyColor,
  //                                           fontFamily: fontFamily,
  //                                         ),
  //                                         CustomTextWidget(
  //                                           text: "Monthly",
  //                                           fontWeight: FontWeight.w400,
  //                                           fontSize: 10.0,
  //                                           fontColor: AppColors.greyColor,
  //                                           fontFamily: fontFamily,
  //                                         ),
  //                                       ],
  //                                     ),
  //                                   ],
  //                                 ),
  //                               ],
  //                             ),
  //                             20.verticalSpace,
  //                             CustomTextWidget(
  //                               text: "March 2024 - December 2024",
  //                               fontWeight: FontWeight.w400,
  //                               fontSize: 10.0,
  //                               fontColor: Colors.black,
  //                               fontFamily: fontFamily,
  //                             ),
  //                           ],
  //                         ),
  //                       ),
  //                     ),
  //                     16.verticalSpace,
  //                     const CustomTextWidget(
  //                       text: "Accept the invite to view more money circle details, including next payin and your turn.",
  //                       fontWeight: FontWeight.w400,
  //                       fontSize: 10.0,
  //                       fontColor: Colors.black,
  //                       fontFamily: fontFamily,
  //                     ),
  //                     20.verticalSpace,
  //                     const Row(
  //                       mainAxisAlignment: MainAxisAlignment.start,
  //                       crossAxisAlignment: CrossAxisAlignment.start,
  //                       children: [
  //                         CustomTextWidget(
  //                           text: "Late policy: ",
  //                           fontWeight: FontWeight.w700,
  //                           fontSize: 10.0,
  //                           fontColor: Colors.black,
  //                           fontFamily: fontFamily,
  //                         ),
  //                         Expanded(
  //                           child: CustomTextWidget(
  //                             text: "24 hour lateness will lead to cancelling your place in this circle.",
  //                             fontWeight: FontWeight.w400,
  //                             fontSize: 10.0,
  //                             fontColor: Colors.black,
  //                             fontFamily: fontFamily,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                     16.verticalSpace,
  //                     CustomOutlinedButton(
  //                       height: 44,
  //                       onTap: (){
  //                         Get.toNamed(CircleScreen.name);
  //                       },
  //                       text: 'Accept and join',
  //                       textColor: AppColors.white,
  //                       enabledColor: AppColors.primaryLight,
  //                     ),
  //                     12.verticalSpace,
  //                     CustomPrimaryButton(
  //                       buttonHeight: 44,
  //                       onTap: (){ },
  //                       buttonName: 'Cancel',
  //                       textColor: AppColors.primaryLight,
  //                       bgColor: AppColors.greyColor,
  //                       borderColor: Colors.transparent,
  //                     ),
  //                     12.verticalSpace,
  //                   ],
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  static Future openAlertDialog({
    required String title,
    required String message,
    VoidCallback? onNoTap,
    required VoidCallback onYesTap,
  }) {
    return Get.generalDialog(
      barrierLabel: "",
      barrierDismissible: true,
      pageBuilder: (_, a1, a2) {
        return Center(
          child: Card(
            shape: 5.toRoundedRectRadius(),
            color: Colors.white,
            margin: REdgeInsets.symmetric(horizontal: 24),
            child: Padding(
              padding: REdgeInsets.symmetric(horizontal: 24.0, vertical: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(width: double.maxFinite, height: 12.h),
                  titleText(title),
                  16.verticalSpace,
                  messageText(message),
                  SizedBox(width: double.maxFinite, height: 32.h),
                  buttonsBar(onButton1Tap: onNoTap, onButton2Tap: onYesTap),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
