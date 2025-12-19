import 'package:financial_familia/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/text_styles.dart';

class CustomTextFields extends StatelessWidget {
  const CustomTextFields({
    super.key,
    this.controller,
    this.hintStyle,
    this.textCapitalization,
    this.hintText,
    this.obscureText = false,
    this.showEyeIcon = false,
    this.isPasswordField = false,
    this.isRequired = false,
    this.togglePasswordVisibility,
    this.maxLines,
    this.prefixIcon,
    this.keyboardType,
    this.maxLength,
  });

  final TextCapitalization? textCapitalization;
  final TextEditingController? controller;
  final String? hintText;
  final TextStyle? hintStyle;
  final Widget? prefixIcon;
  final bool? obscureText;
  final bool showEyeIcon;
  final bool isPasswordField;
  final VoidCallback? togglePasswordVisibility;
  final int? maxLines;
  final bool isRequired;
  final TextInputType? keyboardType;
  final int? maxLength;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: TextField(
        textCapitalization: textCapitalization ?? TextCapitalization.none,
        controller: controller,
        keyboardType: keyboardType ?? TextInputType.text,
        obscureText: obscureText ?? false,
        maxLines: maxLines ?? 1,
        maxLength: maxLength,
        decoration: InputDecoration(
          counterText: '',
          prefixIcon: prefixIcon,
          hintText: hintText,
          hintStyle: hintStyle ?? TextStyles.hintTextStyle,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 0,
            horizontal: 10,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: const BorderSide(color: Color(0xFFC4C7D0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: const BorderSide(color: Color(0xFFC4C7D0)),
          ),
          filled: true,
          fillColor: AppColors.white,
          suffixIcon:
              isPasswordField
                  ? GestureDetector(
                    onTap: togglePasswordVisibility,
                    child: Icon(
                      obscureText! ? Icons.visibility_off : Icons.visibility,
                    ),
                  )
                  : null,
        ),
      ),
    );
  }
}
