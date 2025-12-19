import 'package:financial_familia/widgets/progress_timeline.dart';
import '../common_imports.dart';
import '../theme/app_colors.dart';
import '../utils/constants.dart';
import 'custom_text_widget.dart';

// class FinishedCircleCardWidget extends StatelessWidget {
//   final String circleName;
//   final String totalAmount;
//   final String monthlyAmount;
//   final int? duration;
//   final int completedCount;
//   final int? myTurn;
//   final String startLabel;
//   final String endLabel;
//   final bool showNowIndicator;
//
//   final String type;
//
//   const FinishedCircleCardWidget({
//     super.key,
//     required this.circleName,
//     required this.totalAmount,
//     required this.monthlyAmount,
//     required this.duration,
//     required this.completedCount,
//     required this.myTurn,
//     required this.startLabel,
//     required this.endLabel,
//     this.showNowIndicator = false,
//     this.type = "Monthly", // default value set kar di
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: REdgeInsets.symmetric(horizontal: 14.0, vertical: 16.0),
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(8.0),
//         border: Border.all(
//           color: AppColors.greyColor.withOpacity(0.3),
//           width: 1,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             offset: const Offset(2, 2),
//             blurRadius: 6,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Finished label
//           Container(
//             decoration: BoxDecoration(
//               color: AppColors.lightGreenColor,
//               borderRadius: BorderRadius.circular(8.0),
//             ),
//             padding: const EdgeInsets.all(8.0),
//             child: const CustomTextWidget(
//               text: "Finished",
//               fontWeight: FontWeight.w400,
//               fontSize: 14.0,
//               fontColor: AppColors.darkGreenColor,
//               fontFamily: fontFamily,
//             ),
//           ),
//
//           // Circle name & amount
//           Row(
//             children: [
//               CustomTextWidget(
//                 text: circleName,
//                 fontWeight: FontWeight.w600,
//                 fontSize: 16.0,
//                 fontColor: Colors.black,
//                 fontFamily: fontFamily,
//               ),
//               const Spacer(),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   CustomTextWidget(
//                     text: "£$totalAmount",
//                     fontWeight: FontWeight.w400,
//                     fontSize: 16.0,
//                     fontColor: Colors.black,
//                     fontFamily: fontFamily,
//                   ),
//                   Row(
//                     children: [
//                       CustomTextWidget(
//                         text: "£$monthlyAmount ",
//                         fontWeight: FontWeight.w700,
//                         fontSize: 10.0,
//                         fontColor: AppColors.greyColor,
//                         fontFamily: fontFamily,
//                       ),
//                       CustomTextWidget(
//                         text: type,
//                         fontWeight: FontWeight.w400,
//                         fontSize: 10.0,
//                         fontColor: AppColors.greyColor,
//                         fontFamily: fontFamily,
//                       ),
//                     ],
//                   ),
//                 ],
//               )
//             ],
//           ),
//           8.verticalSpace,
//           Divider(
//             color: AppColors.greyColor.withOpacity(0.3),
//             thickness: 1,
//           ),
//           12.verticalSpace,
//
//           // Timeline
//           ProgressTimeline(
//             duration: duration,
//             completedCount: completedCount,
//             myTurn: myTurn,
//             startLabel: startLabel,
//             endLabel: endLabel,
//             showNowIndicator: showNowIndicator,
//             frequency: type,
//           ),
//
//           4.verticalSpace,
//
//           // Start and end date
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               CustomTextWidget(
//                 text: endLabel,
//                 fontWeight: FontWeight.w400,
//                 fontSize: 10.0,
//                 fontColor: AppColors.lightBlack,
//                 fontFamily: fontFamily,
//               ),
//               CustomTextWidget(
//                 text: startLabel,
//                 fontWeight: FontWeight.w400,
//                 fontSize: 10.0,
//                 fontColor: AppColors.lightBlack,
//                 fontFamily: fontFamily,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

