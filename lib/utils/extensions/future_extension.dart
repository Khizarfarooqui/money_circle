import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

extension FutureExt<T> on Future<T> {
  Future<T> showLoader() {
    return Get.showOverlay(
      asyncFunction: () async => this,
      opacityColor: Colors.black.withValues(alpha: 0.5),
      opacity: 1,
      loadingWidget: Center(
        child: LoadingAnimationWidget.discreteCircle(
            color: Colors.white, size: 42.r),
      ),
    );
  }
}
