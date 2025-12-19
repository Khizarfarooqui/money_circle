import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../generated/assets.dart';

import '../utils/enum/social_button_type.dart';

class SocialIconButton extends StatelessWidget {
  final SocialButtonType type;
  final void Function()? onTap;
  final double? borderRadius;
  final Color? backgroundColor;

  const SocialIconButton({
    super.key,
    required this.type,
    this.onTap,
    this.borderRadius,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    String iconPath;
    Color bgColor;
    String text;

    switch (type) {
      case SocialButtonType.apple:
        iconPath = Assets.svgApple;
        bgColor = const Color(0xFFEDF0F7);
        text = 'Apple';
        break;
      case SocialButtonType.google:
        iconPath = Assets.svgGoogle;
        bgColor = const Color(0xFFEDF0F7);
        text = 'Google';
        break;
    }

    return SizedBox(
      width: double.infinity,
      height: 0.060.sh,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          elevation: 6,
          backgroundColor: bgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius?.sh ?? 0.01.sh),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(iconPath),
            spaceW2,
            Text(
              text,
              style: const TextStyle(
                color: Color(0xFF45484F),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
