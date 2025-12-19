import 'package:flutter/cupertino.dart';

class CustomTextWidget extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  final Color? fontColor;
  final FontStyle? fontStyle;
  final double? fontSize;
  final int? maxLine;
  final String? fontFamily;
  final FontWeight? fontWeight;
  final TextOverflow? textOverflow;
  final TextDecoration? textDecoration;
  final double? textScale;

  const CustomTextWidget({
    Key? key,
    required this.text,
    this.textAlign,
    this.fontColor,
    this.fontStyle,
    this.fontSize,
    this.maxLine,
    this.fontWeight,
    this.textOverflow,
    this.fontFamily,
    this.textDecoration,
    this.textScale,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: fontColor,
        fontStyle: fontStyle,
        fontSize: fontSize,
        fontWeight: fontWeight,
        fontFamily: fontFamily,
        decoration: textDecoration,
        decorationColor: fontColor,
      ),
      textAlign: textAlign,
      overflow: textOverflow,
      maxLines: maxLine,
      textScaleFactor: textScale,
    );
  }
}