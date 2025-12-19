import 'package:financial_familia/repositories/report_member_repository.dart';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:get/get.dart';
import '../chat_member_screen.dart';

class ChatMemberController extends GetxController {
  final _reportMemberRepo = ReportMemberRepository();
  final ChatMemberArgs args;
  ChatMemberController({required this.args});

  Future<void> reportMember({
    required String groupId,
    required String memberId,
    required String reportType,
  }) async {
    final response = await _reportMemberRepo.reportMemberApi(
        groupId: groupId,
        memberId: memberId,
        reportType: reportType
    )
        .showLoader();

    if (response.success == true) {
      response.message.showSuccessToast();
    } else {
      response.message.showErrorToast();
    }
  }

  Future<void> reportConversation({
    required String groupId,
    required String reportType,
  }) async {
    final response = await _reportMemberRepo.reportConversationApi(
        groupId: groupId,
        reportType: reportType
    )
        .showLoader();

    if (response.success == true) {
      response.message.showSuccessToast();
    } else {
      response.message.showErrorToast();
    }
  }

}

