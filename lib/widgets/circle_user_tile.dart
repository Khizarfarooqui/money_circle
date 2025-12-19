import 'package:flutter/material.dart';

import '../common_imports.dart';
import '../generated/assets.dart';
import '../secrets/api_secrets.dart';
import '../theme/app_colors.dart';
import '../utils/constants.dart';
import 'custom_text_widget.dart';

class CircleUserTile extends StatelessWidget {
  final String username;
  final String profileImageUrl;
  final bool isYou;
  final bool isCircleOwner;
  final bool isSecondAdmin;
  final String joinedDate;
  final int? rating;
  final VoidCallback onProfileTap; // ✅ new property

  const CircleUserTile({
    super.key,
    required this.username,
    required this.profileImageUrl,
    required this.isYou,
    required this.isCircleOwner,
    required this.isSecondAdmin,
    required this.joinedDate,
    this.rating,
    required this.onProfileTap, // ✅ required
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Row(
        children: [
          // ✅ Avatar clickable
          GestureDetector(
            onTap: onProfileTap,
            child: CircleAvatar(
              radius: 19,
              backgroundImage: profileImageUrl.isNotEmpty
                  ? NetworkImage(ApiSecrets.imageUrlFor(profileImageUrl))
                  : null,
              child: profileImageUrl.isEmpty
                  ? SvgPicture.asset(
                Assets.svgUser,
                width: 24,
                height: 24,
              )
                  : null,
            ),
          ),
          12.horizontalSpace,

          // ✅ Name clickable
          Expanded(
            child: GestureDetector(
              onTap: onProfileTap,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CustomTextWidget(
                        text: isYou ? 'You' : username,
                        fontColor: AppColors.lightBlack,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        fontFamily: fontFamily,
                      ),
                      8.horizontalSpace,
                      if (isCircleOwner)
                        _buildTag("Circle owner", AppColors.lightGreenColor,
                            AppColors.darkGreenColor)
                      else if (isSecondAdmin)
                        _buildTag("Second admin", AppColors.lightGreenColor,
                            AppColors.darkGreenColor),
                      if (!isYou &&
                          !isCircleOwner &&
                          !isSecondAdmin &&
                          rating != null) ...[
                        2.horizontalSpace,
                        Row(
                          children: List.generate(
                            rating!,
                                (index) => Padding(
                              padding: const EdgeInsets.only(right: 2),
                              child: SvgPicture.asset(
                                Assets.svgStar,
                                height: 12,
                                width: 12,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),

          CustomTextWidget(
            text: joinedDate,
            fontColor: AppColors.greyColor300,
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            fontFamily: fontFamily,
          ),
        ],
      ),
    );
  }

  Widget _buildTag(String role, Color bgColor, Color textColor) {
    return Container(
      margin: const EdgeInsets.only(left: 4),
      padding: REdgeInsets.symmetric(vertical: 4, horizontal: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: CustomTextWidget(
        text: role,
        fontColor: textColor,
        fontSize: 10.sp,
        fontWeight: FontWeight.w400,
        fontFamily: fontFamily,
      ),
    );
  }

  String _formatDate(DateTime date) {
    return "${_monthAbbr(date.month)} ${date.day}, ${date.year}";
  }

  String _monthAbbr(int month) {
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month];
  }
}
