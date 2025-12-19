import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../generated/assets.dart';
import '../screens/select_payment_method/controller/select_payment_method_controller.dart';
import '../theme/app_colors.dart';
import '../utils/frequent_functions.dart';
import 'custom_text_widget.dart';

class SavedCardWidget extends StatelessWidget {
  final BankCardDetails card;
  final Widget? trailing;

  const SavedCardWidget({
    super.key,
    required this.card,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return _savedCard();
  }

  Widget _savedCard() {
    final expYear = card.expiryYear.toString();

    return Container(
      padding: REdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.lightSurfaceBlue,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          //card icon
          SvgPicture.asset(
            Assets.svgApplePay,
            width: 28.r,
            height: 28.r,
          ),
          16.horizontalSpace,
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextWidget(
                  text: "${card.cardBrand}",
                  fontColor: Colors.white,
                  fontSize: 14.sp,
                ),
                CustomTextWidget(
                  text: "**** **** **** ${card.last4}",
                  fontColor: Colors.white,
                  fontSize: 14.sp,
                ),
                4.verticalSpace,
                CustomTextWidget(
                  text:
                  "Expiry: ${FrequentFunctions.toTwoDigits(card.expiryMonth)}/${(expYear.length > 2) ? expYear.substring(expYear.length - 2, expYear.length) : expYear}",
                  fontColor: Colors.white,
                  fontSize: 12.sp,
                ),
              ],
            ),
          ),
          trailing ?? const SizedBox.shrink(),
        ],
      ),
    );
  }
}
