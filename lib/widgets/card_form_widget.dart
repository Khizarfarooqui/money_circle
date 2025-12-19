import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/utils/constants.dart';
import 'package:financial_familia/widgets/select_card_expiry_sheet.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import '../theme/app_colors.dart';
import 'custom_text_widget.dart';
import 'custom_textfield.dart';

class CardFormWidget extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController cardNumberController;
  final TextEditingController expiryController;
  final TextEditingController securityCodeController;

  const CardFormWidget({
    super.key,
    required this.nameController,
    required this.cardNumberController,
    required this.expiryController,
    required this.securityCodeController,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        CustomTextWidget(
          text: "Card Number",
          fontColor: AppColors.greyColor400,
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
          fontFamily: fontFamily,
        ),
        8.verticalSpace,
        CustomTextField(
          controller: cardNumberController,
          hintText: "Type here",
          keyBoardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          inputFormatters: [
            MaskTextInputFormatter(
                mask: '#### #### #### ####', filter: {"#": RegExp(r'[0-9]')})
          ],
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter card number';
            }
            if (value.replaceAll(' ', '').length != 16) {
              return 'Card number must be 16 digits';
            }
            return null;
          },
        ),
        12.verticalSpace,
        Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextWidget(
                    text: "Expiry Date",
                    fontColor: AppColors.greyColor400,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    fontFamily: fontFamily,
                  ),
                  8.verticalSpace,
                  GestureDetector(
                    onTap: _showMonthYearPicker,
                    child: CustomTextField(
                      controller: expiryController,
                      hintText: "Type here",
                      keyBoardType: TextInputType.datetime,
                      textInputAction: TextInputAction.next,
                      enabled: false,
                      inputFormatters: [
                        MaskTextInputFormatter(
                            mask: '##/##', filter: {"#": RegExp(r'[0-9]')})
                      ],
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter expiry date';
                        }
                        return null;
                      },

                    ),
                  ),
                ],
              ),
            ),
            8.horizontalSpace,
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextWidget(
                    text: "CVV",
                    fontColor: AppColors.greyColor400,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    fontFamily: fontFamily,
                  ),
                  8.verticalSpace,
                  CustomTextField(
                    controller: securityCodeController,
                    hintText: "Type here",
                    keyBoardType: const TextInputType.numberWithOptions(),
                    textInputAction: TextInputAction.next,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                      LengthLimitingTextInputFormatter(3)
                    ],
                    validator: (value) {
                      if (value == null || value.length != 3) {
                        return 'CVV must be 3 digits';
                      }
                      return null;
                    },

                  ),
                ],
              ),
            ),
          ],
        ),
        12.verticalSpace,
        CustomTextWidget(
          text: "Name on Card",
          fontColor: AppColors.greyColor400,
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
          fontFamily: fontFamily,
        ),
        8.verticalSpace,
        CustomTextField(
          controller: nameController,
          hintText: "Type here",
          keyBoardType: TextInputType.name,
          textCapitalization: TextCapitalization.words,
          inputFormatters: [
            FilteringTextInputFormatter.deny(RegExp(r'\s\s')),
            FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]')),
            LengthLimitingTextInputFormatter(40)
          ],
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter name on card';
            }
            return null;
          },

        ),
      ],
    );
  }

  Future<void> _showMonthYearPicker() async {
    Get.bottomSheet(
      BottomSheet(
        backgroundColor: Colors.white,
        constraints:
        BoxConstraints.tightFor(width: double.maxFinite, height: double.maxFinite),
        builder: (_) {
          return SelectCardExpirySheet(
            onDoneButtonTap: (date) {
              expiryController.text = DateFormat("MM/yy").format(date);
            },
          );
        },
        onClosing: () {},
      ),
      backgroundColor: Colors.white,
    );
  }
}
