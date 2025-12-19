import 'dart:developer';

import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import '../../../common_imports.dart';
import '../../../dialogs/app_dialogs.dart';
import '../../../generated/assets.dart';
import '../../../models/response/dashboard/dashboard_data.dart';
import '../../../models/response/notificationResponse/notification_data.dart';
import '../../../repositories/accept_invite_link_repository.dart';
import '../../../repositories/get_circle_by_id_repository.dart';
import '../../../repositories/notification_repository.dart';
import '../../add_account/add_account_screen.dart';
import '../../circle_page/circle_screen.dart';
import '../../dashboard/dashboard_screen.dart';
import '../../messages_screen/messages_screen.dart';

class NotificationController extends GetxController {
  final _getNotificationRepo = NotificationRepository();
  final _getCircleByIdRepo = GetCircleByIdRepository();
  final _acceptInviteLinkRepo = AcceptInviteLinkRepository();

  RxList<NotificationData> notifications = <NotificationData>[].obs;

  RxString selectedCircleId = "".obs;
  Rxn<DashboardCircle> selectedCircle = Rxn<DashboardCircle>();

  @override
  void onReady() {
    super.onReady();
    getNotification();
    getNotificationCount();
    getAllReadNotification();
  }

  Future<void> getNotification() async {
    final response = await _getNotificationRepo.getNotificationApi();
    if (response.success == true) {
      notifications.value = response.notifications ?? [];

      if (notifications.isNotEmpty && notifications.first.circle != null) {
        selectedCircleId.value = notifications.first.circle!.id ?? "";
        selectedCircle.value = notifications.first.circle!;
      }
    } else {
      response.message.showErrorToast();
    }
  }

  Future<void> getAllReadNotification() async {
    final response = await _getNotificationRepo.getMarkReadNotificationApi();
    if (response.success == true) {
      // notifications.value = response.notifications ?? [];
      //
      // if (notifications.isNotEmpty && notifications.first.circle != null) {
      //   selectedCircleId.value = notifications.first.circle!.id ?? "";
      //   selectedCircle.value = notifications.first.circle!;
      // }
    } else {
      response.message.showErrorToast();
    }
  }

  Future<void> getNotificationCount() async {
    final response = await _getNotificationRepo.getNotificationCountApi();
    if (response.success == true) {
    } else {
      response.message.showErrorToast();
    }
  }

  String formatDate(String date) {
    try {
      final parsed = DateTime.parse(date);
      final month = _monthNames[parsed.month - 1];
      return "$month ${parsed.year}";
    } catch (e) {
      return date;
    }
  }

   final List<String> _monthNames = [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December"
  ];

  acceptInviteLink({required String inviteLink}) async {
    final response = await _acceptInviteLinkRepo.acceptInviteLinkApi(
        url: inviteLink
    ).showLoader();
    log("url: ${response.data?.url}");
    if (response.success == true && response.data?.id != null) {
      Get.offAllNamed(DashboardScreen.name);
      response.message.showSuccessToast();
    } else {
      response.message.showErrorToast();
    }
  }
  Future<void> getCircleById() async {
    if (selectedCircleId.isEmpty) return;

    final response = await _getCircleByIdRepo.getCircleById(id: selectedCircleId.value);

    if (response.success == true && response.circle != null) {
      final circle = response.circle!;
    }
  }

  void handleNotificationTap(NotificationData notif) {
    if (notif.circle != null) {
      selectedCircleId.value = notif.circle!.id ?? "";
      selectedCircle.value = notif.circle!;
    }

    switch (notif.type?.toLowerCase()) {
      case 'invite':
        AppDialog.showCircleActionDialog(
          isLeaving: false,
          inviterName: notif.invitedBy?.fullName ?? "-",
          circleName: notif.circle?.title ?? notif.title ?? "-",
          status: (notif.circle?.status?.toLowerCase() == "active")
              ? notif.circle!.status!
              : "",
          totalAmount: notif.circle?.amount?.toString() ?? "-",
          monthlyAmount: notif.circle?.turnAmount != null
              ? notif.circle!.turnAmount!.toStringAsFixed(2)
              : "-",
          frequency: notif.circle?.type ?? "-",
          dateRange: (notif.circle?.startDate != null && notif.circle?.endDate != null)
              ? "${formatDate(notif.circle!.startDate!)} - ${formatDate(notif.circle!.endDate!)}"
              : "-",
          description: notif.message ?? "-",
          imagePath: notif.invitedBy?.profilePic ?? "",
          onCardTap: () {
            if (notif.circle != null) {
              CircleScreenGetPage.toNamed(
                arg: CircleScreenArgs(
                  circle: notif.circle!,
                  circleId: notif.circle!.id ?? "",
                ),
              );
            } else {
              "Circle not found".showErrorToast();
            }
          },
          onJoinTap: () {
            // Get.toNamed(AddAccountScreen.name);
            final inviteLink = notif.circle?.inviteLink ?? "";
            print("link::  ${inviteLink}");
            acceptInviteLink(inviteLink: inviteLink);
          },
        );
        break;
      case 'leave':
        CircleScreenGetPage.toNamed(
          arg: CircleScreenArgs(
            circle: notif.circle!,
            circleId: notif.circle!.id ?? "",
            notifyType: notif.type,
            leftByName: notif.leftBy?.fullName,
            leftByProfilePic: notif.leftBy?.profilePic,
          ),
        );
        break;


      case 'poll':
        CircleScreenGetPage.toNamed(
          arg: CircleScreenArgs(
            circle: notif.circle!,
            circleId: notif.circle!.id ?? "",
          ),
        );
        break;

      case 'report':
        CircleScreenGetPage.toNamed(
          arg: CircleScreenArgs(
            circle: notif.circle!,
            circleId: notif.circle!.id ?? "",
          ),
        );
        break;

      case 'message':
        Get.toNamed(
            MessagesScreen.name
        );
        break;

      default:
        "Unknown notification type".showErrorToast();
    }
  }
}



