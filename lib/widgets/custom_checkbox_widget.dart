import 'package:financial_familia/utils/constants.dart';
import 'package:financial_familia/utils/extensions/num_extensions.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../theme/app_colors.dart';

class CustomCheckbox extends StatelessWidget {
  final bool isChecked;

  const CustomCheckbox({super.key, required this.isChecked});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.zero,
      width: 16.r,
      height: 16.r,
      decoration: BoxDecoration(
        color: isChecked ? AppColors.primary : Colors.white,
        borderRadius: 3.toRadius().r,
        border: Border.all(
          color: isChecked ? Get.theme.primaryColor : Get.theme.dividerColor,
        ),
      ),
      child: const FittedBox(child: Icon(Icons.check, color: Colors.white)),
    );
  }
}

class CustomCheckboxWidget extends StatelessWidget {
  final bool isChecked;
  final String text;
  final TextStyle? textStyle;
  final VoidCallback onTap;

  const CustomCheckboxWidget({
    super.key,
    required this.isChecked,
    required this.text,
    this.textStyle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomCheckbox(isChecked: isChecked),
          8.horizontalSpace,
          Flexible(
            child: Text(
              text,
              style: textStyle ??
                  TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w400,
                    fontFamily: fontFamily,
                    color: AppColors.greyColor,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
