import 'package:financial_familia/theme/app_colors.dart';
import 'package:financial_familia/utils/extensions/object_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../utils/constants.dart';
import 'custom_text_widget.dart';

class CustomTextField extends StatelessWidget {
  String hintText = "";
  String textFieldName = "";
  bool enabled = true;
  bool isAllProduct = false;
  bool isPassword = false;
  bool showPassword = false;
  Widget? suffixIcon;
  Widget? prefixIcon;
  List<TextInputFormatter>? inputFormatters;
  Color color = Colors.white;
  Color? borderColor;
  Color? textColor;
  Color? bgColor;
  int? maxLength;
  final int? maxLines;
  TextInputType? keyBoardType;
  double? fontSize;
  Function(String text)? onChanged;
  bool readOnly = false;
  Color? fillColor;
  double? radius;
  TextEditingController? controller;
  TextCapitalization? textCapitalization;
  bool isMultiLine = false;
  FocusNode? focusNode;
  double? height;
  double width = Get.width;
  double paddingHorizontal;
  bool autoCorrect = false;
  bool showMaxWordsText = false;
  bool isOptional = false;
  Function()? onTap;
  TextInputAction? textInputAction;
  List<String> autofillHints = <String>[];
  String? Function(String?)? validator;
  final String? error;

  CustomTextField({
    super.key,
    this.hintText = "",
    this.textFieldName = '',
    this.enabled = true,
    this.isAllProduct = false,
    this.isPassword = false,
    this.showPassword = false,
    this.suffixIcon,
    this.prefixIcon,
    this.color = Colors.white,
    this.textColor,
    this.maxLength,
    this.bgColor,
    this.keyBoardType,
    this.fontSize,
    this.onChanged,
    this.borderColor,
    this.readOnly = false,
    this.fillColor,
    this.radius,
    this.controller,
    this.textCapitalization,
    this.isMultiLine = false,
    this.focusNode,
    this.maxLines,
    this.height,
    this.width = double.infinity,
    this.textInputAction,
    this.paddingHorizontal = 0,
    this.inputFormatters,
    this.onTap,
    this.autofillHints = const [],
    this.autoCorrect = false,
    this.showMaxWordsText = false,
    this.isOptional = false,
    this.validator,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (textFieldName != null && textFieldName.trim().isNotEmpty)
          Row(
          children: [
            CustomTextWidget(
              text: textFieldName,
              fontFamily: fontFamily,
              fontWeight: FontWeight.w400,
              fontSize: 14.sp,
              fontColor: AppColors.lightBlack,
            ),
            isOptional ?
            CustomTextWidget(
              text: " (optional)",
              fontFamily: fontFamily,
              fontWeight: FontWeight.w400,
              fontSize: 14.sp,
              fontColor: AppColors.greyColor,
            ) : SizedBox(),
          ],
        ),
        Container(
          decoration: BoxDecoration(
            color: bgColor ?? Colors.transparent,
            borderRadius: BorderRadius.circular(radius ?? 10),
          ),
          constraints: const BoxConstraints(minHeight: 40),
          child: TextFormField(
            validator: validator,
            cursorColor: AppColors.greyColor,
            readOnly: readOnly,
            onTap: onTap,
            focusNode: focusNode,
            enabled: enabled,
            controller: controller,
            maxLines: maxLines ?? 1,
            obscureText: showPassword,
            inputFormatters: inputFormatters,
            textCapitalization: textCapitalization ?? TextCapitalization.none,
            textAlign: TextAlign.start,
            textAlignVertical: TextAlignVertical.center,
            keyboardType: keyBoardType,
            style: TextStyle(
              color: textColor ?? AppColors.lightBlack,
              fontFamily: fontFamily,
            ),
            obscuringCharacter: '*',
            decoration: InputDecoration(
              alignLabelWithHint: true,
              errorText: error?.isNotEmpty == true ? error : null,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), // Simulate 40 height
              border: border(radius: radius ?? 10),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 10),
                borderSide: BorderSide(
                  color: borderColor ?? AppColors.greyColor,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 10),
                borderSide: const BorderSide(color: AppColors.greyColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 10),
                borderSide: const BorderSide(color: AppColors.primary),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 10),
                borderSide: const BorderSide(color: AppColors.redColor),
              ),
              filled: true,
              counterText: "",
              suffixIcon: Padding(
                padding: const EdgeInsets.only(right: 12, left: 12),
                child: suffixIcon,
              ),
              prefixIcon: prefixIcon != null
                  ? Padding(
                padding: const EdgeInsets.only(right: 6, left: 12),
                child: prefixIcon,
              )
                  : null,
              prefixIconConstraints: prefixIcon != null
                  ? const BoxConstraints(minWidth: 24, maxHeight: 24)
                  : null,
              hintStyle: const TextStyle(
                color: AppColors.greyColor,
                fontFamily: fontFamily,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
              hintText: hintText,
              fillColor: fillColor ?? Colors.transparent,
            ),
            onChanged: (text) {
              if (onChanged != null) {
                onChanged!(text);
              }
            },
          ),
        ),
      ],
    );
  }

  InputBorder border({required double radius, bool isFocused = false}) {
    return OutlineInputBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(radius),
        ),
        borderSide: const BorderSide(color: Colors.transparent, width: 1));
  }
}
