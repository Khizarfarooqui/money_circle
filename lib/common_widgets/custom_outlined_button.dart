

class CustomOutlinedButton extends StatelessWidget {
  static final double _kDefaultHeight = 51.h;
  static const double _kDefaultRadius = 8;

  final VoidCallback? onTap;
  final String text;
  final Color? borderColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final double? radius;
  final TextStyle? style;
  final Color? enabledColor;

  const CustomOutlinedButton({
    super.key,
    required this.onTap,
    required this.text,
    this.borderColor,
    this.textColor,
    this.width,
    this.height,
    this.radius,
    this.style,
    this.enabledColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? _kDefaultHeight,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          elevation: 5,
          backgroundColor: enabledColor ?? AppColors.primary,
          // Button background
          foregroundColor: textColor ?? Colors.black,
          // Text/Icon color
          side: BorderSide(color: borderColor ?? Get.theme.primaryColor),
          // Border
          shape: RoundedRectangleBorder(
            borderRadius: (radius ?? _kDefaultRadius).toRadius(),
          ),
          textStyle:
              style ?? TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
        ),
        child: Text(text),
      ),
    );
  }
}
