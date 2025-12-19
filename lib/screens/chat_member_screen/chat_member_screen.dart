import 'package:financial_familia/widgets/custom_primary_button.dart';

import '../../common_imports.dart';
import '../../generated/assets.dart';
import '../../models/response/dashboard/dashboard_data.dart';
import '../../models/response/messagesResponse/messages_data.dart';
import '../../secrets/api_secrets.dart';
import '../../services/user_profile_service.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/custom_text_widget.dart';
import '../../widgets/user_tile.dart';
import '../circle_page/circle_screen.dart';
import '../other_user_profile_screen/other_user_profile_screen.dart';
import 'controller/chat_member_controller.dart';


// Get Page
class ChatMemberScreenGetPage extends GetPage {
  ChatMemberScreenGetPage()
      : super(
    name: ChatMemberScreen.name,
    page: () => ChatMemberScreen(
      args: Get.arguments as ChatMemberArgs,
    ),
    binding: BindingsBuilder(() => Get.lazyPut<ChatMemberController>(
          () => ChatMemberController(
        args: Get.arguments as ChatMemberArgs,
      ),
    )),
  );

  static toNamed({required ChatMemberArgs arg}) {
    Get.toNamed(ChatMemberScreen.name, arguments: arg);
  }
}

// Argument
class ChatMemberArgs {
  final MessagesData? chat;
  final String groupId;
  final DashboardCircle? circle;

  ChatMemberArgs({
    this.chat,
    required this.groupId,
    this.circle,
  });
}

// Screen
class ChatMemberScreen extends GetView<ChatMemberController> {
  final ChatMemberArgs args;

  static const name = '/chat_member_screen';

  const ChatMemberScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    print("➡️ GroupId received: ${args.groupId}");
    print("➡️ Circle: ${args.circle?.title}");
    print("➡️ ChatName: ${args.chat?.groupName}");
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      showShadow: true,
      body: Padding(
        padding: REdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfileStack(),
              12.verticalSpace,
              _buildUsernameSection(),
              18.verticalSpace,
              _buildChatMembersSection(),
              12.verticalSpace,
              Row(
                children: [
                  SvgPicture.asset(Assets.svgAlert),
                  6.horizontalSpace,
                  GestureDetector(
                    onTap: () => _userMember(args.chat?.groupName ?? "Conversation"),
                    child: CustomTextWidget(
                      text: "Report conversation",
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                      fontColor: AppColors.redColor,
                      fontFamily: fontFamily,
                    ),
                  ),
                ],
              ),

            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileStack() {
    final owner = args.circle?.members
        ?.firstWhereOrNull((m) => m.role?.toLowerCase() == 'owner');
    final admin = args.circle?.members
        ?.firstWhereOrNull((m) => m.role?.toLowerCase() == 'admin');

    return Center(
      child: SizedBox(
        width: 250,
        height: 160,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            if (owner != null)
              Positioned(
                left: 80,
                top: 10,
                child: _circleImage(
                  imageUrl: owner.userId?.profilePic ?? "",
                  name: owner.userId?.fullName ?? "O",
                ),
              ),

            // Admin Image (Left)
            Positioned(
              left: 0,
              top: 30,
              child: _circleImage(
                imageUrl: admin?.userId?.profilePic ?? "",
                name: admin?.userId?.fullName ?? "A",
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circleImage({
    required String imageUrl,
    required String name,
  }) {
    final displayChar = name.isNotEmpty ? name[0].toUpperCase() : '?';

    final hasValidImage = imageUrl.isNotEmpty && !imageUrl.contains("default");

    return Container(
      height: 120,
      width: 120,
      decoration: const BoxDecoration(shape: BoxShape.circle),
      child: ClipOval(
        child: hasValidImage
            ? Image.network(
          ApiSecrets.imageUrlFor(imageUrl),
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _fallbackAvatar(displayChar),
        )
            : _fallbackAvatar(displayChar),
      ),
    );
  }

  Widget _fallbackAvatar(String char) {
    return Container(
      color: AppColors.primaryLight.withOpacity(0.15),
      child: Center(
        child: Text(
          char,
          style: TextStyle(
            fontSize: 42.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryLight,
          ),
        ),
      ),
    );
  }

  // Widget _circleImage(String imageUrl) {
  //   return Container(
  //     height: 120,
  //     width: 120,
  //     decoration: const BoxDecoration(
  //       shape: BoxShape.circle,
  //     ),
  //     child: ClipOval(
  //       child: Image.network(
  //         ApiSecrets.imageUrlFor(imageUrl),
  //         fit: BoxFit.cover,
  //         errorBuilder: (context, error, stackTrace) {
  //           return const Icon(
  //             Icons.person,
  //             size: 50,
  //           );
  //         },
  //       ),
  //     ),
  //   );
  // }


  Widget _buildUsernameSection() {
    return Column(
      children: [
        Center(
          child: CustomTextWidget(
            text: args.chat?.groupName ?? "",
            fontWeight: FontWeight.w600,
            fontSize: 16.sp,
            fontColor: AppColors.lightBlack,
            fontFamily: fontFamily,
          ),
        ),
        8.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                final circleId = args.circle?.id ?? args.chat?.circleId?.toString() ?? "";

                if (circleId.isNotEmpty) {
                  CircleScreenGetPage.toNamed(
                    arg: CircleScreenArgs(
                      circle: args.circle!,
                      circleId: circleId,
                    ),
                  );
                } else {
                  debugPrint("❌ Circle ID not found");
                }
              },


              child: Row(
                children: [
                  CustomTextWidget(
                    text: "Go to money circle",
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                    fontColor: AppColors.primaryLight,
                    fontFamily: fontFamily,
                  ),
                  2.horizontalSpace,
                  SvgPicture.asset(Assets.svgLink),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildChatMembersSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextWidget(
          text: "Chat members",
          fontWeight: FontWeight.w600,
          fontSize: 16.sp,
          fontColor: AppColors.lightBlack,
          fontFamily: fontFamily,
        ),

        20.verticalSpace,
        ..._buildChatMemberList(),
      ],
    );
  }

  List<Widget> _buildChatMemberList() {
    final currentUserId = Get.find<UserProfileService>().userData.value?.id;

    if (args.circle?.members != null && args.circle!.members!.isNotEmpty) {
      final circleMembers = args.circle!.members!;
      return circleMembers.map((m) {
        final userId = m.userId?.id;
        final userName = (userId == currentUserId)
            ? "You"
            : (m.userId?.fullName ?? "Unknown");

        return UserTile(
          name: userName,
          profilePic: m.userId?.profilePic,
          onTap: userId == currentUserId
              ? null
              : () => _userMember(userName),
        );
      }).toList();
    }

    if (args.chat?.members != null && args.chat!.members!.isNotEmpty) {
      final chatMembers = args.chat!.members!;
      return chatMembers.map((m) {
        final userId = m.id;
        final userName = (userId == currentUserId)
            ? "You"
            : (m.fullName ?? "Unknown");

        return UserTile(
          name: userName,
          profilePic: m.profilePic,
          onTap: userId == currentUserId
              ? null // 👈 disable tap on own profile
              : () => _userMember(userName),
        );
      }).toList();
    }

    return [
      const Text("No members found"),
    ];
  }



  Future<void> _reportMember(String userName) async {
    final List<String> reasons = [
      "Harmful, misleading, or damaging behaviour",
      "Disrespectful or inappropriate behaviour",
      "Goes against community guidelines or terms",
      "Fake or pretending to be someone else",
    ];

    Get.bottomSheet(
      BottomSheet(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
        ),
        onClosing: () {},
        builder: (_) {
          return Padding(
            padding: REdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextWidget(
                  text: "Report $userName",
                  fontWeight: FontWeight.w400,
                  fontSize: 16.sp,
                  fontColor: AppColors.lightBlack,
                  fontFamily: fontFamily,
                ),
                const Divider(color: AppColors.greyColor),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: reasons.length,
                  separatorBuilder: (_, __) =>
                  const Divider(color: AppColors.greyColor),
                  itemBuilder: (_, index) {
                    return GestureDetector(
                      onTap: () {
                        Get.back();
                        _handleReport(userName, reasons[index]);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        child: CustomTextWidget(
                          text: reasons[index],
                          fontWeight: FontWeight.w400,
                          fontSize: 16.sp,
                          fontColor: AppColors.redColor,
                          fontFamily: fontFamily,
                        ),
                      ),
                    );
                  },
                ),
                20.verticalSpace,
                CustomPrimaryButton(
                  buttonName: "Cancel",
                  onTap: () => Get.back(),
                  bgColor: AppColors.primaryLight,
                  borderColor: AppColors.primaryLight,
                  textColor: AppColors.white,
                ),
              ],
            ),
          );
        },
      ),
      isScrollControlled: true,
    );
  }

  // void _handleReport(String userName, String reason) {
  //   final groupId = args.chat?.id ?? args.circle?.id ?? args.chatId ?? "";
  //   final memberId = args.circle?.members
  //       ?.firstWhereOrNull((m) => m.userId?.fullName == userName)
  //       ?.userId
  //       ?.id ??
  //       args.chat?.members
  //           ?.firstWhereOrNull((m) => m.fullName == userName)
  //           ?.id ??
  //       "";
  //
  //   if (groupId.isEmpty || memberId.isEmpty) {
  //     debugPrint("❌ Missing groupId($groupId) or memberId($memberId)");
  //     return;
  //   }
  //
  //   controller.reportMember(
  //     groupId: groupId,
  //     memberId: memberId,
  //     reportType: reason,
  //   );
  // }
  void _handleReport(String userName, String reason) {
    final groupId = args.groupId;
    String memberId = "";

    memberId = args.circle?.members
        ?.firstWhereOrNull((m) => m.userId?.fullName == userName)
        ?.userId
        ?.id ??
        args.chat?.members
            ?.firstWhereOrNull((m) => m.fullName == userName)
            ?.id ??
        "";

    if (groupId.isEmpty) {
      debugPrint("❌ Missing groupId ($groupId)");
      return;
    }

    if (memberId.isEmpty) {
      /// 🚨 If no member found → report the conversation
      controller.reportConversation(
        groupId: groupId,
        reportType: reason,
      );
    } else {
      /// ✅ If member found → report that member
      controller.reportMember(
        groupId: groupId,
        memberId: memberId,
        reportType: reason,
      );
    }
  }


  Future<void> _userMember(String userName) async {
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
                    text: userName,
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                    fontColor: AppColors.lightBlack,
                    fontFamily: fontFamily,
                  ),
                  const Divider(color: AppColors.greyColor),
                  GestureDetector(
                    onTap: () {
                      Get.back();
                      _reportMember(userName);
                    },
                    child: CustomTextWidget(
                      text: "Report",
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                      fontColor: AppColors.redColor,
                      fontFamily: fontFamily,
                    ),
                  ),
                  20.verticalSpace,
                  CustomPrimaryButton(
                    buttonName: "Cancel",
                    onTap: () => Get.back(),
                    bgColor: AppColors.primaryLight,
                    borderColor: AppColors.primaryLight,
                    textColor: AppColors.white,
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

}




