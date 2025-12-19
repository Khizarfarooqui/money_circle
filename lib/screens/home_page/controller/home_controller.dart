import 'dart:developer';
import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/services/notificartion_service.dart';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:intl/intl.dart';
import '../../../models/response/authResponse/user_data.dart';
import '../../../models/response/dashboard/dashboard_data.dart';
import '../../../models/response/notificationResponse/notification_count_response.dart';
import '../../../models/response/notificationResponse/notification_data.dart';
import '../../../repositories/accept_invite_link_repository.dart';
import '../../../repositories/ad_space_repository.dart';
import '../../../repositories/dashboard_repository.dart';
import '../../../repositories/get_circle_by_id_repository.dart';
import '../../../repositories/notification_repository.dart';
import '../../../repositories/profile_repository.dart';
import '../../../repositories/send_invite_link_repository.dart';
import '../../../services/user_profile_service.dart';
import '../../../utils/constants.dart';
import '../../dashboard/dashboard_screen.dart';

class HomeController extends GetxController {
  final TextEditingController circleLinkTEC = TextEditingController();
  final circleLinkFocus = FocusNode();
  final activeCircles = <DashboardCircle>[].obs;
  final historyCircles = <DashboardCircle>[].obs;
  final TextEditingController emailTEC = TextEditingController();
  final TextEditingController circleCodeTEC = TextEditingController();
  final Rxn<DashboardData> dashboardData = Rxn<DashboardData>();
  final _shareInviteLinkRepo = SendInviteLinkRepository();
  final _acceptInviteLinkRepo = AcceptInviteLinkRepository();
  final _getCircleByIdRepo = GetCircleByIdRepository();
  final _getDashboard = DashboardRepository();
  final _getAdvertiseRepo = AdSpaceRepository();
  final _userProfileService = Get.find<UserProfileService>();
  final _getNotificationRepo = NotificationRepository();
  final subscriptionTitle = RxnString();
  final referalCode = RxnString();
  var userNameTEC = ''.obs;
  var imagePath = ''.obs;
  var currentUserId = ''.obs;
  var circleStatus = ''.obs;
  var circleInvitedBy = ''.obs;
  var circleInvitedByDp = ''.obs;
  var circleTitle = ''.obs;
  var circleType = ''.obs;
  var circleTotalAmount = ''.obs;
  var circleTurnAmount = ''.obs;
  var circleStartingDate = ''.obs;
  var circleEndingDate = ''.obs;
  var circleId = ''.obs;
  var inviteLink = ''.obs;
  var circleLink = ''.obs;
  var dashboardCircle = Rxn<DashboardCircle>();
  final RxInt unreadCount = 0.obs;
  final RxList<NotificationData> notificationList = <NotificationData>[].obs;



  Rxn<UserData> user = Rxn<UserData>();

  RxInt monthDuration = 10.obs;
  RxInt completedCount = 0.obs;
  RxnInt myTurn = RxnInt(4);

  late RxList<bool> completedList;

  @override
  void onInit() {
    super.onInit();
    circleLinkTEC.addListener(() {
      circleLink.value = circleLinkTEC.text;
    });
    getUnreadCount();
  }

  // @override
  // void onClose() {
  //   circleLinkTEC.dispose();
  //   circleLinkFocus.dispose();
  //   super.onClose();
  // }

  @override
  void onReady() {
    super.onReady();
    getUserProfile();
    getDashboard();
    handleNotificationInteract();
  }
  String getNextPayIn(DateTime startDate, String frequency, int totalTurns) {
    final now = DateTime.now();

    for (int i = 0; i < totalTurns; i++) {
      DateTime dueDate;

      if (frequency.toLowerCase() == "monthly") {
        dueDate = DateTime(startDate.year, startDate.month + i, startDate.day);
      } else if (frequency.toLowerCase() == "weekly") {
        dueDate = startDate.add(Duration(days: 7 * i));
      } else {
        return "N/A";
      }

      if (dueDate.isAfter(now)) {
        return formatDate(dueDate);
      }
    }

    return "Completed";
  }

  String formatDate(DateTime date) {
    return "${date.day.toString().padLeft(2, '0')} "
        "${_monthName(date.month)} "
        "${date.year}";
  }

  String formatDateRange(DateTime start, DateTime end) {
    final DateFormat formatter = DateFormat("MMMM d, y");
    return "${formatter.format(start)} - ${formatter.format(end)}";
  }
  String get circleDateRange {
    final startDateStr = circleStartingDate.value;
    final endDateStr = circleEndingDate.value;

    if (startDateStr.isNotEmpty && endDateStr.isNotEmpty) {
      return formatDateRange(
        DateTime.parse(startDateStr),
        DateTime.parse(endDateStr),
      );
    }

    return "";
  }


  String _monthName(int month) {
    const months = [
      "Jan","Feb","Mar","Apr","May","Jun",
      "Jul","Aug","Sep","Oct","Nov","Dec"
    ];
    return months[month - 1];
  }

  int getCompletedCount(DateTime startDate, String frequency, int totalTurns) {
    final now = DateTime.now();

    if (now.isBefore(startDate)) return 0;

    int diff;
    if (frequency.toLowerCase() == "monthly") {
      diff = (now.year - startDate.year) * 12 + (now.month - startDate.month);
      if (now.day < startDate.day) {
        diff -= 1;
      }
    } else if (frequency.toLowerCase() == "weekly") {
      diff = now.difference(startDate).inDays ~/ 7;
    } else {
      diff = 0;
    }

    return diff.clamp(0, totalTurns);
  }

  getDashboard() async {
    activeCircles.clear();
    historyCircles.clear();
    final response = await _getDashboard.getDashboard().showLoader();

    if (response.success == true && response.data != null) {
      DashboardData dashboard = (response.data) ?? DashboardData.empty();
      activeCircles.assignAll(dashboard.runningCircles ?? []);
      historyCircles.assignAll(dashboard.completedCircles ?? []);
    } else {
      response.message.showErrorToast();
    }
  }

  Future<void> getUnreadCount() async {
    final response = await _getNotificationRepo.getNotificationCountApi();

    if (response.success == true) {
      unreadCount.value = response.unreadCount ?? 0;
    } else {
      unreadCount.value = 0;
      response.message.showErrorToast();
    }
  }

  shareInviteLink() async {
      final response = await _shareInviteLinkRepo.sendInviteLinkApi(
          circleId: circleCodeTEC.text.trim(),
          email: emailTEC.text.trim(),
      ).showLoader();
      log("Circle ID: ${response.data?.circleId}");
      log("Invited Email: ${response.data?.invitedUserEmail}");
      log("Invite Link URL: ${response.data?.url}");
      log("Status: ${response.data?.status}");
      log("ID: ${response.data?.id}");


      if (response.success == true && response.data?.id != null) {
        Get.toNamed(DashboardScreen.name);
        response.message.showSuccessToast();
      } else {
        response.message.showErrorToast();
      }
  }

  handleNotificationInteract()async{
    var msg = await FirebaseMessaging.instance.getInitialMessage();
    if(msg == null){
      return;
    }NotificationUtil.handleNotificationTap(msg.data);
  }

  acceptInviteLink({required String inviteLink}) async {
    final response = await _getCircleByIdRepo.acceptCircleByUrlApi(url: inviteLink).showLoader();
    if (response.success == true) {
      Get.toNamed(DashboardScreen.name);
      response.message.showSuccessToast();
    } else {
      response.message.showErrorToast();
    }
  }

  // getCircleByUrl({required String url}) async {
  //
  //   final response = await _getCircleByIdRepo.getCircleByUrlApi(url: url).showLoader();
  //   log("url: ${response.circle?.inviteLink}");
  //
  //   if (response.success == true && response.circle?.id != null) {
  //     dashboardCircle.value = response.circle;
  //     circleStatus.value = response.circle?.status ?? "";
  //     circleTitle.value = response.circle?.title ?? "";
  //     circleType.value = response.circle?.type ?? "";
  //     circleTotalAmount.value = (response.circle?.amount ?? 0).toString();
  //     circleTurnAmount.value = (response.circle?.turnAmount ?? 0.0).toString();
  //     circleStartingDate.value = response.circle?.startDate ?? "";
  //     circleEndingDate.value = response.circle?.endDate ?? "";
  //     circleId.value = response.circle?.id ?? "";
  //     inviteLink.value = response.circle?.inviteLink ?? "";
  //     // circleInvitedBy.value = response.circle?.invitedBy ?? "";
  //     // circleInvitedByDp.value = response.circle?. ?? "";
  //
  //     log("""
  //   ====== Circle Details ======
  //   ID: ${circleId.value}
  //   Title: ${circleTitle.value}
  //   Status: ${circleStatus.value}
  //   Type: ${circleType.value}
  //   Total Amount: ${circleTotalAmount.value}
  //   Turn Amount: ${circleTurnAmount.value}
  //   Start Date: ${circleStartingDate.value}
  //   End Date: ${circleEndingDate.value}
  //   Invited By: ${circleInvitedBy.value}
  //   Invited Dp: ${circleInvitedByDp.value}
  //   ============================
  //   """);
  //
  //   } else {
  //     // response.message.showErrorToast();
  //   }
  // }
  Future<bool> getCircleByUrl({required String url}) async {
    final response = await _getCircleByIdRepo.getCircleByUrlApi(url: url).showLoader();
    log("url: ${response.circle?.inviteLink}");

    if (response.success == true && response.circle?.id != null) {
      dashboardCircle.value = response.circle;
      circleStatus.value = response.circle?.status ?? "";
      circleTitle.value = response.circle?.title ?? "";
      circleType.value = response.circle?.type ?? "";
      circleTotalAmount.value = (response.circle?.amount ?? 0).toString();
      circleTurnAmount.value = (response.circle?.turnAmount ?? 0.0).toString();
      circleStartingDate.value = response.circle?.startDate ?? "";
      circleEndingDate.value = response.circle?.endDate ?? "";
      circleId.value = response.circle?.id ?? "";
      inviteLink.value = response.circle?.inviteLink ?? "";

      log("""
    ====== Circle Details ======
    ID: ${circleId.value}
    Title: ${circleTitle.value}
    Status: ${circleStatus.value}
    Type: ${circleType.value}
    Total Amount: ${circleTotalAmount.value}
    Turn Amount: ${circleTurnAmount.value}
    Start Date: ${circleStartingDate.value}
    End Date: ${circleEndingDate.value}
    ============================
    """);

      return true;
    } else {
      (response.message ?? "Circle not found").showErrorToast();
      return false;
    }
  }

  String formatMonthYear(String? dateString) {
    if (dateString == null || dateString.isEmpty) return '';
    try {
      final date = DateTime.parse(dateString);
      return monthYearFormatter.format(date);
    } catch (e) {
      return '';
    }
  }
  Future<void> getAdvertise() async {
    final response = await _getAdvertiseRepo.getAdSpace().showLoader();
    if (response.success == true ) {
      response.message.showSuccessToast();
    } else {
      response.message.showErrorToast();
      log("No ad spaces found");
    }
  }

  getUserProfile() async {
    final response = await _userProfileService.getUserProfile();
    if (response.success == true && response.data != null) {
      subscriptionTitle.value = response.data?.plan?.planTitle ?? "";
      userNameTEC.value = response.data!.fullName.toString();
      imagePath.value = response.data!.profilePic.toString();
      referalCode.value = response.data!.referalCode.toString();
      currentUserId.value = response.data?.id?.toString() ?? "";
    }
  }

  void updateCompletedCount(DateTime startDate, String frequency, int totalTurns) {
    completedCount.value = getCompletedCount(startDate, frequency, totalTurns);
  }

  void updateCompletedList() {
    completedList = List.generate(monthDuration.value, (index) {
      return index < completedCount.value;
    }).obs;
  }


}

extension on DashboardData? {
  operator [](String other) {}
}


