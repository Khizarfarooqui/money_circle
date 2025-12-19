import 'package:financial_familia/common_imports.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../dialogs/app_dialogs.dart';

class SelectCardExpirySheet extends StatelessWidget {
  final ValueChanged<DateTime> onDoneButtonTap;

  SelectCardExpirySheet({
    super.key,
    required this.onDoneButtonTap,
  });

  DateTime selected = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          AppDialog.titleText("Select Expiry Date").paddingAll(20),
          Expanded(
            child: CupertinoDatePicker(
              mode: CupertinoDatePickerMode.monthYear,
              initialDateTime: selected,
              minimumYear: DateTime.now().year,
              maximumYear: DateTime.now().year + 50,
              onDateTimeChanged: (DateTime value) {
                selected = value;
              },
            ),
          ),
          AppDialog.buttonsBar(
            button1Text: "Close",
            button2Text: "Done",
            onButton2Tap: () {
              Get.back();
              onDoneButtonTap(selected);
            },
          ).paddingSymmetric(horizontal: 20),
          24.verticalSpace
        ],
      ),
    );
  }
}
