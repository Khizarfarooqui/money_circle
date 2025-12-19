import 'dart:ui';

import 'package:financial_familia/common_imports.dart';

import '../generated/assets.dart';
import '../secrets/api_secrets.dart';
import '../theme/app_colors.dart';
import '../utils/constants.dart';
import 'custom_text_widget.dart';

class CircleRatingUserTile extends StatelessWidget {
  final String username;
  final String profileImageUrl;
  final bool isYou;
  final bool showInvite;
  final bool isInvited;
  final bool isRemoved;
  final int rating;
  final bool showRemove;
  final VoidCallback? onInviteTap;
  final VoidCallback? onRemoveTap;
  final VoidCallback? onUserTap;

  const CircleRatingUserTile({
    super.key,
    required this.username,
    required this.profileImageUrl,
    required this.isYou,
    required this.showInvite,
    this.isInvited = false,
    this.isRemoved = false,
    required this.rating,
    this.showRemove = true, // 👈 default true
    this.onInviteTap,
    this.onRemoveTap,
    this.onUserTap,
  });

  @override
  Widget build(BuildContext context) {
    final isInviteFlow = showInvite;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: onUserTap,
              child: Row(
                children: [
                  CircleAvatar(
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
                  12.horizontalSpace,
                  Flexible(
                    child: Row(
                      children: [
                        Flexible(
                          child: CustomTextWidget(
                            text: isYou ? 'You' : username,
                            fontColor: AppColors.lightBlack,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            fontFamily: fontFamily,
                            textOverflow: TextOverflow.ellipsis,
                          ),
                        ),
                        8.horizontalSpace,
                        ...List.generate(
                          rating,
                              (index) => SvgPicture.asset(Assets.svgStar),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// Action Button (Invite / Remove)
          if (isInviteFlow || showRemove)
            GestureDetector(
              onTap: isInviteFlow
                  ? (isInvited ? null : onInviteTap)
                  : (isRemoved ? null : onRemoveTap),
              child: Container(
                padding:
                const EdgeInsets.symmetric(vertical: 2, horizontal: 16),
                decoration: BoxDecoration(
                  color: isInviteFlow
                      ? (isInvited
                      ? AppColors.greyColor
                      : AppColors.primaryLight)
                      : (isRemoved
                      ? AppColors.greyColor
                      : AppColors.redColor),
                  borderRadius: BorderRadius.circular(2),
                  border: Border.all(
                    color: isInviteFlow
                        ? (isInvited
                        ? AppColors.greyColor300
                        : AppColors.primaryLight)
                        : (isRemoved
                        ? AppColors.greyColor300
                        : AppColors.redColor),
                    width: 1.0,
                  ),
                ),
                child: CustomTextWidget(
                  text: isInviteFlow
                      ? (isInvited ? "Invited" : "Invite")
                      : (isRemoved ? "Removed" : "Remove"),
                  fontColor: isInviteFlow
                      ? (isInvited ? AppColors.lightBlack : AppColors.white)
                      : (isRemoved ? AppColors.lightBlack : AppColors.white),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: fontFamily,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
