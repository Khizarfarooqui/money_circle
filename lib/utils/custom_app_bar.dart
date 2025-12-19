import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../generated/assets.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_text_widget.dart';
import 'constants.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onBackButtonPressed;
  final Widget? actionButton;
  final Widget? leadingIcon;
  final String titleText;
  final bool? showHorizontalDivider;
  final Color? bgColor;
  final String? iconPath;
  final Color? iconColor;
  final Color? titleColor;
  final double? iconWidth;
  final bool showShadow;
  final bool centerTitle;
  bool onProfile;
  bool showBackIcon;

  CustomAppBar({
    Key? key,
    this.onBackButtonPressed,
    this.actionButton,
    required this.titleText,
    this.showHorizontalDivider,
    this.bgColor,
    this.leadingIcon,
    this.iconPath,
    this.iconColor,
    this.titleColor,
    this.iconWidth,
    this.showBackIcon = true,
    this.onProfile = false,
    this.showShadow = false,
    this.centerTitle = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: Container(
        padding: EdgeInsets.only(
          top: GetPlatform.isIOS
              ? MediaQuery.of(context).padding.top
              : MediaQuery.of(context).padding.top, // Safe area padding
        ),
        decoration: BoxDecoration(
          color: bgColor ?? AppColors.white,
          boxShadow: showShadow
              ? [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              spreadRadius: 2,
              offset: const Offset(0, 3),
            ),
          ]
              : [],
        ),
        child: SizedBox(
          height: preferredSize.height,
          width: Get.width,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center, // Keeps items vertically centered
            children: [
              if (showBackIcon)
                Padding(
                  padding: EdgeInsets.only(left: 8.0.sp), // small left spacing
                  child: IconButton(
                    padding: EdgeInsets.zero, // Remove extra padding
                    constraints: const BoxConstraints(), // Remove min size restriction
                    onPressed: onBackButtonPressed ?? () => Get.back(),
                    icon: iconPath != null
                        ? Image.asset(
                      iconPath!,
                      color: iconColor ?? AppColors.white,
                      height: 18.sp,
                      width: iconWidth ?? 7,
                    )
                        : SvgPicture.asset(
                      Assets.svgArrowLeft,
                      height: 18.sp,
                      width: iconWidth ?? 7,
                    ),
                  ),
                ),

              // Title next to back icon
              CustomTextWidget(
                text: titleText,
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
                fontColor: AppColors.lightBlack,
                fontFamily: fontFamily,
              ),

              const Spacer(),

              if (actionButton != null)
                Padding(
                  padding: EdgeInsets.only(right: 8.0.sp),
                  child: actionButton!,
                ),
            ],
          ),
        ),
      ),
    );

  }

  @override
  Size get preferredSize => Size.fromHeight(GetPlatform.isIOS ? 65.0 : 75.0);
}
