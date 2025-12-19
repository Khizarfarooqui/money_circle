import '../common_imports.dart';
import '../common_widgets/custom_outlined_button.dart';
import '../theme/app_colors.dart';

class TurnChangeRequestTile extends StatelessWidget {
  final String fromName;
  final String fromImage;
  final String toName;
  final String toImage;
  final int fromTurnNumber;
  final int toTurnNumber;
  final VoidCallback onAgree;
  final VoidCallback onDisagree;

  const TurnChangeRequestTile({
    super.key,
    required this.fromName,
    required this.fromImage,
    required this.toName,
    required this.toImage,
    required this.fromTurnNumber,
    required this.toTurnNumber,
    required this.onAgree,
    required this.onDisagree,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Main Row
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(fromImage),
            ),
            const SizedBox(width: 8),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fromName,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  "Turn $fromTurnNumber",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),

            20.horizontalSpace,
            const Icon(Icons.arrow_forward, color: Colors.grey),
            20.horizontalSpace,


            // To user
            CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(toImage),
            ),
            const SizedBox(width: 8),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  toName,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  "Turn $toTurnNumber",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ],
        ),

        18.verticalSpace,

        // Buttons Row
        Row(
          children: [
            Expanded(
              child: CustomOutlinedButton(
                height: 44,
                onTap: onAgree,
                text: "Agree",
                textColor: AppColors.white,
                borderColor: AppColors.primary,
                enabledColor: AppColors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: CustomOutlinedButton(
                height: 44,
                onTap: onDisagree,
                text: "Disagree",
                textColor: AppColors.white,
                borderColor: AppColors.redColor,
                enabledColor: AppColors.redColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}


