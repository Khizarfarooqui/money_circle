import 'package:auto_size_text_plus/auto_size_text_plus.dart';

import '../utils/constants.dart';

class CommonButton extends StatelessWidget {
  static final double kDefaultHeight = 51.h;
  static const double kDefaultRadius = 5;

  final VoidCallback onTap;

  //Note: this text will automatically be converted to uppercase
  final String text;
  final String? icon;
  final double? width;
  final double? height;
  final double? radius;
  final double? elevation;
  final TextStyle? textStyle;
  final bool isEnabled;
  final Color? enabledColor;
  final Color? disabledColor;
  final Color? textColor;

  const CommonButton({
    super.key,
    required this.onTap,
    required this.text,
    this.icon,
    this.radius,
    this.isEnabled = true,
    this.enabledColor,
    this.disabledColor = Colors.grey,
    this.width,
    this.height,
    this.textStyle,
    this.elevation,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final style = ElevatedButton.styleFrom(
      elevation: elevation ?? 0,
      backgroundColor:
          isEnabled ? (enabledColor ?? Get.theme.primaryColor) : disabledColor,
      shape: (radius ?? kDefaultRadius).toRoundedRectRadius(),
    );
    return SizedBox(
      width: width ?? 1.sw,
      height: height ?? kDefaultHeight,
      child: IgnorePointer(
        ignoring: !isEnabled,
        child:
            (icon == null)
                ? ElevatedButton(
                  onPressed: onTap,
                  style: style,
                  child: _labelText,
                )
                : ElevatedButton.icon(
                  onPressed: onTap,
                  style: style,
                  icon:
                      (icon == null)
                          ? noWidget
                          : (icon!.contains('.svg'))
                          ? SvgPicture.asset(icon!, width: 16.r, height: 16.r)
                          : Image.asset(icon!, width: 16.r, height: 16.r),
                  label: _labelText,
                ),
      ),
    );
  }

  Widget get _labelText => AutoSizeText(
    text,
    minFontSize: 8,
    textAlign: TextAlign.center,
    maxLines: 1,
    style: (textStyle ??
        TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700))
        .copyWith(color: textColor ?? Colors.white),
  );
}
