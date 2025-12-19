import 'package:toastification/toastification.dart';

extension StringExtensions on String? {
  bool isNullOrEmpty() {
    return (this == null || this!.isEmpty);
  }

  bool isNullOrEmptyNot() {
    return (this != null && this!.isNotEmpty);
  }

  void showErrorToast() {
    if (isNullOrEmptyNot()) {
      toastification.show(
        alignment: Alignment.topCenter,
        type: ToastificationType.error,
        style: ToastificationStyle.fillColored,
        description:  Text(this!,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.white,
            fontFamily: fontFamily,
          ),
        ),
        autoCloseDuration: const Duration(seconds: 3),
        closeButton: const ToastCloseButton(showType: CloseButtonShowType.none),
      );
    }
  }

  void showSuccessToast() {
    if (isNullOrEmptyNot()) {
      toastification.show(
        alignment: Alignment.topCenter,
        type: ToastificationType.success,
        style: ToastificationStyle.fillColored,
        description:  Text(this!,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.white,
            fontFamily: fontFamily,
          ),
        ),
        autoCloseDuration: const Duration(seconds: 3),
        closeButton: const ToastCloseButton(showType: CloseButtonShowType.none),
      );
    }
  }
}
