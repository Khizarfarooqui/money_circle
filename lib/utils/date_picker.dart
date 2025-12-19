import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

Future<DateTime?> selectDate({
  required BuildContext context,
  required Function(DateTime) onDateSelected,
  DateTime? initialDate,
  DateTime? firstDate,
  DateTime? lastDate,
}) async {
  DateTime dateTime = initialDate ?? DateTime.now();
  var result = await showDatePicker(
    context: context,
    initialDate: dateTime,
    firstDate: firstDate ?? DateTime(1900),
    lastDate: lastDate ?? DateTime(2100),
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppColors.primary,
            onPrimary: AppColors.white,

            surface: AppColors.white,
            onSurface: AppColors.lightBlack,
          ),
          dialogBackgroundColor: AppColors.white,
        ),
        child: child!,
      );
    },
  );

  if (result != null) {
    onDateSelected(result);
    return result; // Return the selected date
  }
  return null; // Return null if no date was selected
}
