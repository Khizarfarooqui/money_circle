import 'package:financial_familia/common_imports.dart';
import '../../models/response/dashboard/dashboard_data.dart';
import '../../theme/app_colors.dart';
import '../../utils/custom_scaffold.dart';
import '../../widgets/notification_item_widget.dart';
import 'controller/notification_controller.dart';


class NotificationScreenGetPage extends GetPage {
  NotificationScreenGetPage() : super(
      name: NotificationScreen.name,
      page: () => const NotificationScreen(),
      binding: BindingsBuilder(() => Get.put<NotificationController>(NotificationController()),
      ));
}

// Screen
class NotificationScreen extends GetView<NotificationController> {
  static const String name = '/notification_screen';
  const NotificationScreen({super.key});

  String formatTimeAgo(String? createdAt) {
    if (createdAt == null) return "";
    final created = DateTime.tryParse(createdAt);
    if (created == null) return "";

    final diff = DateTime.now().difference(created);
    if (diff.inDays > 0) {
      return "${diff.inDays} day${diff.inDays > 1 ? 's' : ''} ago";
    } else if (diff.inHours > 0) {
      return "${diff.inHours} hour${diff.inHours > 1 ? 's' : ''} ago";
    } else if (diff.inMinutes > 0) {
      return "${diff.inMinutes} min ago";
    } else {
      return "Just now";
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      screenName: runtimeType.toString(),
      showBackIcon: true,
      showShadow: true,
      titleText: "Notifications",
      body: Obx(() {
        if (controller.notifications.isEmpty) {
          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async {
              await controller.getNotification();
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: const [
                SizedBox(height: 300),
                Center(child: Text("No notifications found")),
              ],
            ),
          );
        }

        return RefreshIndicator(
          color: AppColors.primary,
          onRefresh: () async {
            await controller.getNotification();
          },
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: REdgeInsets.symmetric(vertical: 24.0),
            itemCount: controller.notifications.length,
            itemBuilder: (context, index) {
              final notification = controller.notifications[index];
              return NotificationItem(
                userName: notification.title ?? "Unknown",
                message: notification.message ?? "",
                timeAgo: formatTimeAgo(notification.createdAt?.toIso8601String()),
                onTap: () => controller.handleNotificationTap(notification),
              );
            },
          ),
        );
      }),
    );
  }
}

