import '../common_imports.dart';
import '../common_widgets/custom_outlined_button.dart';
import '../theme/app_colors.dart';
import '../utils/constants.dart';
import 'custom_text_widget.dart';

enum VoteCardType {
  secondAdmin,
  changeTurn,
}

class VoteCardWidget extends StatelessWidget {
  final int votesRemaining;
  final VoteCardType type;
  final bool isOwner;

  final String headingText;
  final String? howItWorksText;
  final VoidCallback? onHowItWorksTap;
  final String primaryButtonText;
  final VoidCallback onPrimaryButtonTap;
  final String? secondaryButtonText;
  final VoidCallback? onSecondaryButtonTap;
  final Color? primaryButtonTextColor;
  final Color? primaryButtonBgColor;

  const VoteCardWidget({
    Key? key,
    required this.votesRemaining,
    required this.type,
    required this.isOwner,
    required this.headingText,
    this.howItWorksText,
    this.onHowItWorksTap,
    required this.primaryButtonText,
    required this.onPrimaryButtonTap,
    this.secondaryButtonText,
    this.onSecondaryButtonTap,
    this.primaryButtonTextColor,
    this.primaryButtonBgColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.appbarBackgroundColor,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(
          color: AppColors.greyColor,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: REdgeInsets.symmetric(vertical: 14.0, horizontal: 14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Votes Remaining Tag
            Visibility(
              visible: votesRemaining > 0,
              child: Container(
                padding: REdgeInsets.symmetric(vertical: 4, horizontal: 8),
                decoration: BoxDecoration(
                  color: AppColors.lightYellowColor,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: CustomTextWidget(
                  text: "$votesRemaining votes remaining",
                  fontColor: AppColors.yellowColor,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w400,
                  fontFamily: fontFamily,
                ),
              ),
            ),
            8.verticalSpace,

            // Heading
            CustomTextWidget(
              text: headingText,
              fontWeight: FontWeight.w400,
              fontSize: 16.sp,
              fontColor: AppColors.lightBlack,
              fontFamily: fontFamily,
            ),
            14.verticalSpace,

            // Dynamic Row
      Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (secondaryButtonText == null) ...[
            // Show "How it works" only when there's no secondary button
            Expanded(
              child: howItWorksText != null
                  ? GestureDetector(
                onTap: onHowItWorksTap,
                child: CustomTextWidget(
                  text: howItWorksText!,
                  fontWeight: FontWeight.w400,
                  fontSize: 10.sp,
                  fontColor: AppColors.greyColor200,
                  fontFamily: fontFamily,
                  textDecoration: TextDecoration.underline,
                ),
              )
                  : const SizedBox.shrink(),
            ),
            Expanded(
              child: CustomOutlinedButton(
                height: 44,
                onTap: onPrimaryButtonTap,
                text: primaryButtonText,
                textColor:
                primaryButtonTextColor ?? AppColors.white,
                borderColor: AppColors.lightSurfaceGray,
                enabledColor:
                primaryButtonBgColor ?? AppColors.primaryLight,
              ),
            ),
          ] else ...[
            // If we have a secondary button → show 2 buttons only
            Expanded(
              child: CustomOutlinedButton(
                height: 44,
                onTap: onSecondaryButtonTap,
                text: secondaryButtonText!,
                textColor: AppColors.white,
                borderColor: AppColors.redColor,
                enabledColor: AppColors.redColor,
              ),
            ),
            8.horizontalSpace,
            Expanded(
              child: CustomOutlinedButton(
                height: 44,
                onTap: onPrimaryButtonTap,
                text: primaryButtonText,
                textColor: AppColors.white,
                borderColor: AppColors.lightSurfaceGray,
                enabledColor: AppColors.primaryLight,
              ),
            ),
          ],
        ],
      ),
      ],
        ),
      ),
    );
  }
}
