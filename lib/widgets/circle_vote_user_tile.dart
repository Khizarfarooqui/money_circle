import '../common_imports.dart';
import '../generated/assets.dart';
import '../secrets/api_secrets.dart';
import '../theme/app_colors.dart';
import '../utils/constants.dart';
import 'custom_text_widget.dart';

class CircleVoteUserTile extends StatelessWidget {
  final String username;
  final String profileImageUrl;
  final bool isYou;
  final bool hasVoted;
  final int voteCount;
  final bool showOnlyCount;
  final VoidCallback onVote;
  final VoidCallback onProfileTap;

  const CircleVoteUserTile({
    super.key,
    required this.username,
    required this.profileImageUrl,
    required this.isYou,
    required this.hasVoted,
    required this.voteCount,
    required this.onVote,
    required this.onProfileTap,
    this.showOnlyCount = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Row(
        children: [
          GestureDetector(
            onTap: onProfileTap,
            child: CircleAvatar(
              radius: 15,
              backgroundColor: Colors.grey.shade200,
              child: ClipOval(
                child: _imageWidget(profileImageUrl),
              ),
            ),
          ),
          12.horizontalSpace,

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
          if (showOnlyCount) _buildVoteCount()
          else if (hasVoted) _buildVotedButton()
          else _buildVoteButton(),
        ],
      ),
    );
  }

  Widget _buildVoteCount() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: CustomTextWidget(
        text: '$voteCount',
        fontColor: AppColors.lightBlack,
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        fontFamily: fontFamily,
      ),
    );
  }

  Widget _buildVotedButton() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.grey.shade400,
        borderRadius: BorderRadius.circular(2),
      ),
      child: CustomTextWidget(
        text: 'Voted',
        fontColor: Colors.white,
        fontSize: 12.sp,
        fontWeight: FontWeight.w600,
        fontFamily: fontFamily,
      ),
    );
  }

  Widget _buildVoteButton() {
    return GestureDetector(
      onTap: onVote,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 24),
        decoration: BoxDecoration(
          color: AppColors.primaryLight,
          borderRadius: BorderRadius.circular(2),
        ),
        child: CustomTextWidget(
          text: 'Vote',
          fontColor: Colors.white,
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
          fontFamily: fontFamily,
        ),
      ),
    );
  }

  Widget _imageWidget(String? imageUrl) {
    final size = 30.0;

    if (imageUrl == null || imageUrl.isEmpty) {
      return _defaultAvatar(size);
    }

    return Image.network(
      imageUrl,
      width: size,
      height: size,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return SizedBox(
          width: size,
          height: size,
          child: const Center(
            child: SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.grey,
              ),
            ),
          ),
        );
      },
      errorBuilder: (_, __, ___) => _defaultAvatar(size),
    );
  }

  Widget _defaultAvatar(double size) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.grey,
      ),
      child: const Icon(Icons.person, color: Colors.white, size: 16),
    );
  }
}
