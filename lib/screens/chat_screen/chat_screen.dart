import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../generated/assets.dart';
import '../../models/response/dashboard/dashboard_data.dart';
import '../../models/response/messagesResponse/messages_data.dart';
import '../../secrets/api_secrets.dart';
import '../../theme/app_colors.dart';
import '../../widgets/msgs_chat_widget.dart';
import '../chat_member_screen/chat_member_screen.dart';
import 'controller/chat_controller.dart';

// Get Page
class ChatScreenGetPage extends GetPage {
  ChatScreenGetPage()
      : super(
    name: ChatScreen.name,
    page: () => ChatScreen(
      args: Get.arguments as ChatScreenArgs,
    ),
    binding: BindingsBuilder(() => Get.lazyPut<ChatController>(
          () => ChatController(
        args: Get.arguments as ChatScreenArgs,
      ),
    )),
  );

  static toNamed({required ChatScreenArgs arg}) {
    Get.toNamed(ChatScreen.name, arguments: arg);
  }
}

// Argument
class ChatScreenArgs {
  final MessagesData? chat;
  final String groupId;
  final String? groupName;
  final String? dpUrl;
  final DashboardCircle? circle;

  ChatScreenArgs({
     this.chat,
    this.groupName,
    this.dpUrl,
    required this.groupId,
    this.circle,
  });
}


// Screen
class ChatScreen extends GetView<ChatController> {
  static const name = '/chat';

  final ChatScreenArgs args;

  const ChatScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: controller.removeFocus,
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: _buildAppBar(controller.args.dpUrl ?? ""),
        body: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 30),
                child: Obx(() {
                  final reversedList = controller.listOfMsg.reversed.toList();

                  return ListView.builder(
                    reverse: true,
                    physics: const BouncingScrollPhysics(),
                    itemCount: reversedList.length,
                    itemBuilder: (context, index) {
                      final message = reversedList[index];

                      bool showDateHeader = false;
                      final msgDate = message.createdAt != null
                          ? DateUtils.dateOnly(message.createdAt!)
                          : null;

                      if (msgDate != null) {
                        if (index == reversedList.length - 1) {
                          showDateHeader = true;
                        } else {
                          final nextMsgDate = reversedList[index + 1].createdAt != null
                              ? DateUtils.dateOnly(reversedList[index + 1].createdAt!)
                              : null;
                          if (nextMsgDate != null && msgDate.isAfter(nextMsgDate)) {
                            showDateHeader = true;
                          }
                        }
                      }

                      return Column(
                        children: [
                          if (showDateHeader)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Text(
                                controller.formatDate(msgDate!),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          MsgChatWidget(
                            isReceiver: message.isReceiver,
                            msg: message.msg,
                            receiverDpUrl: message.senderDpUrl ?? "",
                            senderDpUrl: controller.profilePicPath.value,
                          ),
                        ],
                      );
                    },
                  );
                }),
              ),
            ),

            _footer,
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar(String imageUrl) {
    final owner = args.circle?.members
        ?.firstWhereOrNull((m) => m.role?.toLowerCase() == 'owner');
    final admin = args.circle?.members
        ?.firstWhereOrNull((m) => m.role?.toLowerCase() == 'admin');

    Widget _buildCircle(String imageUrl) {
      return CircleAvatar(
        radius: 16,
        backgroundColor: Colors.grey.shade200,
        backgroundImage: NetworkImage(ApiSecrets.imageUrlFor(imageUrl)),
      );
    }

    Widget _buildInitial(String letter) {
      return CircleAvatar(
        radius: 16,
        backgroundColor: Colors.grey.shade200,
        child: Text(
          letter.toUpperCase(),
          style: const TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.appbarBackgroundColor,
      toolbarHeight: 56,
      elevation: 4,
      centerTitle: false,
      titleSpacing: 0,
      title: Padding(
        padding: REdgeInsets.symmetric(horizontal: 20.0),
        child: Row(
          children: [
            InkWell(
              onTap: () {
                Get.back();
              },
              child: SvgPicture.asset(Assets.svgBackIcon),
            ),
            20.horizontalSpace,

            SizedBox(
              width: 40,
              height: 42,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  if (admin != null)
                    Positioned(
                      left: 10,
                      bottom: 5,
                      child: (admin.userId?.profilePic?.isNotEmpty ?? false)
                          ? _buildCircle(admin.userId!.profilePic!)
                          : _buildInitial(
                        admin.userId?.fullName?.isNotEmpty == true
                            ? admin.userId!.fullName![0]
                            : 'A',
                      ),
                    ),
                  if (owner != null)
                    Positioned(
                      left: 0,
                      child: (owner.userId?.profilePic?.isNotEmpty ?? false)
                          ? _buildCircle(owner.userId!.profilePic!)
                          : _buildInitial(
                        owner.userId?.fullName?.isNotEmpty == true
                            ? owner.userId!.fullName![0]
                            : 'O',
                      ),
                    ),
                ],
              ),
            ),

            12.horizontalSpace,
            GestureDetector(
              onTap: () async {
                var circle = args.circle ?? await controller.getCircleById();
                if (circle != null) {
                  ChatMemberScreenGetPage.toNamed(
                    arg: ChatMemberArgs(
                      circle: circle,
                      chat: args.chat,
                      groupId: args.groupId,
                    ),
                  );
                } else {
                  print("Neither circle nor chat found");
                }
              },
              child: Text(
                args.groupName ?? args.chat?.groupName ?? "Circle Chat",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.lightBlack,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget get _footer {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        color: AppColors.appbarBackgroundColor,
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.greyColor, width: 1.0),
                ),
                child: TextField(
                  focusNode: controller.chatMsg,
                  controller: controller.textEditingController,
                  decoration: const InputDecoration(
                    contentPadding:
                    EdgeInsets.symmetric(vertical: 10.0, horizontal: 12.0),
                    hintText: 'Type here...',
                    border: InputBorder.none,
                  ),
                  style: const TextStyle(color: Colors.black),
                ),
              ),
            ),
            GestureDetector(
              onTap: controller.sendMessage,
              child: Container(
                margin: const EdgeInsets.only(left: 8),
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: AppColors.appbarBackgroundColor,
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(Assets.svgSend),
              ),
            ),
          ],
        ),
      ),
    );
  }
  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateUtils.dateOnly(now);
    final yesterday = today.subtract(const Duration(days: 1));

    if (date == today) return "Today";
    if (date == yesterday) return "Yesterday";

    return "${date.day}-${date.month}-${date.year}";
  }


}
