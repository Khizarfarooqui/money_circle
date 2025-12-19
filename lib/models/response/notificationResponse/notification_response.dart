import '../../common_response.dart';
import 'notification_data.dart';

class NotificationResponse extends CommonResponse {
  String? errorReason;
  int? totalNotifications;
  int? totalPages;
  List<NotificationData>? notifications;

  NotificationResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.totalNotifications,
    this.totalPages,
    this.notifications,
  });

  factory NotificationResponse.fromJson(dynamic json) {
    final data = json['data'];
    return NotificationResponse(
      status: json['status'],
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      totalNotifications: data?['totalNotifications'],
      totalPages: data?['totalPages'],
      // simpler & safe mapping to List<NotificationData>
      notifications: data?['notification'] != null
          ? (data['notification'] as List<dynamic>)
          .map((e) => NotificationData.fromJson(e as Map<String, dynamic>))
          .toList()
          : <NotificationData>[],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final map = super.toJson();
    map['reason'] = errorReason;
    map['data'] = {
      "totalNotifications": totalNotifications,
      "totalPages": totalPages,
      "notification": notifications?.map((e) => e.toJson()).toList(),
    };
    return map;
  }
}

