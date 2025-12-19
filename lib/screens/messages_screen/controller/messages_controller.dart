import 'dart:developer';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:get/get.dart';
import '../../../models/response/messagesResponse/messages_data.dart';
import '../../../repositories/messages_repository.dart';

class MessagesController extends GetxController {
  final _getMessagesRepo = MessagesRepository();
  final chatList = <MessagesData>[].obs;
  final expiredChatList = <MessagesData>[].obs;
  final circleList = <CircleId>[].obs;
  var chatId = ''.obs;



  @override
  void onReady() {
    super.onReady();
    getMsgList();
  }

  Future<void> getMsgList() async {
    final response = await _getMessagesRepo.getConversationList().showLoader();
    if (response.success == true &&
        response.data?.conversations != null &&
        response.data!.conversations!.isNotEmpty) {
      chatList.assignAll(response.data!.conversations!);
      log("msg: ${response.data!.conversations!}");
      circleList.assignAll(
        response.data!.conversations!
            .map((e) => e.circleId!)
            .where((c) => c != null)
            .cast<CircleId>()
            .toList(),
      );
    } else {
      log("No active chats");
    }
    if (response.success == true &&
        response.data?.expiredConversations != null &&
        response.data!.expiredConversations!.isNotEmpty) {
      expiredChatList.assignAll(response.data!.expiredConversations!);
      log("Expired msg: ${response.data!.expiredConversations!}");
    } else {
      log("No expired chats");
    }
  }



}

