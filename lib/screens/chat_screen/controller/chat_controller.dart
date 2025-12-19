import 'package:financial_familia/models/response/dashboard/dashboard_data.dart';
import 'package:intl/intl.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:financial_familia/repositories/chat_repository.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../repositories/get_circle_by_id_repository.dart';
import '../../../common_imports.dart';
import '../../../models/messages_model.dart';
import '../../../repositories/group_repository.dart';
import '../../../secrets/api_secrets.dart';
import '../../../services/user_profile_service.dart';
import '../chat_screen.dart';

class ChatController extends GetxController {
  final ChatScreenArgs args;
  late IO.Socket _socketIO;

  ChatController({required this.args});

  final _getConversationByIdRepo = ChatRepository();
  final _getGroupInfoRepo = GroupRepository();
  final _getCircleByIdRepo = GetCircleByIdRepository();
  final TextEditingController textEditingController = TextEditingController();
  final _userProfileService = UserProfileService();
  FocusNode chatMsg = FocusNode();

  int skip = 0;
  final int limit = 20;

  var currentUserId = ''.obs;
  var profilePicPath = ''.obs;

  /// list of chat messages
  final RxList<MsgModel> listOfMsg = <MsgModel>[].obs;

  /// track locally sent messages (temporary IDs)
  final List<String> _sentMessagesTimeStamp = [];

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getUserProfile().then((_) {
        getConversationById();
      });
      initSocket();
    });
  }

  @override
  void onReady() {
    super.onReady();
   fetchGroupInfo();
  }
  String formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateUtils.dateOnly(now);
    final yesterday = today.subtract(const Duration(days: 1));

    if (date == today) return "Today";
    if (date == yesterday) return "Yesterday";

    return DateFormat("MMMM d").format(date);
  }

  @override
  void onClose() {
    _socketIO.dispose();
    textEditingController.dispose();
    chatMsg.dispose();
    super.onClose();
  }
  // String get myId => CacheRepository().getUserId() ?? ''; --getter--
  void initSocket() {
    _socketIO = IO.io(
      ApiSecrets.baseUrl,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .enableForceNewConnection()
          .enableAutoConnect()
          .setExtraHeaders({'Authorization': 'Bearer ${"USER_TOKEN"}'})
          .build(),
    );

    _socketIO.onConnect((_) {
      debugPrint("✅ Socket connected");
    });

    _socketIO.onDisconnect((_) {
      debugPrint("❌ Socket disconnected");
    });

    _socketIO.onError((err) {
      debugPrint("⚠️ Socket error: $err");
    });

    final listenId = args.groupId;
    // final listenId = '${chattingParams.sendToUser.userId}$myId';
    debugPrint("🔔 Listening on socket event: $listenId");

    _socketIO.on(listenId, (data) {
      debugPrint("📩 New message: $data");
      _handleIncomingMessage(data);
    });
  }

  Future<void> getUserProfile() async {
    final response = await _userProfileService.getUserProfile();
    if (response.success == true && response.data != null) {
      currentUserId.value = response.data?.id?.toString() ?? "";
      profilePicPath.value = response.data?.profilePic ?? "";
    }
  }

  Future<DashboardCircle?> getCircleById() async {
    if(args.chat?.circleId?.id == null || args.chat!.circleId!.id!.isEmpty) return null;

    final response = await _getCircleByIdRepo.getCircleById(id: args.chat?.circleId?.id.toString() ??"");

    if(response.success != true || response.circle == null) return null;
    return response.circle!;
  }

  void sendMessage() {
    final message = textEditingController.text.trim();
    if (message.isEmpty) return;

    final timeStamp = DateTime.now().toIso8601String();
    _sentMessagesTimeStamp.add(timeStamp);

    final localMsg = MsgModel(
      isReceiver: false,
      msg: message,
      localId: timeStamp,
    );
    // listOfMsg.add(localMsg);

    removeFocus();
    textEditingController.clear();

    final data = {
      "groupId": args.groupId,
      "text": message,
      "senderId": currentUserId.value,
      "localId": timeStamp,
    };


    debugPrint("📤 Sending message: $data, localId: $timeStamp"); // Added debugPrint
    _socketIO.emit("sendMessage", data);
  }
  //
  // Future<void> getConversationById() async {
  //   final response = await _getConversationByIdRepo.conversationByIdApi(
  //     conversationId: args.groupId,
  //     skip: skip,
  //     limit: limit,
  //   );
  //
  //   if (response.success != true || response.data == null) {
  //     response.message.showErrorToast();
  //     return;
  //   }
  //
  //   final serverMessages = response.data?.messages ?? [];
  //
  //   if (serverMessages.isEmpty) {
  //     debugPrint("No messages returned from API");
  //     return;
  //   }
  //
  //   serverMessages.sort((a, b) {
  //     final aTs = DateTime.tryParse(a.createdAt ?? '') ?? DateTime(0);
  //     final bTs = DateTime.tryParse(b.createdAt ?? '') ?? DateTime(0);
  //     return aTs.compareTo(bTs);
  //   });
  //
  //   final converted = serverMessages.map((m) {
  //     final senderId = m.sender?.id ?? '';
  //     final senderDp = m.sender?.profilePic ?? '';
  //
  //     return MsgModel(
  //       isReceiver: senderId != currentUserId.value,
  //       msg: m.text ?? '',
  //       localId: m.id ?? "",
  //       senderId: senderId,
  //       senderDpUrl: senderDp,
  //     );
  //   }).toList();
  //
  //   listOfMsg.addAll(converted);
  //
  //   skip += limit;
  // }
  Future<void> getConversationById() async {
    final response = await _getConversationByIdRepo.conversationByIdApi(
      conversationId: args.groupId,
      skip: skip,
      limit: limit,
    );

    if (response.success != true || response.data == null) {
      response.message.showErrorToast();
      return;
    }

    final serverMessages = response.data?.messages ?? [];

    if (serverMessages.isEmpty) {
      debugPrint("No messages returned from API");
      return;
    }

    serverMessages.sort((a, b) {
      final aTs = DateTime.tryParse(a.createdAt ?? '') ?? DateTime(0);
      final bTs = DateTime.tryParse(b.createdAt ?? '') ?? DateTime(0);
      return aTs.compareTo(bTs);
    });

    final converted = serverMessages.map((m) {
      final senderId = m.sender?.id ?? '';
      final senderDp = m.sender?.profilePic ?? '';

      return MsgModel(
        isReceiver: senderId != currentUserId.value,
        msg: m.text ?? '',
        localId: m.id ?? "",
        senderId: senderId,
        senderDpUrl: senderDp,
        createdAt: DateTime.tryParse(m.createdAt ?? ''),
      );
    }).toList();


    listOfMsg.addAll(converted);

    skip += limit;
  }

  // void _handleIncomingMessage(dynamic data) {
  //   final myId = currentUserId.value;
  //   String? senderId;
  //   print("DATA: $data");
  //   if (data['sender'] is Map) {
  //     senderId = data['sender']['_id']?.toString();
  //   } else if(data['sender'] is String){
  //   senderId = data['sender'];
  // } else {
  //     senderId = data['senderId']?.toString();
  //   }
  //
  //   senderId ??= myId;
  //
  //   debugPrint("📩 Incoming Msg Debug -> senderId: $senderId | myId: $myId");
  //
  //   final isMine = senderId == myId;
  //   debugPrint("📩 isMine: $isMine | isReceiver: ${!isMine}");
  //
  //   final msg = MsgModel(
  //     isReceiver: !isMine,
  //     msg: data['text'] ?? data['message'] ?? '',
  //     senderDpUrl: data['sender']['profilePic'] ?? '',
  //     localId: data['localId'] ?? data['_id'] ?? DateTime.now().toIso8601String(),
  //   );
  //
  //   final existingIndex = listOfMsg.indexWhere((m) => m.localId == msg.localId);
  //   if (existingIndex != -1) {
  //     listOfMsg[existingIndex] = msg;
  //   } else {
  //     listOfMsg.add(msg);
  //   }
  // }
  void _handleIncomingMessage(dynamic data) {
    final myId = currentUserId.value;
    String? senderId;
    print("DATA: $data");
    if (data['sender'] is Map) {
      senderId = data['sender']['_id']?.toString();
    } else if(data['sender'] is String){
    senderId = data['sender'];
  } else {
      senderId = data['senderId']?.toString();
    }

    senderId ??= myId;

    debugPrint("📩 Incoming Msg Debug -> senderId: $senderId | myId: $myId");

    final isMine = senderId == myId;
    debugPrint("📩 isMine: $isMine | isReceiver: ${!isMine}");

    final msg = MsgModel(
      isReceiver: !isMine,
      msg: data['text'] ?? data['message'] ?? '',
      senderDpUrl: data['sender']?['profilePic'] ?? '',
      localId: data['localId'] ?? data['_id'] ?? DateTime.now().toIso8601String(),
      createdAt: DateTime.tryParse(data['createdAt'] ?? '') ?? DateTime.now(),
    );

    final existingIndex = listOfMsg.indexWhere((m) => m.localId == msg.localId);
    if (existingIndex != -1) {
      listOfMsg[existingIndex] = msg;
    } else {
      listOfMsg.add(msg);
    }
  }

  Future<void> fetchGroupInfo() async {
    try {
      final response = await _getGroupInfoRepo.groupInfoApi(groupId: args.groupId);

      print("📡 API called with groupId: ${args.groupId}");
      print("📡 Response raw: ${response.toJson()}");

      if (response.success == true && response.data != null) {
        print("✅ Group Info response: ${response.data}");
      } else {
        print("❌ Group Info failed. success=${response.success}, data=${response.data}, message=${response.message}");
      }
    } catch (e, s) {
      print("⚠️ fetchGroupInfo exception: $e\n$s");
    }
  }


  void removeFocus() {
    if (chatMsg.hasFocus) {
      chatMsg.unfocus();
    }
  }
}


