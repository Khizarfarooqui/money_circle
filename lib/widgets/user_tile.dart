import '../common_imports.dart';
import '../generated/assets.dart';
import '../secrets/api_secrets.dart';
import '../theme/app_colors.dart';
import '../utils/constants.dart';
import 'custom_text_widget.dart';

class UserTile extends StatelessWidget {
  final String name;
  final String? profilePic; // can be null
  final VoidCallback? onTap;

  const UserTile({
    Key? key,
    required this.name,
    this.profilePic,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: (profilePic != null && profilePic!.isNotEmpty)
                    ? NetworkImage(ApiSecrets.imageUrlFor(profilePic!))
                    : const AssetImage(Assets.pngDp) as ImageProvider,
              ),
              12.horizontalSpace,
              CustomTextWidget(
                text: name,
                fontColor: AppColors.lightBlack,
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                fontFamily: fontFamily,
              ),
            ],
          ),
          const Divider(),
        ],
      ),
    );
  }
}
