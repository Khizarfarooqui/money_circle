import 'package:financial_familia/screens/chat_screen/chat_screen.dart';
import '../../common_imports.dart';
import '../../generated/assets.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/chat_header_widget.dart';
import '../../widgets/custom_text_widget.dart';
import '../notification_screen/notification_screen.dart';
import 'controller/messages_controller.dart';


// Get Page
class MessagesScreenGetPage extends GetPage {
  MessagesScreenGetPage()
      : super(
    name: MessagesScreen.name,
    page: () => const MessagesScreen(),
    binding: BindingsBuilder(
          () => Get.put<MessagesController>(MessagesController()),
    ),
  );
}

// Screen
class MessagesScreen extends GetView<MessagesController> {
  static const name = '/messages';

  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      showShadow: true,
      appBar: _buildAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextWidget(
                text: "Active chats",
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
                fontColor: AppColors.lightBlack,
                fontFamily: fontFamily,
              ),
              10.verticalSpace,

              Obx(() {
                final chats = controller.chatList;
                if (chats.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: Text("No active chats"),
                  );
                }

                return ListView.builder(
                  itemCount: chats.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final chat = chats[index];

                    final owner = (chat.members?.isNotEmpty ?? false) ? chat.members!.first : null;
                    final admin = (chat.members?.length ?? 0) > 1 ? chat.members![1] : null;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: ChatHeaderWidget(
                        groupName: chat.groupName ?? "Unnamed",
                        message: chat.lastMessage?.text ?? "No messages yet",
                        ownerDpUrl: owner?.profilePic ?? "",
                        adminDpUrl: admin?.profilePic ?? "",
                        isOnline: false,
                        onTap: () {
                          ChatScreenGetPage.toNamed(
                            arg: ChatScreenArgs(
                              chat: chat,
                              groupId: chat.id.toString(),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              }),

              16.verticalSpace,
              Obx(() {
                final expiredChats = controller.expiredChatList;

                if (expiredChats.isEmpty) {
                  return const SizedBox.shrink();
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextWidget(
                      text: "Expired chats",
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColor: AppColors.lightBlack,
                      fontFamily: fontFamily,
                    ),
                    10.verticalSpace,
                    ListView.builder(
                      itemCount: expiredChats.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final chat = expiredChats[index];

                        final owner = (chat.members?.isNotEmpty ?? false) ? chat.members!.first : null;
                        final admin = (chat.members?.length ?? 0) > 1 ? chat.members![1] : null;

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: ChatHeaderWidget(
                            groupName: chat.groupName ?? "Unnamed",
                            message: chat.lastMessage?.text ?? "No messages yet",
                            ownerDpUrl: owner?.profilePic ?? "",
                            adminDpUrl: admin?.profilePic ?? "",
                            isOnline: false,
                            onTap: () {
                              ChatScreenGetPage.toNamed(
                                arg: ChatScreenArgs(
                                  chat: chat,
                                  groupId: chat.id.toString(),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ],
                );
              }),

            ],
          ),
        ),


      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.appbarBackgroundColor,
      surfaceTintColor: AppColors.appbarBackgroundColor,
      elevation: 0,
      centerTitle: false,
      toolbarHeight: 66,
      titleSpacing: 0,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Colors.grey,
              width: 2,
            ),
          ),
        ),
      ),
      title: Padding(
        padding: REdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Get.back(),
              child: Image.asset(
                Assets.pngAppLogo,
                width: 64,
                height: 34,
              ),
            ),
            const Spacer(),
            InkWell(
              onTap: () {
                Get.toNamed(NotificationScreen.name);
              },
              child: SvgPicture.asset(
                Assets.svgNotification,
                width: 24,
                height: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

