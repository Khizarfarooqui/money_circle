import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../models/response/dashboard/dashboard_data.dart';
class DashboardScreenController extends GetxController {
  static DashboardScreenController instance = Get.find<DashboardScreenController>();
  var dashboardCircle = Rxn<DashboardCircle>();

  PageController pageController = PageController(initialPage: 1);
  RxInt selectedIndex = 1.obs;


  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
