import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../generated/assets.dart';
import '../theme/app_colors.dart';
import '../utils/constants.dart';
import 'custom_text_widget.dart';

class CustomDropdownWidget<T> extends StatefulWidget {
  final String hint;
  final T? selectedValue;
  final void Function(T)? onItemSelected; // ab nullable banaya
  final List<DropdownMenuItem<T>>? items;

  final Color? buttonColor;
  final Color? borderColor;
  final double? borderRadius;
  final bool enabled; // 👈 new property

  const CustomDropdownWidget({
    super.key,
    required this.hint,
    required this.items,
    this.selectedValue,
    this.onItemSelected,
    this.buttonColor,
    this.borderColor,
    this.borderRadius,
    this.enabled = true, // default true
  });

  static DropdownMenuItem<T> menuItem<T>({
    required T value,
    required String text,
  }) {
    return DropdownMenuItem<T>(
      value: value,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0),
        child: CustomTextWidget(
          text: text,
          fontColor: AppColors.primary,
          fontFamily: fontFamily,
          fontWeight: FontWeight.w400,
          fontSize: 16.sp,
        ),
      ),
    );
  }

  @override
  State<CustomDropdownWidget<T>> createState() =>
      _CustomDropdownWidgetState<T>();
}

class _CustomDropdownWidgetState<T> extends State<CustomDropdownWidget<T>> {
  T? selectedValue;
  bool isDropdownOpened = false;

  @override
  void initState() {
    selectedValue = widget.selectedValue;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2<T>(
        isExpanded: true,
        hint: Row(
          children: [
            Expanded(
              child: CustomTextWidget(
                text: widget.hint,
                fontWeight: FontWeight.w400,
                fontColor: AppColors.greyColor,
                fontFamily: fontFamily,
                fontSize: 16.sp,
              ),
            ),
          ],
        ),
        items: widget.items,
        value: selectedValue,
        onChanged: widget.enabled
            ? (value) {
          if (value != null) {
            setState(() {
              selectedValue = value;
            });
            widget.onItemSelected?.call(value);
          }
        }
            : null, // 👈 disable selection when not enabled
        buttonStyleData: ButtonStyleData(
          height: 50,
          width: double.infinity,
          padding: const EdgeInsets.only(left: 14, right: 14),
          decoration: BoxDecoration(
            border: Border.all(
              width: 1,
              color: widget.borderColor ?? AppColors.greyColor,
            ),
            color: widget.enabled
                ? (widget.buttonColor ?? Colors.transparent)
                : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 8),
          ),
        ),
        iconStyleData: IconStyleData(
          icon: SvgPicture.asset(Assets.svgArrowDown,
              color: widget.enabled ? null : Colors.grey),
        ),
        dropdownStyleData: DropdownStyleData(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          maxHeight: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          offset: const Offset(-20, 0),
        ),
        menuItemStyleData: const MenuItemStyleData(),
        onMenuStateChange: (bool isOpen) {
          if (widget.enabled) {
            setState(() {
              isDropdownOpened = isOpen;
            });
          }
        },
      ),
    );
  }
}

