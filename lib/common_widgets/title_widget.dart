

import '../generated/assets.dart';
import '../theme/text_styles.dart';

class TitleWidget extends StatelessWidget {
  final bool showBackIcon;
  final String text;

  const TitleWidget({super.key, this.showBackIcon = true, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        showBackIcon
            ? GestureDetector(
          onTap: () => Get.back(),
          child: SvgPicture.asset(Assets.svgBackIcon),
        )
            : noWidget,
        8.horizontalSpace,
        Text(text, style: TextStyles.title),
      ],
    );
  }
}

