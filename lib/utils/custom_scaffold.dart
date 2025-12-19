import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../main.dart';
import '../theme/app_colors.dart';
import '../theme/scaffold_color.dart';
import 'custom_app_bar.dart';

class CustomScaffold extends StatelessWidget {
  final VoidCallback? onBackButton;
  final VoidCallback? onScreenTap;
  final String screenName;
  final String? titleText;
  final Color? titleColor;
  final String? iconPath;
  final Color? iconColor;
  final double? iconWidth;
  final bool avoidBottomInsets;
  final bool showAppBar;
  final bool showBackIcon;
  final bool showHorizontalDivider;
  final GlobalKey<ScaffoldState>? screenKey;
  final PreferredSizeWidget? appBar;
  final Widget? body;
  final Widget? bottomMenu;
  final Widget? sideDrawer;
  final bool extendBodyBehindAppBar;
  final FloatingActionButton? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final List<Widget>? persistentFooterButtons;
  final RxBool? isLoading;
  final bool showShadow;

  const CustomScaffold({
    super.key,
    this.onBackButton,
    required this.screenName,
    this.appBar,
    this.titleText,
    this.body,
    this.bottomMenu,
    this.sideDrawer,
    this.onScreenTap,
    this.iconColor,
    this.iconPath,
    this.iconWidth,
    this.titleColor = AppColors.white,
    this.avoidBottomInsets = true,
    this.showAppBar = true,
    this.showBackIcon = true,
    this.extendBodyBehindAppBar = false,
    this.showHorizontalDivider = true,
    this.showShadow = false,
    this.floatingActionButton,
    this.screenKey,
    this.persistentFooterButtons,
    this.isLoading,
    this.floatingActionButtonLocation,
  });


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: GetPlatform.isIOS
          ? (details) {
              if (details.velocity.pixelsPerSecond.dx > 0) {
                if (onBackButton != null) {
                  onBackButton!();
                } else {
                  Get.back();
                }
              }
            }
          : null,
      onTap: () {
        if (onScreenTap != null) onScreenTap!();
      },
      child: WillPopScope(
        onWillPop: () async {
          if (onBackButton != null) {
            onBackButton!();
          } else {
            Get.back();
          }
          return false;
        },
        child: Obx(()=>
          Scaffold(
            resizeToAvoidBottomInset: avoidBottomInsets,
            extendBodyBehindAppBar: extendBodyBehindAppBar,
            key: screenKey,
            persistentFooterButtons: persistentFooterButtons,
            appBar: showAppBar
                ? appBar ??
                    CustomAppBar(
                      bgColor: AppColors.appbarBackgroundColor,
                      showShadow: showShadow,
                      showBackIcon: showBackIcon,
                      titleColor: titleColor,
                      iconWidth: iconWidth,
                      iconPath: iconPath,
                      iconColor: iconColor,
                      showHorizontalDivider: showHorizontalDivider,
                      titleText: titleText ?? "",
                      onBackButtonPressed: () {
                        if (onBackButton != null) {
                          onBackButton!();
                        } else {
                          Get.back();
                        }
                      },
                    )
                : null,
            body: Stack(
              children: [
                if (body != null) Positioned.fill(child: body!),
                if (isLoading != null)
                  Obx(() {
                    if (isLoading!.value) {
                      return const Positioned.fill(
                        child: IgnorePointer(
                          ignoring: true,
                          child: Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),
                      );
                    } else {
                      return Container();
                    }
                  }),
              ],
            ),
            drawerEnableOpenDragGesture: false,
            drawer: sideDrawer,
            backgroundColor: ColorTheme.scaffoldBg.value,
            bottomNavigationBar: bottomMenu,
            floatingActionButton: floatingActionButton,
            floatingActionButtonLocation: floatingActionButtonLocation,
          ),
        ),
      ),
    );
  }
}
