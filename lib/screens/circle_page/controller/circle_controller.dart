import 'dart:developer';

import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/repositories/circle_repository.dart';
import 'package:financial_familia/repositories/vote_repository.dart';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:intl/intl.dart';
import '../../../common_widgets/custom_outlined_button.dart';
import '../../../generated/assets.dart';
import '../../../models/response/dashboard/dashboard_data.dart';
import '../../../repositories/get_circle_by_id_repository.dart';
import '../../../repositories/make_second_admin_repository.dart';
import '../../../services/user_profile_service.dart';
import '../../../theme/app_colors.dart';
import '../../../utils/constants.dart';
import '../../../widgets/circle_user_tile.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../../widgets/progress_timeline.dart';
import '../circle_screen.dart';

class CircleController extends GetxController {
  final CircleScreenArgs args;
  CircleController({required this.args});
  RxInt completedCount = 0.obs;
  RxInt myTurn = 0.obs;
  RxInt duration = 10 .obs;
  DashboardCircleMember? ownerMember;
  DashboardCircleMember? secondOwnerMember;
  RxList<Map<String, dynamic>> activePolls = <Map<String, dynamic>>[].obs;
  RxBool hasPaidJoiningFee = false.obs;
  final DateFormat monthYearFormatter = DateFormat('MMM d, yyyy');
  final _userProfileService = Get.find<UserProfileService>();
  final _getCircleByIdRepo = GetCircleByIdRepository();
  final _makeSecondAdminRepo = MakeSecondAdminRepository();
  final _moneyCircleRepo = MoneyCircleRepository();
  final _voteRepo = VoteRepository();
  var currentUserId = ''.obs;
  var pollsLength = ''.obs;
  var userRole = ''.obs;
  var groupId = ''.obs;
  var polls = <CirclePoll>[].obs;
  var members = <DashboardCircleMember>[].obs;
  var turnChangeRequests = <TurnChangeRequest>[].obs;
  List<DashboardCircleMember> staticMembers = [];
  final RxString votedPollId = ''.obs;
  RxBool hasVoted = false.obs;




  @override
  void onReady() {
    super.onReady();
    getCircleById();
    getUserProfile();
    if (args.notifyType == "leave") {
      Future.delayed(const Duration(milliseconds: 300), () {
        _leaveCircleReq();
      });
  }
  }
  @override
  void onInit() {
    super.onInit();
    currentUserId.value = _userProfileService.userData.value?.id ?? '';

    members.assignAll(args.circle.members ?? []);

    ownerMember = members.firstWhereOrNull(
          (m) => m.role?.toLowerCase() == "owner",
    );

    secondOwnerMember = members.firstWhereOrNull(
          (m) => m.role?.toLowerCase() == "admin",
    );

    activePolls.addAll([
      {
        "id": 1,
        "votesRemaining": 3,
        "title": "Choose from members who should be a second admin.",
      },
    ]);
  }


  bool get isSecondOwner =>
      secondOwnerMember?.userId?.id.toString() == currentUserId;

  bool get isOwner {
    return currentUserId.value == ownerMember?.userId?.id.toString();
  }

  int? get myTurnValue {
    final myMember = members.firstWhereOrNull(
          (m) => m.userId?.id?.toString() == currentUserId.value,
    );
    return myMember?.turn;
  }

  int get completedTurns {
    if (args.circle.startDate == null) return 0;

    final start = DateTime.parse(args.circle.startDate!);
    final now = DateTime.now();

    int diff = 0;

    if (args.circle.type?.toLowerCase() == "monthly") {
      diff = (now.year - start.year) * 12 + (now.month - start.month);
      if (now.day < start.day) {
        diff -= 1;
      }
    } else if (args.circle.type?.toLowerCase() == "weekly") {
      diff = now.difference(start).inDays ~/ 7;
    } else if (args.circle.type?.toLowerCase() == "daily") {
      diff = now.difference(start).inDays;
    }

    return diff < 0 ? 0 : diff;
  }

  Future<void> _leaveCircleReq() async {
    Get.bottomSheet(
      BottomSheet(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        ),
        constraints: const BoxConstraints.tightFor(width: double.maxFinite),
        builder: (_) {
          return SingleChildScrollView(
            child: Padding(
              padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextWidget(
                    text:
                    "A member has requested to leave the circle. Please approve for the circle amount to recalculate.",
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                    fontColor: AppColors.lightBlack,
                    fontFamily: fontFamily,
                  ),
                  8.verticalSpace,
                  const Divider(
                    color: AppColors.greyColor,
                    thickness: 1,
                  ),
                  8.verticalSpace,
                  Row(
                    children: [
                      CustomTextWidget(
                        text: "£${args.circle.amount ?? 0}",
                        fontWeight: FontWeight.w600,
                        fontSize: 16.0,
                        fontColor: Colors.black,
                        fontFamily: fontFamily,
                      ),
                      Spacer(),
                      CustomTextWidget(
                        text:
                        "£${args.circle.turnAmount?.toStringAsFixed(2) ?? "0.00"} ",
                        fontWeight: FontWeight.w700,
                        fontSize: 12.0,
                        fontColor: Colors.black,
                        fontFamily: fontFamily,
                      ),
                      CustomTextWidget(
                        text: args.circle.type ?? "",
                        fontWeight: FontWeight.w400,
                        fontSize: 12.0,
                        fontColor: Colors.black,
                        fontFamily: fontFamily,
                      ),
                    ],
                  ),
                  8.verticalSpace,
                  Obx(() => ProgressTimeline(
                    duration: args.circle.totalTurns,
                    completedCount: args.circle.currentTurn ?? 0,
                    myTurn: myTurnValue,
                    startLabel: formatDate(
                       args.circle.startDate),
                    endLabel: formatDate(
                        args.circle.endDate),
                    showNowIndicator: args.circle.totalTurns !=
                        args.circle.currentTurn,
                    showMyTurnPointer: true,
                    frequency: args.circle.type ?? '',
                  )),
                  12.verticalSpace,
                  CustomTextWidget(
                    text:
                    "Next pay-in: ${formatMonthYear(args.circle.nextPayinDate)}",
                    fontWeight: FontWeight.w400,
                    fontSize: 10.0,
                    fontColor: AppColors.lightBlack,
                    fontFamily: fontFamily,
                  ),
                  8.verticalSpace,
                  const Divider(
                    color: AppColors.greyColor,
                    thickness: 1,
                  ),
                  8.verticalSpace,
                  CircleUserTile(
                    username: args.leftByName ?? "Member",
                    profileImageUrl: args.leftByProfilePic ??
                        args.circle.members?.first.userId?.profilePic ??
                        Assets.pngDp,
                    isYou: false,
                    isCircleOwner: false,
                    isSecondAdmin: false,
                    joinedDate: "",
                    onProfileTap: () {},
                  ),
                  20.verticalSpace,
                  CustomOutlinedButton(
                    height: 41,
                    onTap: () {
                      leaveCircleStatus(circleId:  args.circleId, status: "accepted");
                    },
                    text: 'Approve',
                    textColor: AppColors.white,
                    borderColor: AppColors.lightSurfaceGray,
                    enabledColor: AppColors.primaryLight,
                  ),
                  8.verticalSpace,
                  CustomOutlinedButton(
                    height: 41,
                    onTap: () {
                      leaveCircleStatus(circleId: args.circleId, status: "rejected");
                    },
                    text: 'Reject',
                    textColor: AppColors.white,
                    borderColor: AppColors.lightSurfaceGray,
                    enabledColor: AppColors.redColor,
                  ),
                ],
              ),
            ),
          );
        },
        onClosing: () {},
      ),
      backgroundColor: Colors.white,
    );
  }

  void setCircleMembers(List<DashboardCircleMember>? list) {
    if (list != null) {
      members.assignAll(list);
      staticMembers = List.from(list);
    }
  }
  String getPayoutMonth({
    required DateTime startDate,
    required String type,
    required int turnIndex,
  }) {
    if (type == "monthly") {
      return DateFormat("MMM").format(
        DateTime(startDate.year, startDate.month + (turnIndex - 1)),
      );
    } else if (type == "weekly") {
      return DateFormat("MMM").format(
        startDate.add(Duration(days: 7 * (turnIndex - 1))),
      );
    }
    return "";
  }

  int calculateLateTurns(DashboardCircle circle, DateTime joinDate) {
    if (circle.startDate == null) return 0;

    final start = DateTime.parse(circle.startDate!);
    final now = joinDate;

    int diff = 0;

    if (circle.type == "monthly") {
      diff = (now.year - start.year) * 12 + (now.month - start.month);
      if (now.day < start.day) {
        diff -= 1;
      }
    } else if (circle.type == "weekly") {
      diff = now.difference(start).inDays ~/ 7;
    } else if (circle.type == "daily") {
      diff = now.difference(start).inDays;
    }

    return diff < 0 ? 0 : diff;
  }
  String formatDateRange(String? start, String? end) {
    final DateFormat formatter = DateFormat("MMMM d, y");

    try {
      final startDate = start != null ? DateTime.parse(start) : null;
      final endDate = end != null ? DateTime.parse(end) : null;

      if (startDate != null && endDate != null) {
        return "${formatter.format(startDate)} - ${formatter.format(endDate)}";
      } else if (startDate != null) {
        return formatter.format(startDate);
      } else if (endDate != null) {
        return formatter.format(endDate);
      } else {
        return "-";
      }
    } catch (e) {
      return "-";
    }
  }

  double calculateLatePayment(DashboardCircle circle, DateTime joinDate) {
    final lateTurns = calculateLateTurns(circle, joinDate);
    final amountPerTurn = circle.turnAmount ?? 0;
    return lateTurns * amountPerTurn;
  }

  getUserProfile() async {
    final response = await _userProfileService.getUserProfile();
    if (response.success == true && response.data != null) {
      currentUserId.value = response.data?.id?.toString() ?? "";
    }
  }

  Future<void> voteForPoll({
    required String pollId,
    required String nomineeId,
  }) async {
    final response = await _voteRepo.voteForPollApi(
      pollId: pollId,
      nomineeId: nomineeId,
    ).showLoader();

    if (response.success == true) {
      // Get.back();
      response.message.showSuccessToast();
      final pollIndex = polls.indexWhere((p) => p.id == pollId);
      if (pollIndex != -1) {
        final poll = polls[pollIndex];

        final optionIndex =
            poll.options?.indexWhere((o) => o.nomineeId == nomineeId) ?? -1;

        if (optionIndex != -1) {
          poll.options?[optionIndex].voters ??= [];
          if (!poll.options![optionIndex].voters!
              .contains(currentUserId.value)) {
            poll.options![optionIndex].voters!.add(currentUserId.value);
          }

          polls[pollIndex] = poll;
          polls.refresh();
          hasVoted.value = true;
          hasVoted.refresh();
          Get.back();
          await getCircleById();
        }
      }
    } else {
      response.message.showErrorToast();
    }
  }

  Future<void> voteForChangeReq({
    required String pollId,
    required String option,
  }) async {
    final response = await _voteRepo.voteForChangeReqApi(
      pollId: pollId,
      option: option,
    ).showLoader();

    if (response.success == true) {
      // Get.back();
      response.message.showSuccessToast();
      hasVoted.value = true;
      hasVoted.refresh();

      final pollIndex = polls.indexWhere((p) => p.id == pollId);
      if (pollIndex != -1) {
        final poll = polls[pollIndex];
          Get.back();
          await getCircleById();
      }
    } else {
      response.message.showErrorToast();
    }
  }

  Future<void> approveTurnChange({
    required String pollId,
    required String circleId,
    required String status,
  }) async {
    final response = await _voteRepo.approveTurnChange(
      pollId: pollId,
      circleId: circleId,
      status: status,
    ).showLoader();

    if (response.success == true) {
      Get.back();
      await getCircleById();
      response.message.showSuccessToast();

    } else {
      response.message.showErrorToast();
    }
  }

  Future<void> closeVoting({required String pollId}) async {
    final response = await _voteRepo.closeVotingApi(id: pollId).showLoader();

    if (response.success == true && response.data != null) {
      final closedPoll = response.data!;

      log("✅ Poll closed successfully");
      log("Closed Poll ID: ${closedPoll.id}");
      log("Poll Title: ${closedPoll.title}");
      log("Poll Active Status: ${closedPoll.isActive}");

      final pollIndex = polls.indexWhere((p) => p.id == closedPoll.id);
      if (pollIndex != -1) {
        polls.refresh();
      }
      await getCircleById();
      if (Get.isBottomSheetOpen ?? false) {
        response.message.showSuccessToast();
        Get.back();
      }
    } else {
      log("❌ Failed to close voting: ${response.message}");
      response.message.showErrorToast();
    }
  }

  Future<void> requestChange({
    required String toUser,
    required String circleId,
  }) async {
    final response = await _moneyCircleRepo.requestChaneApi(
      toUser: toUser,
      circleId: circleId,
    );

    if (response.success == true) {
      "Request sent successfully".showSuccessToast();
      await getCircleById();
      if (Get.isBottomSheetOpen ?? false) {
        Get.back();
      }
    } else {
      (response.message ?? "Something went wrong").showErrorToast();
    }
  }

  Future<void> payInNow({
    required String circleId,
  }) async {
    final response = await _moneyCircleRepo.payInNowApi(
      circleId: circleId,
    );

    if (response.success == true) {
      response.message.showSuccessToast();
      await getCircleById();
    } else {
      (response.message ?? "Something went wrong").showErrorToast();
    }
  }

  Future<void> leaveCircleRequest({
    required String circleId,
  }) async {
    final response = await _moneyCircleRepo.leaveCircleRequest(
      circleId: circleId,
    );

    if (response.success == true) {
      response.message.showSuccessToast();
      Get.back();
      await getCircleById();
    } else {
      Get.back();
      (response.message ?? "Something went wrong").showErrorToast();
    }
  }

  Future<void> leaveCircleStatus({
    required String circleId,
    required String status,
  }) async {
    final response = await _moneyCircleRepo.leaveCircleStatus(
      circleId: circleId,
      status: status,
    );

    if (response.success == true) {
      response.message.showSuccessToast();
      Get.back();
      await getCircleById();
    } else {
      (response.message ?? "Something went wrong").showErrorToast();
    }
  }


  Future<void> reportCircle({
    required String circleId,
    required String reportType,
  }) async {
    final response = await _moneyCircleRepo.reportCircleApi(
      circleId: circleId,
      reportType: reportType,
    );

    if (response.success == true) {
      response.message.showSuccessToast();
      if (Get.isBottomSheetOpen ?? false) {
        Get.back();
      }
    } else {
      log("❌ Failed to report circle: ${response.message}");
      response.message.showErrorToast();
    }
  }

  // Future<void> getCircleById() async {
  //   final response = await _getCircleByIdRepo.getCircleById(id: args.circleId).showLoader();
  //
  //   if (response.success == true && response.circle != null) {
  //     final circle = response.circle!;
  //
  //     groupId.value = response.groupId ?? "";
  //
  //     pollsLength.value = circle.polls?.length.toString() ?? "0";
  //
  //     if (circle.members != null && circle.members!.isNotEmpty) {
  //       setCircleMembers(circle.members!);
  //
  //       secondOwnerMember = members.firstWhereOrNull((m) => m.role == "admin");
  //
  //       final currentMember = circle.members!.firstWhereOrNull(
  //             (m) => m.userId?.id == currentUserId.value,
  //       );
  //
  //       if (currentMember != null) {
  //         userRole.value = currentMember.role ?? "";
  //         log("User role: ${userRole.value}");
  //       } else {
  //         log("Current user not found in members");
  //       }
  //     }
  //
  //     if (circle.polls != null) {
  //       polls.value = circle.polls!;
  //       for (var poll in polls) {
  //         log("Poll: ${poll.title}");
  //       }
  //     }
  //   }
  // }

  Future<void> getCircleById() async {
    final response = await _getCircleByIdRepo.getCircleById(id: args.circleId).showLoader();

    if (response.success == true && response.circle != null) {
      final circle = response.circle!;

      groupId.value = response.groupId ?? "";
      pollsLength.value = circle.polls?.length.toString() ?? "0";
      if (circle.members != null && circle.members!.isNotEmpty) {
        // ✅ Sort members by turn before using anywhere
        circle.members!.sort((a, b) => (a.turn ?? 0).compareTo(b.turn ?? 0));

        setCircleMembers(circle.members!);

        ownerMember = members.firstWhereOrNull((m) => m.role?.toLowerCase() == "owner");
        secondOwnerMember = members.firstWhereOrNull((m) => m.role?.toLowerCase() == "admin");

        members.refresh();
        update();

        final currentMember = members.firstWhereOrNull(
              (m) => m.userId?.id == currentUserId.value,
        );

        if (currentMember != null) {
          userRole.value = currentMember.role ?? "";
          log("User role: ${userRole.value}");
        } else {
          log("⚠️ Current user not found in members");
        }
      }

      // if (circle.members != null && circle.members!.isNotEmpty) {
      //   setCircleMembers(circle.members!);
      //
      //   ownerMember = members.firstWhereOrNull((m) => m.role?.toLowerCase() == "owner");
      //   secondOwnerMember = members.firstWhereOrNull((m) => m.role?.toLowerCase() == "admin");
      //
      //   members.refresh();
      //   update();
      //   // ownerMember = members.firstWhereOrNull(
      //   //       (m) => m.role?.toLowerCase() == "owner",
      //   // );
      //   //
      //   // secondOwnerMember = members.firstWhereOrNull(
      //   //       (m) => m.role?.toLowerCase() == "admin",
      //   // );
      //
      //   final currentMember = members.firstWhereOrNull(
      //         (m) => m.userId?.id == currentUserId.value,
      //   );
      //
      //   if (currentMember != null) {
      //     userRole.value = currentMember.role ?? "";
      //     log("User role: ${userRole.value}");
      //   } else {
      //     log("⚠️ Current user not found in members");
      //   }
      // }

      if (circle.polls != null) {
        polls.value = circle.polls!;
        for (var poll in polls) {
          log("Poll: ${poll.title}");
        }
      }

      if (circle.turnChangeRequest != null) {
        turnChangeRequests.value = circle.turnChangeRequest!;
        for (var request in turnChangeRequests) {
          log("Turn Change Request: ${request.fromUser?.fullName} → ${request.toUser?.fullName}");
        }
      }

      if (circle.turnChangeRequest != null && circle.turnChangeRequest!.isNotEmpty) {
        final req = circle.turnChangeRequest!.first;
        log("🔁 ${req.fromUser?.fullName} (Turn ${req.fromUserTurn}) → "
            "${req.toUser?.fullName} (Turn ${req.toUserTurn})");
      }


    }
  }


  Future<void> makeSecondAdmin({
    required String circleId,
    required String memberId,
  }) async {
    final response = await _makeSecondAdminRepo.makeSecondAdminApi(
      circleId: circleId,
      memberId: memberId,
    ).showLoader();

    if (response.success == true) {
      response.message.showSuccessToast();

      secondOwnerMember = members.firstWhereOrNull((m) => m.userId?.id == memberId);

      members.refresh();
      update();
      if (Get.isBottomSheetOpen ?? false) {
        Get.back();
      }
      await getCircleById();
    } else {
      response.message.showErrorToast();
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

  // String getNextPayIn(DateTime startDate, String frequency, int totalTurns) {
  //   final now = DateTime.now();
  //
  //   for (int i = 0; i < totalTurns; i++) {
  //     DateTime dueDate;
  //
  //     if (frequency.toLowerCase() == "monthly") {
  //       dueDate = DateTime(startDate.year, startDate.month + i, startDate.day);
  //     } else if (frequency.toLowerCase() == "weekly") {
  //       dueDate = startDate.add(Duration(days: 7 * i));
  //     } else {
  //       return "N/A";
  //     }
  //
  //     if (dueDate.isAfter(now)) {
  //       return formatDate(dueDate);
  //     }
  //   }
  //
  //   return "Completed";
  // }

  String formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return '';

    try {
      final date = DateTime.parse(dateString);
      final day = date.day.toString().padLeft(2, '0');
      final month = _monthName(date.month);
      return '$day $month';
    } catch (e) {
      return '';
    }
  }



  String _monthName(int month) {
    const months = [
      "Jan","Feb","Mar","Apr","May","Jun",
      "Jul","Aug","Sep","Oct","Nov","Dec"
    ];
    return months[month - 1];
  }

  // String getNextPayOut(DateTime startDate, String frequency, int totalTurns) {
  //   final now = DateTime.now();
  //
  //   for (int i = 0; i < totalTurns; i++) {
  //     DateTime dueDate;
  //
  //     if (frequency.toLowerCase() == "monthly") {
  //       dueDate = DateTime(startDate.year, startDate.month + i, startDate.day);
  //     } else if (frequency.toLowerCase() == "weekly") {
  //       dueDate = startDate.add(Duration(days: 7 * i));
  //     } else {
  //       return "N/A";
  //     }
  //
  //     // jese hi ek due date mil jaye future ka
  //     if (dueDate.isAfter(now)) {
  //       // payout hamesha next turn ka hoga
  //       int nextIndex = i + 1;
  //       if (nextIndex < totalTurns) {
  //         DateTime nextDueDate;
  //         if (frequency.toLowerCase() == "monthly") {
  //           nextDueDate =
  //               DateTime(startDate.year, startDate.month + nextIndex, startDate.day);
  //         } else {
  //           nextDueDate = startDate.add(Duration(days: 7 * nextIndex));
  //         }
  //         return formatDate(nextDueDate);
  //       } else {
  //         return "Completed";
  //       }
  //     }
  //   }
  //
  //   return "Completed";
  // }

  final List<Map<String, String>> details = [
    {"label": "Duration", "value": "9 weeks"},
    {"label": "Monthly pay-in", "value": "£400"},
    {"label": "Individual pay-in", "value": "£44.5"},
    {"label": "Next pay-in date", "value": "Oct 13"},
    {"label": "Final pay-out date", "value": "Nov 24"},
  ];


}