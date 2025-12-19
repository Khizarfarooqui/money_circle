import '../common_imports.dart';
import '../theme/app_colors.dart';
import '../utils/constants.dart';
import 'custom_text_widget.dart';

class SecondAdminWidget extends StatelessWidget {
  final String username;
  final String profileImageUrl;
  final bool isYou;
  final int voteCount;
  final VoidCallback onAddAdmin;
  final VoidCallback onProfileTap;

  const SecondAdminWidget({
    super.key,
    required this.username,
    required this.profileImageUrl,
    required this.isYou,
    required this.voteCount,
    required this.onAddAdmin,
    required this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Row(
        children: [
          // Profile Image
          GestureDetector(
            onTap: onProfileTap,
            child: CircleAvatar(
              radius: 15,
              backgroundImage: profileImageUrl.contains("http")
                  ? NetworkImage(profileImageUrl)
                  : AssetImage(profileImageUrl) as ImageProvider,
            ),
          ),

          12.horizontalSpace,

          // Username
          Expanded(
            child: GestureDetector(
              onTap: onProfileTap,
              child: CustomTextWidget(
                text: isYou ? 'You' : username,
                fontColor: AppColors.lightBlack,
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                fontFamily: fontFamily,
              ),
            ),
          ),

          // Vote Count
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: CustomTextWidget(
              text: '$voteCount',
              fontColor: AppColors.lightBlack,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              fontFamily: fontFamily,
            ),
          ),
          30.horizontalSpace,

          // Add Admin Button
          GestureDetector(
            onTap: onAddAdmin,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(6),
              ),
              child: CustomTextWidget(
                text: 'Add Admin',
                fontColor: Colors.white,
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
