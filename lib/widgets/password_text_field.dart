import 'package:financial_familia/common_imports.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../generated/assets.dart';
import 'custom_textfield.dart';

class PasswordTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? textFieldName;
  final String? hintText;
  final RxBool obsecure;
  final String? error;
  final Function(String)? onTextChange;

  const PasswordTextField(
      {super.key,
      required this.controller,
      this.textFieldName,
      this.hintText,
      this.error,
      this.onTextChange,
      required this.obsecure});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return CustomTextField(
        controller: controller,
        textFieldName: textFieldName ?? "Password",
        hintText: hintText ?? "Password",
        textInputAction: TextInputAction.done,
        // prefixIcon: SvgPicture.asset(
        //   Assets.svgTrash,
        //   width: 24.r,
        //   height: 24.r,
        // ).paddingOnly(left: 10.r),
        error: error,
        showPassword: obsecure(),
        onChanged: onTextChange,
        suffixIcon: IconButton(
          onPressed: obsecure.toggle,
          icon: Icon(
            obsecure.isTrue ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
            color:
            obsecure.isTrue ? Colors.grey : Get.theme.colorScheme.secondary,
            size: 20.r,
          ),
        ),
      );
    });
  }
}
