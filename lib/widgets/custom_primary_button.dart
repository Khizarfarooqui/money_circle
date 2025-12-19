import 'package:financial_familia/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../theme/app_colors.dart';
import 'custom_text_widget.dart';

class CustomPrimaryButton extends StatelessWidget {
  static const kDefaultButtonHeight = 54.0;

  static BoxDecoration decoration = BoxDecoration(
    border: Border.all(
      width: 1.5,
      color: AppColors.primary,
    ),
    color: AppColors.primary,
    borderRadius: BorderRadius.circular(8),
  );

  final String buttonName;
  final Function onTap;
  final bool isLoading;
  final bool isButtonDisable;
  final Color? bgColor;
  final Color? borderColor;
  final Color? textColor;
  final double borderRadius;
  final double? buttonHeight;

  const CustomPrimaryButton({
    Key? key,
    required this.buttonName,
    required this.onTap,
    this.isLoading = false,
    this.isButtonDisable = false,
    this.borderRadius = 8,
    this.bgColor,
    this.textColor,
    this.borderColor,
    this.buttonHeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (isButtonDisable || isLoading) {
          return;
        }
        onTap();
      },
      child: Container(
        height: buttonHeight ?? kDefaultButtonHeight,
        width: Get.width,
        decoration: decoration.copyWith(
          border: Border.all(
            width: 1.5,
            color: isButtonDisable
                ? Colors.transparent
                : (borderColor ?? AppColors.primary),
          ),
          color: isButtonDisable
              ? AppColors.greyColor
              : bgColor ?? AppColors.primary,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(
          vertical: 8.0,
          horizontal: 20.0,
        ),
        child: FittedBox(
          child: CustomTextWidget(
            text: buttonName,
            fontColor: textColor ?? AppColors.white,
            fontFamily: fontFamily,
            fontSize: 16.0.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
