import 'package:financial_familia/common_imports.dart';
import '../../../models/response/dashboard/dashboard_data.dart';
import '../../../repositories/other_user_profile_repository.dart';
import '../../../services/user_profile_service.dart';
import '../../../utils/constants.dart';
import '../other_user_profile_screen.dart';

class OtherUserProfileController extends GetxController {
  final OtherUserProfileArgs args;
  OtherUserProfileController({required this.args});

  var fullName = ''.obs;
  var profilePic = ''.obs;
  var planTitle = ''.obs;
  var rating = 0.obs;
  var currentUserId = ''.obs;


  var circles = <DashboardCircle>[].obs;

  final _otherUserProfileService = OtherUserProfileRepository();
  final _userProfileService = Get.find<UserProfileService>();


  @override
  void onReady() {
    super.onReady();
    getOtherUserProfile();
  }

  Future<void> getOtherUserProfile() async {
    final response = await _otherUserProfileService.getOtherUserProfile(args.userId);

    if (response.success == true && response.data != null) {
      final user = response.data!;

      fullName.value = user.fullName ?? "";
      profilePic.value = user.profilePic ?? "";
      rating.value = 4;

      planTitle.value = user.planTitle ?? "Bronze";

      circles.value = (user.moneyCircle ?? [])
          .map((e) => DashboardCircle.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      circles.value = [];
    }
  }


  getUserProfile() async {
    final response = await _userProfileService.getUserProfile();
    if (response.success == true && response.data != null) {
      currentUserId.value = response.data?.id?.toString() ?? "";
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

  String _monthName(int month) {
    const months = [
      "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return months[month - 1];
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

  String formatDate(DateTime date) {
    return "${date.day.toString().padLeft(2, '0')} "
        "${_monthName(date.month)} "
        "${date.year}";
  }
}


