import '../common_imports.dart';
import '../theme/app_colors.dart';
import '../utils/constants.dart';
import 'custom_text_widget.dart';

class TurnRowWidget extends StatelessWidget {
  final int turnNumber;
  final String payoutMonth;
  final bool isMyTurn;
  final bool isOwnerTurn;
  final VoidCallback? onSwitchTap;

  const TurnRowWidget({
    super.key,
    required this.turnNumber,
    required this.payoutMonth,
    required this.isMyTurn,
    required this.isOwnerTurn,
    this.onSwitchTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CustomTextWidget(
            text: "Turn $turnNumber",
            fontWeight: FontWeight.w400,
            fontSize: 14.sp,
            fontColor: Colors.black,
            fontFamily: fontFamily,
          ),
          Container(
            padding: REdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.greyColor,
              borderRadius: BorderRadius.circular(20),
            ),
            alignment: Alignment.center,
            child: CustomTextWidget(
              text: "$payoutMonth pay-out",
              fontWeight: FontWeight.w400,
              fontSize: 10.sp,
              fontColor: AppColors.primary,
              fontFamily: fontFamily,
            ),
          ),

          /// Owner / My Turn / Switch
          if (isOwnerTurn || isMyTurn)
            Container(
              padding: REdgeInsets.symmetric(vertical: 2.0, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(20),
              ),
              alignment: Alignment.center,
              child: CustomTextWidget(
                text: isOwnerTurn ? "Owner" : "Your turn",
                fontWeight: FontWeight.w700,
                fontSize: 12.sp,
                fontColor: AppColors.greyColor300,
                fontFamily: fontFamily,
              ),
            )
          else
            GestureDetector(
              onTap: onSwitchTap,
              child: Container(
                padding: REdgeInsets.symmetric(vertical: 2.0, horizontal: 12),
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  // borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                child: CustomTextWidget(
                  text: "Switch",
                  fontWeight: FontWeight.w600,
                  fontSize: 12.sp,
                  fontColor: AppColors.white,
                  fontFamily: fontFamily,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
