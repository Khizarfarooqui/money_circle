import 'package:financial_familia/widgets/progress_timeline.dart';

import '../common_imports.dart';
import '../generated/assets.dart';
import '../theme/app_colors.dart';
import '../utils/constants.dart';
import 'custom_text_widget.dart';

class CircleCardWidget extends StatelessWidget {
  final String circleName;
  final String totalAmount;
  final double monthlyAmount;
  final String startLabel;
  final String endLabel;
  final String? nextPayIn;
  final int? duration;
  final int completedCount;
  final int? myTurn;
  final VoidCallback onViewTap;
  final VoidCallback? onEditTap;
  final String frequency;
  final String status;
  final bool showEdit;

  const CircleCardWidget({
    super.key,
    required this.circleName,
    required this.totalAmount,
    required this.monthlyAmount,
    required this.startLabel,
    required this.endLabel,
    this.nextPayIn,
    required this.duration,
    required this.completedCount,
    required this.myTurn,
    required this.onViewTap,
    this.onEditTap,
    required this.frequency,
    this.status = "active",
    this.showEdit = false,
  });

  @override
  Widget build(BuildContext context) {
    final isFinished = status.toLowerCase() == "finished";

    return Container(
      padding: REdgeInsets.symmetric(horizontal: 14.0, vertical: 16.0),
      decoration: BoxDecoration(
        color: isFinished ? AppColors.white : AppColors.lightSurfaceBlue,
        borderRadius: BorderRadius.circular(8.0),
        border: isFinished
            ? Border.all(
          color: AppColors.greyColor.withOpacity(0.3),
          width: 1,
        )
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            offset: const Offset(2, 3),
            blurRadius: 6,
          ),

        ],

      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isFinished)
            Container(
              decoration: BoxDecoration(
                color: AppColors.lightGreenColor,
                borderRadius: BorderRadius.circular(8.0),
              ),
              padding: const EdgeInsets.all(8.0),
              child: const CustomTextWidget(
                text: "Finished",
                fontWeight: FontWeight.w400,
                fontSize: 14.0,
                fontColor: AppColors.darkGreenColor,
                fontFamily: fontFamily,
              ),
            ),

          Row(
            children: [
              CustomTextWidget(
                text: circleName,
                fontWeight: FontWeight.w600,
                fontSize: 16.0,
                fontColor: Colors.black,
                fontFamily: fontFamily,
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  CustomTextWidget(
                    text: "£$totalAmount",
                    fontWeight: FontWeight.w400,
                    fontSize: 16.0,
                    fontColor: Colors.black,
                    fontFamily: fontFamily,
                  ),
                  Row(
                    children: [
                      CustomTextWidget(
                        text: "£${monthlyAmount.toStringAsFixed(2)} ",
                        fontWeight: FontWeight.w700,
                        fontSize: 10.0,
                        fontColor: AppColors.greyColor,
                        fontFamily: fontFamily,
                      ),
                      CustomTextWidget(
                        text: frequency,
                        fontWeight: FontWeight.w400,
                        fontSize: 10.0,
                        fontColor: AppColors.greyColor,
                        fontFamily: fontFamily,
                      ),
                    ],
                  ),
                ],
              )
            ],
          ),
          8.verticalSpace,
          Divider(color: AppColors.greyColor.withOpacity(0.3), thickness: 1),
          12.verticalSpace,

          // Timeline
          ProgressTimeline(
            duration: duration,
            completedCount: completedCount,
            myTurn: myTurn,
            startLabel: startLabel,
            endLabel: endLabel,
            frequency: frequency,
            showNowIndicator: !isFinished,
          ),

          8.verticalSpace,
          Divider(color: AppColors.greyColor.withOpacity(0.3), thickness: 1),
          8.verticalSpace,

          Row(
            mainAxisAlignment:
            isFinished ? MainAxisAlignment.center : MainAxisAlignment.start,
            children: [
              if (!isFinished && nextPayIn != null)
                CustomTextWidget(
                  text: "Next pay-in: $nextPayIn",
                  fontWeight: FontWeight.w400,
                  fontSize: 10.0,
                  fontColor: AppColors.lightBlack,
                  fontFamily: fontFamily,
                ),

              if (isFinished) ...[
                Row(
                  children: [
                    InkWell(
                      onTap: onViewTap,
                      child: CustomTextWidget(
                        text: "View",
                        fontWeight: FontWeight.w400,
                        fontSize: 10.sp,
                        fontColor: AppColors.primary,
                        fontFamily: fontFamily,
                      ),
                    ),
                    4.horizontalSpace,
                    SvgPicture.asset(Assets.svgIconArrowRight),
                  ],
                ),
              ] else ...[
                const Spacer(),
                if (showEdit && onEditTap != null) ...[
                  InkWell(
                    onTap: onEditTap,
                    child: Row(
                      children: [
                        CustomTextWidget(
                          text: "Edit",
                          fontWeight: FontWeight.w400,
                          fontSize: 10.sp,
                          fontColor: AppColors.primary,
                          fontFamily: fontFamily,
                        ),
                        4.horizontalSpace,
                        const Icon(Icons.edit, size: 12),
                      ],
                    ),
                  ),
                  20.horizontalSpace,
                ],
                InkWell(
                  onTap: onViewTap,
                  child: CustomTextWidget(
                    text: "View",
                    fontWeight: FontWeight.w400,
                    fontSize: 10.sp,
                    fontColor: AppColors.primary,
                    fontFamily: fontFamily,
                  ),
                ),
                4.horizontalSpace,
                SvgPicture.asset(Assets.svgIconArrowRight),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
