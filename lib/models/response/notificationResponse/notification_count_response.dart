import '../../common_response.dart';

class NotificationCountResponse extends CommonResponse {
  int? unreadCount;

  NotificationCountResponse({
    super.status,
    super.message,
    super.success,
    this.unreadCount,
  });

  factory NotificationCountResponse.fromJson(dynamic json) {
    final data = json['data'];
    return NotificationCountResponse(
      status: json['status'],
      message: json['message'],
      success: json['success'],
      unreadCount: data?['unreadCount'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final map = super.toJson();
    map['data'] = {"unreadCount": unreadCount};
    return map;
  }
}
