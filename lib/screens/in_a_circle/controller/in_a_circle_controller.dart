import 'package:financial_familia/common_imports.dart';
import 'package:get/get.dart';

import '../../../generated/assets.dart';

class InACircleController extends GetxController {
  RxInt duration = 10 .obs;


  final List<Map<String, dynamic>> users = [
    {
      "username": "Aliza Hoskins",
      "profileImageUrl": Assets.pngDp,
      "isYou": true,
      "isCircleOwner": false,
      "isSecondAdmin": false,
      "joinedDate": "Oct 6, 2024",
    },
    {
      "username": "John Doe",
      "profileImageUrl": Assets.pngDp,
      "isYou": false,
      "isCircleOwner": false,
      "isSecondAdmin": true,
      "joinedDate": "Sep 20, 2024",
    },
    {
      "username": "Mary Jane",
      "profileImageUrl": Assets.pngDp,
      "isYou": false,
      "isCircleOwner": true,
      "isSecondAdmin": false,
      "joinedDate": "Aug 15, 2024",
    },
  ];

}