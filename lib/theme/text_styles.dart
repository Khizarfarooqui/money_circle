import '../common_imports.dart';
import '../utils/constants.dart';
import 'app_colors.dart';

abstract class TextStyles {
  static TextStyle get title {
    return TextStyle(
      color: AppColors.lightBlack,
      fontFamily: fontFamily,
      fontWeight: FontWeight.w700,
      fontSize: 24.sp,
    );
  }

  static TextStyle get hintTextStyle {
    return TextStyle(
      color: AppColors.hintColor,
      fontFamily: fontFamily,
      fontSize: 14.sp,
    );
  }

  static TextStyle get fieldLabel {
    return TextStyle(
      color: AppColors.lightBlack,
      fontFamily: fontFamily,
      fontSize: 16.sp,
    );
  }

  static TextStyle get validationError {
    return TextStyle(
      color: AppColors.redColor,
      fontFamily: fontFamily,
      fontSize: 12.sp,
    );
  }
}
