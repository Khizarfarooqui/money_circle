import '../common_imports.dart';
import '../common_widgets/custom_outlined_button.dart';
import '../generated/assets.dart';
import '../theme/app_colors.dart';
import '../utils/constants.dart';
import 'custom_text_widget.dart';

class MembershipCategoryCard extends StatelessWidget {
  final String title;
  final List<String> features;
  final String? price;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onButtonTap;
  final bool showActionButton;


  const MembershipCategoryCard({
    Key? key,
    required this.title,
    required this.features,
    required this.isSelected,
    required this.onTap,
    required this.onButtonTap,
    this.showActionButton = false,
    this.price,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.darkSurfaceBlue
                  : AppColors.lightSurfaceBlue,
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(
                color: AppColors.greyColor,
                width: 1.0,
              ),
            ),
            padding: REdgeInsets.symmetric(vertical: 20.0, horizontal: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CustomTextWidget(
                      text: title,
                      fontFamily: fontFamily,
                      fontColor:
                      isSelected ? AppColors.primary : AppColors.lightBlack,
                      fontWeight: FontWeight.w600,
                    ),
                    const Spacer(),
                    if (isSelected) SvgPicture.asset(Assets.svgCheckbox),
                  ],
                ),
                23.verticalSpace,
                ...features.map(
                      (feature) => CustomTextWidget(
                    text: '• $feature',
                    fontFamily: fontFamily,
                    fontColor: isSelected
                        ? AppColors.primary
                        : AppColors.greyColor200,
                    fontWeight: FontWeight.w400,
                    fontSize: 12.sp,
                  ),
                ),
                23.verticalSpace,
                CustomTextWidget(
                  text: (price != null && price != '0.0') ? '£$price' : 'Free',
                  fontFamily: fontFamily,
                  fontColor: isSelected ? AppColors.primary : AppColors.lightBlack,
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                ),

                15.verticalSpace,
              ],
            ),
          ),
        ),
        12.verticalSpace,
        // Visibility(
        //   visible: showActionButton && !(title.toLowerCase() == 'Bronze' && (price == null || price == '0.0')),
        //   child: Column(
        //     children: [
        //       16.verticalSpace,
        //       CustomOutlinedButton(
        //         text: _getButtonText(),
        //         height: 41,
        //         textColor: AppColors.white,
        //         borderColor: isSelected ? AppColors.redColor : AppColors.primary,
        //         enabledColor: isSelected ? AppColors.redColor : AppColors.primary,
        //         onTap: onButtonTap,
        //       ),
        //       16.verticalSpace,
        //     ],
        //   ),
        // ),
        Visibility(
          visible: showActionButton && !(isSelected && title.toLowerCase() == 'bronze'),
          child: Column(
            children: [
              16.verticalSpace,
              CustomOutlinedButton(
                text: _getButtonText(),
                height: 41,
                textColor: AppColors.white,
                borderColor: isSelected ? AppColors.redColor : AppColors.primary,
                enabledColor: isSelected ? AppColors.redColor : AppColors.primary,
                onTap: onButtonTap,
              ),
              16.verticalSpace,
            ],
          ),
        ),
      ],
    );
  }

  String _getButtonText() {
    if (isSelected) return 'Unsubscribe';

    switch (title.toLowerCase()) {
      case 'gold':
        return 'Upgrade to Gold';
      case 'silver':
        return 'Upgrade to Silver';
      case 'bronze':
        return 'Subscribe to Bronze';
      default:
        return 'Subscribe';
    }
  }
}
