import 'package:financial_familia/common_imports.dart';

import '../generated/assets.dart';
import '../theme/app_colors.dart';
import '../utils/constants.dart';
import 'custom_text_widget.dart';

class ProgressTimeline extends StatelessWidget {
  final int? duration;
  final int completedCount;
  final int? myTurn;
  final int? pointerIndex;
  final String startLabel;
  final String endLabel;
  final bool showNowIndicator;
  final bool showMyTurnPointer;
  final String frequency;

  const ProgressTimeline({
    Key? key,
    required this.duration,
    required this.completedCount,
    required this.frequency,
    this.myTurn,
    this.pointerIndex,
    this.showNowIndicator = true,
    this.showMyTurnPointer = true,
    required this.startLabel,
    required this.endLabel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final lastCompletedIndex = completedCount > 0 ? completedCount - 1 : 0;
    final int? pointerToShow = pointerIndex ??
        (showMyTurnPointer ? (myTurn != null ? myTurn! - 1 : null) : null);

    final bool shouldScroll = (duration ?? 0) > 8;

    // Widget buildItem(int index) {
    //   bool isCompleted = index < completedCount;
    //   bool isMyTurnIndex = myTurn != null && index == myTurn! - 1;
    //   bool showPointerHere = pointerToShow != null && index == pointerToShow;
    //
    //   return Container(
    //     margin: const EdgeInsets.symmetric(horizontal: 4),
    //     child: Column(
    //       mainAxisSize: MainAxisSize.min,
    //       children: [
    //         SizedBox(
    //           height: 24,
    //           child: Center(
    //             child: () {
    //               if (index == lastCompletedIndex && showNowIndicator) {
    //                 return Column(
    //                   mainAxisAlignment: MainAxisAlignment.center,
    //                   children: [
    //                     CustomTextWidget(
    //                       text: "Now",
    //                       fontWeight: FontWeight.w400,
    //                       fontSize: 8.sp,
    //                       fontColor: AppColors.primary,
    //                       fontFamily: fontFamily,
    //                     ),
    //                     const Icon(Icons.arrow_downward, size: 10, color: AppColors.greyColor),
    //                   ],
    //                 );
    //               } else if (showMyTurnPointer && showPointerHere) {
    //                 return SvgPicture.asset(
    //                   Assets.svgPointer,
    //                   height: 16,
    //                   width: 16,
    //                 );
    //               } else {
    //                 return const SizedBox.shrink();
    //               }
    //             }(),
    //           ),
    //         ),
    //
    //         Container(
    //           height: 8,
    //           decoration: BoxDecoration(
    //             color: (index == lastCompletedIndex && showNowIndicator)
    //                 ? AppColors.greenColor
    //                 : isMyTurnIndex
    //                 ? AppColors.primary
    //                 : isCompleted
    //                 ? AppColors.greenColor
    //                 : AppColors.lightBlue,
    //             borderRadius: BorderRadius.circular(4),
    //           ),
    //         ),
    //       ],
    //     ),
    //   );
    // }
    Widget buildItem(int index) {
      bool isCompleted = index < completedCount;
      bool isMyTurnIndex = myTurn != null && index == myTurn! - 1;
      bool showPointerHere = pointerToShow != null && index == pointerToShow;

      // Check if myTurn and completedCount are on same index
      bool isSameIndex =
          myTurn != null && completedCount > 0 && (myTurn! - 1) == (completedCount - 1);

      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 24,
              child: Center(
                child: () {
                  // ✅ If both are same, show only pointer
                  if (isSameIndex && index == (completedCount - 1)) {
                    return SvgPicture.asset(
                      Assets.svgPointer,
                      height: 16,
                      width: 16,
                    );
                  }

                  // ✅ If not same, show normal logic
                  if (index == lastCompletedIndex && showNowIndicator) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomTextWidget(
                          text: "Now",
                          fontWeight: FontWeight.w400,
                          fontSize: 8.sp,
                          fontColor: AppColors.primary,
                          fontFamily: fontFamily,
                        ),
                        const Icon(Icons.arrow_downward,
                            size: 10, color: AppColors.greyColor),
                      ],
                    );
                  } else if (showMyTurnPointer && showPointerHere) {
                    return SvgPicture.asset(
                      Assets.svgPointer,
                      height: 16,
                      width: 16,
                    );
                  } else {
                    return const SizedBox.shrink();
                  }
                }(),
              ),
            ),

            // ✅ Container color logic
            Container(
              height: 8,
              decoration: BoxDecoration(
                color: (isSameIndex && index == (completedCount - 1))
                    ? AppColors.greenColor
                    : (index == lastCompletedIndex && showNowIndicator)
                    ? AppColors.greenColor
                    : isMyTurnIndex
                    ? AppColors.primary
                    : isCompleted
                    ? AppColors.greenColor
                    : AppColors.lightBlue,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      height: Get.height * 0.1,
      child: Column(
        children: [
          SizedBox(
            height: 50,
            child: shouldScroll
                ? ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: duration ?? 0,
              itemBuilder: (context, index) => SizedBox(
                width: Get.width * 0.09,
                child: buildItem(index),
              ),
            )
                : Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(duration ?? 0, (index) {
                return Expanded(child: buildItem(index));
              }),
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomTextWidget(
                text: startLabel,
                fontWeight: FontWeight.w400,
                fontSize: 10.0,
                fontColor: AppColors.greyColor400,
                fontFamily: fontFamily,
              ),
              CustomTextWidget(
                text: "$duration ${frequency.toLowerCase() == "weekly" ? "weeks" : "months"}",
                fontWeight: FontWeight.w500,
                fontSize: 10.sp,
                fontColor: AppColors.primary,
                fontFamily: fontFamily,
              ),
              CustomTextWidget(
                text: endLabel,
                fontWeight: FontWeight.w400,
                fontSize: 10.0,
                fontColor: AppColors.greyColor400,
                fontFamily: fontFamily,
              ),
            ],
          ),
        ],
      ),
    );
  }

}
