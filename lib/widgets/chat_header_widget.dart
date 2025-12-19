import 'package:financial_familia/common_imports.dart';
import '../generated/assets.dart';
import '../secrets/api_secrets.dart';
import '../theme/app_colors.dart';
import '../utils/constants.dart';
import 'custom_text_widget.dart';

class ChatHeaderWidget extends StatelessWidget {
  final String groupName;
  final String message;
  final String? ownerDpUrl;
  final String? adminDpUrl;
  final bool isOnline;
  final VoidCallback onTap;

  const ChatHeaderWidget({
    super.key,
    required this.groupName,
    required this.message,
    this.ownerDpUrl,
    this.adminDpUrl,
    this.isOnline = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.lightSurfaceBlue,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            // Stack with both DPs
            SizedBox(
              width: 40,
              height: 42,
              child: Stack(
                children: [
                  if (adminDpUrl != null && adminDpUrl!.isNotEmpty)
                    Positioned(
                      left: 10,
                      bottom: 5,
                      child: _buildCircle(adminDpUrl!),
                    )
                  else
                    Positioned(
                      left: 10,
                      bottom: 5,
                      child: _buildInitial('A'),
                    ),
                  if (ownerDpUrl != null && ownerDpUrl!.isNotEmpty)
                    Positioned(
                      left: 0,
                      child: _buildCircle(ownerDpUrl!),
                    )
                  else
                    Positioned(
                      left: 0,
                      child: _buildInitial('O'),
                    ),
                ],
              ),
            ),
            12.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextWidget(
                    text: groupName,
                    fontWeight: FontWeight.w600,
                    fontSize: 16.sp,
                    fontColor: AppColors.lightBlack,
                    fontFamily: fontFamily,
                  ),
                  CustomTextWidget(
                    text: message,
                    fontWeight: FontWeight.w400,
                    fontSize: 12.sp,
                    fontColor: AppColors.lightBlack,
                    fontFamily: fontFamily,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCircle(String url) {
    return Container(
      height: 30,
      width: 30,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        image: DecorationImage(
          image: NetworkImage(ApiSecrets.imageUrlFor(url)),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildInitial(String char) {
    return Container(
      height: 30,
      width: 30,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.grey,
      ),
      alignment: Alignment.center,
      child: Text(
        char,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
