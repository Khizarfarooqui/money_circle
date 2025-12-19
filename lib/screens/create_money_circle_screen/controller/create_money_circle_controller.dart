import 'dart:math';

import 'package:currency_picker/currency_picker.dart';
import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/models/response/new_circle_response/new_circle.dart';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import '../../../generated/assets.dart';
import '../../../models/response/dashboard/dashboard_data.dart';
import '../../../models/response/new_circle_response/suggested_users_data.dart';
import '../../../repositories/circle_repository.dart';
import '../../../repositories/get_circle_by_id_repository.dart';
import '../../../repositories/send_invite_link_repository.dart';
import '../../../services/user_profile_service.dart';
import '../../../utils/constants.dart';
import '../../dashboard/dashboard_screen.dart';
import '../create_money_circle_screen.dart';

class CreateMoneyCircleController extends GetxController {
  final CreateMoneyCircleArgs? args;
  CreateMoneyCircleController({ this.args});
  final formKey = GlobalKey<FormState>();
  List<String> type = ['monthly', 'weekly'];
  final selectedCircleType = Rxn<String>();
  final _newMoneyCircleRepo = MoneyCircleRepository();
  final _getCircleByIdRepo = GetCircleByIdRepository();
  // final TextEditingController inviteLinkTEC = TextEditingController(
  //   text: _generateInviteLink(),
  // );
  TextEditingController inviteLinkTEC = TextEditingController();
  RxString inviteLink = ''.obs;
  final TextEditingController titleTEC = TextEditingController();
  final TextEditingController amountTEC = TextEditingController();
  final TextEditingController startDateTEC = TextEditingController();
  final TextEditingController endDateTEC = TextEditingController();
  final RxString amountError = ''.obs;
  var members = <DashboardCircleMember>[].obs;
  var currentUserId = ''.obs;
  final removedMemberIds = <String>[].obs;
  final selectedCurrency = Rxn<Currency>();


  final RxList<CircleDetailItem> details = <CircleDetailItem>[].obs;


  final RxSet<String> invitedUsers = <String>{}.obs;
  final pendingInvites = <String>[].obs;
  final inviteIds = <String>[].obs;

  final RxList<String> circleMembers = <String>[].obs;
  final suggestedUsers = <SuggestedUserData>[].obs;
  final previouslyConnectedUsers = <PreviouslyConnectedUserData>[].obs;
  RxBool isEditable = false.obs;
  final _shareInviteLinkRepo = SendInviteLinkRepository();
  final _userProfileService = Get.find<UserProfileService>();
  final circleId = RxnString();
  final userEmail = RxnString();
  final email = RxnString();
  var userRole = ''.obs;
  RxBool isInvited = false.obs;



  @override
  void onReady() {
    super.onReady();
    getUsers();
    // getUserProfile();
    getCircleById();
  }

  @override
  void onInit() {
    super.onInit();
    selectedCurrency.value = CurrencyService().findByCode('GBP');

    void setInviteLink(String link) {
      inviteLink.value = link;
      inviteLinkTEC.text = link;
    }

    //-----------EDIT CONDITIONN------------

    if (args?.isEdit == true && args?.circle != null) {
      final circle = args!.circle!;
      titleTEC.text = circle.title ?? '';
      amountTEC.text = circle.amount?.toString() ?? '';
      startDateTEC.text = circle.startDate != null
          ? longDateFormatter.format(DateTime.parse(circle.startDate!))
          : '';
      endDateTEC.text = circle.endDate != null
          ? longDateFormatter.format(DateTime.parse(circle.endDate!))
          : '';
      selectedCircleType.value = circle.type;

      circleId.value = circle.id ?? "";

      isEditable.value = true;
      if (circle.inviteLink != null && circle.inviteLink!.isNotEmpty) {
        inviteLinkTEC.text = circle.inviteLink!;
      } else {
        inviteLinkTEC.clear();
      }
    }
  }

  String countryCodeToEmoji(String countryCode) {
    return countryCode.toUpperCase().replaceAllMapped(
      RegExp(r'[A-Z]'),
          (match) =>
          String.fromCharCode(match.group(0)!.codeUnitAt(0) + 127397),
    );
  }

  void addToPendingInvites(String email) {
    if (!pendingInvites.contains(email)) {
      pendingInvites.add(email);
    }
  }
  shareInviteLink({
    required String circleId,
    required String email,
  }) async {
    if (circleId.isEmpty) {
      "Circle ID missing".showErrorToast();
      return;
    }

    final response = await _shareInviteLinkRepo.sendInviteLinkApi(
      circleId: circleId,
      email: email,
    ).showLoader();

    if (response.success == true && response.data?.id != null) {
      invitedUsers.value = {...invitedUsers, email};
    } else {
      response.message.showErrorToast();
    }
  }




  void toggleInvite(String username) {
    if (invitedUsers.contains(username)) {
      invitedUsers.remove(username);
    } else {
      invitedUsers.add(username);
    }
  }

  void circleType(String value) {
    selectedCircleType.value = value;
  }

  final isFormValid = false.obs;

  void validateForm() {
    isFormValid.value =
        titleTEC.text.isNotEmpty &&
            amountTEC.text.isNotEmpty &&
            startDateTEC.text.isNotEmpty &&
            endDateTEC.text.isNotEmpty &&
            selectedCircleType.value != null &&
            selectedCircleType.value!.isNotEmpty;
  }

  bool validateAmount() {
    if (amountTEC.text.trim().isEmpty) {
      amountError.value = 'Please enter amount';
      return false;
    } else {
      amountError.value = '';
      return true;
    }
  }
  static String _generateInviteLink() {
    final random = Random();
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final randomString = List.generate(
      10,
          (index) => chars[random.nextInt(chars.length)],
    ).join();
    return 'financialfamilia/circle/$randomString';
  }

  String generateInviteLink() {
    final random = Random();
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
    return 'financialfamilia/circle/$randomString';
  }

  DateTime calculateMaxEndDate(DateTime startDate) {
    final circleType = selectedCircleType.value?.toLowerCase();
    if (circleType == 'weekly') {
      return startDate.add(const Duration(days: 50 * 7));
    } else if (circleType == 'monthly') {
      return DateTime(startDate.year + 1, startDate.month, startDate.day);
    } else {
      return DateTime.now().add(const Duration(days: 365 * 10));
    }
  }

  // onPressCreateCircle() async {
  //   if (formKey.currentState?.validate() ?? false) {
  //     validateForm();
  //     if (!validateAmount()) return;
  //     final DateTime parsedStartDate =
  //     longDateFormatter.parse(startDateTEC.text.trim());
  //     final DateTime parsedEndDate =
  //     longDateFormatter.parse(endDateTEC.text.trim());
  //
  //     final response = await _newMoneyCircleRepo.createNewCircleApi(
  //       title: titleTEC.text.trim(),
  //       currency: selectedCurrency.value?.code ?? 'GBP',
  //       amount: int.tryParse(amountTEC.text.trim()) ?? 0,
  //       type: selectedCircleType.value!,
  //       startDate: yyyyMMddFormatter.format(parsedStartDate),
  //       endDate: yyyyMMddFormatter.format(parsedEndDate),
  //       inviteLink: generateInviteLink(),
  //       inviteIds: inviteIds.toList(),
  //     ).showLoader();
  //
  //     TextInput.finishAutofillContext();
  //
  //     if (response.success == true && response.data?.id != null) {
  //       final createdCircleId = response.data!.id!;
  //       circleId.value = createdCircleId;
  //
  //       for (final email in pendingInvites) {
  //         await shareInviteLink(circleId: createdCircleId, email: email);
  //       }
  //
  //       pendingInvites.clear();
  //
  //       Get.offAllNamed(DashboardScreen.name);
  //       response.message.showSuccessToast();
  //     } else {
  //       response.message.showErrorToast();
  //     }
  //   }
  // }
  onPressCreateCircle() async {
    if (formKey.currentState?.validate() ?? false) {
      validateForm();
      if (!validateAmount()) return;

      final DateTime parsedStartDate =
      longDateFormatter.parse(startDateTEC.text.trim());
      final DateTime parsedEndDate =
      longDateFormatter.parse(endDateTEC.text.trim());

      final response = await _newMoneyCircleRepo.createNewCircleApi(
        title: titleTEC.text.trim(),
        currency: selectedCurrency.value?.code ?? 'GBP',
        amount: int.tryParse(amountTEC.text.trim()) ?? 0,
        type: selectedCircleType.value!,
        startDate: yyyyMMddFormatter.format(parsedStartDate),
        endDate: yyyyMMddFormatter.format(parsedEndDate),
        inviteLink: generateInviteLink(),
        inviteIds: inviteIds.toList(),
      ).showLoader();

      TextInput.finishAutofillContext();

      if (response.success == true && response.data?.id != null) {
        final createdCircleId = response.data!.id!;
        circleId.value = createdCircleId;

        for (final inviteEmail in pendingInvites) {
          await shareInviteLink(
            circleId: createdCircleId,
            email: inviteEmail,
          );
        }

        pendingInvites.clear();

        Get.offAllNamed(DashboardScreen.name);
        response.message.showSuccessToast();
      } else {
        response.message.showErrorToast();
      }
    }
  }


  //-----------EDIT CONDITIONN------------

  Future<void> onPressUpdateCircle(String circleId) async {
    if (formKey.currentState?.validate() ?? false) {
      validateForm();
      if (!validateAmount()) return;

      final parsedStartDate = longDateFormatter.parse(startDateTEC.text.trim());
      final parsedEndDate = longDateFormatter.parse(endDateTEC.text.trim());


      final currentMemberIds = members.map((m) => m.userId?.id ?? "").where((id) => id.isNotEmpty).toList();


      final remainingMembers = currentMemberIds.where((id) => !removedMemberIds.contains(id)).toList();


      final finalMemberIds = [...remainingMembers, ...inviteIds];

      final hasMemberChange = removedMemberIds.isNotEmpty || inviteIds.isNotEmpty;
      final response = await _newMoneyCircleRepo.editMoneyCircleApi(
        title: titleTEC.text.trim(),
        amount: int.tryParse(amountTEC.text.trim()) ?? 0,
        startDate: yyyyMMddFormatter.format(parsedStartDate),
        endDate: yyyyMMddFormatter.format(parsedEndDate),
        circleId: args?.circle?.id ?? '',
        memberIds: hasMemberChange ? finalMemberIds : null,
      ).showLoader();

      // final response = await _newMoneyCircleRepo.editMoneyCircleApi(
      //   title: titleTEC.text.trim(),
      //   amount: int.tryParse(amountTEC.text.trim()) ?? 0,
      //   startDate: yyyyMMddFormatter.format(parsedStartDate),
      //   endDate: yyyyMMddFormatter.format(parsedEndDate),
      //   circleId: args?.circle?.id ?? '',
      //   memberIds: finalMemberIds,
      // ).showLoader();

      if (response.success == true) {
        Get.offAllNamed(DashboardScreen.name);
        response.message.showSuccessToast();
      } else {
        response.message.showErrorToast();
      }
    }
  }



  Future<void> getCircleById() async {
    final response = await _getCircleByIdRepo
        .getCircleById(id: args?.circle?.id ?? '')
        .showLoader();

    if (response.success == true && response.circle != null) {
      final circle = response.circle!;

      if (circle.inviteLink != null && circle.inviteLink!.isNotEmpty) {
        inviteLink.value = circle.inviteLink!;
        inviteLinkTEC.text = circle.inviteLink!;
      }

      if (circle.members != null && circle.members!.isNotEmpty) {
        setCircleMembers(circle.members!);

        final currentMember = circle.members!.firstWhereOrNull(
              (m) => m.userId?.id == currentUserId.value,
        );

        if (currentMember != null) {
          userRole.value = currentMember.role ?? "";
        }
      }

      DateTime? start;
      DateTime? end;
      try {
        if (circle.startDate != null) {
          start = DateTime.parse(circle.startDate!);
        }
        if (circle.endDate != null) {
          end = DateTime.parse(circle.endDate!);
        }
      } catch (_) {}

      int durationInMonths = 0;
      if (start != null && end != null) {
        durationInMonths =
            (end.year - start.year) * 12 + (end.month - start.month);
      }

      String durationLabel;
      if (circle.type?.toLowerCase() == "weekly") {
        final weeks = (end != null && start != null)
            ? end.difference(start).inDays ~/ 7
            : 0;
        durationLabel = "$weeks weeks";
      } else {
        durationLabel = "$durationInMonths months";
      }

      final totalAmount = circle.amount ?? 0;
      final totalMembers = circle.members?.length ?? 1;
      final individualPay = totalMembers > 0 ? totalAmount ~/ totalMembers : 0;

      String frequency = circle.type ?? "monthly";
      int frequencyPay = 0;
      if (frequency.toLowerCase() == "monthly" && durationInMonths > 0) {
        frequencyPay = totalAmount ~/ durationInMonths;
      } else if (frequency.toLowerCase() == "weekly") {
        final weeks =
        end != null && start != null ? end.difference(start).inDays ~/ 7 : 0;
        if (weeks > 0) {
          frequencyPay = totalAmount ~/ weeks;
        }
      }
      details.assignAll([
        CircleDetailItem(label: "Duration", value: durationLabel),
        CircleDetailItem(label: "Monthly pay-in", value: "£$totalAmount"),
        CircleDetailItem(label: "Individual pay-in", value: "£$individualPay"),
        CircleDetailItem(label: "Next pay-in date", value: formatDate(circle.nextPayinDate)),
        CircleDetailItem(label: "Final pay-out date", value: formatDate(circle.payoutDate)),
      ]);

    }
  }


  void setCircleMembers(List<DashboardCircleMember>? list) {
    if (list != null) {
      members.assignAll(list);
    }
  }

  String formatDate(String? date) {
    if (date == null) return "-";
    try {
      final parsed = DateTime.parse(date);
      return DateFormat("MMM d").format(parsed);
    } catch (_) {
      return "-";
    }
  }

  getUserProfile() async {
    final response = await _userProfileService.getUserProfile();
    if (response.success == true && response.data != null) {
      email.value = response.data?.email ?? "";
    }
  }


  Future<void> getUsers() async {
    final response = await _newMoneyCircleRepo.getSuggestedUsersApi(circleId: args?.circle?.id ?? '').showLoader();
    if (response.success == true) {
      suggestedUsers.assignAll(response.suggestedUsers ?? []);
      previouslyConnectedUsers.assignAll(response.previouslyConnectedUsers ?? []);
    } else {
      response.message.showErrorToast();
    }
  }

  void loadCircleForEdit(NewCircleData circle) {
    titleTEC.text = circle.title ?? '';
    amountTEC.text = circle.amount?.toString() ?? '';
    startDateTEC.text = circle.startDate ?? '';
    endDateTEC.text = circle.endDate ?? '';
    selectedCircleType.value = circle.type;
    selectedCurrency.value = CurrencyService().findByCode(circle.currency ?? "GBP");
    circleId.value = circle.id;
    isEditable.value = true;
  }





  @override
  void onClose() {
    titleTEC.dispose();
    amountTEC.dispose();
    startDateTEC.dispose();
    endDateTEC.dispose();
    super.onClose();
  }
}

class CircleDetailItem {
  final String label;
  final String value;

  CircleDetailItem({required this.label, required this.value});
}