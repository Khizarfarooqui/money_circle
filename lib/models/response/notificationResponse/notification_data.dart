import '../dashboard/dashboard_data.dart';

class NotificationData {
  String? id;
  String? title;
  String? message;
  String? type;
  DashboardCircle? circle;
  InvitedByUser? invitedBy;
  InvitedByUser? leftBy;
  List<NotificationUser>? users;
  DateTime? createdAt;
  DateTime? updatedAt;

  NotificationData({
    this.id,
    this.title,
    this.message,
    this.type,
    this.circle,
    this.invitedBy,
    this.leftBy,
    this.users,
    this.createdAt,
    this.updatedAt,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(
      id: (json['id'] ?? json['_id']) as String?,
      title: json['title'] as String?,
      message: json['message'] as String?,
      type: (json['type'] ?? '').toString().toLowerCase(),
      circle: json['circleId'] != null
          ? DashboardCircle.fromJson(json['circleId'])
          : null,
      invitedBy: json['invitedBy'] != null
          ? InvitedByUser.fromJson(json['invitedBy'])
          : null,
      leftBy: json['leftBy'] != null
          ? InvitedByUser.fromJson(json['leftBy'])
          : null,
      users: (json['users'] as List<dynamic>?)
          ?.map((e) => NotificationUser.fromJson(e as Map<String, dynamic>))
          .toList() ??
          <NotificationUser>[],
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'] as String)
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'message': message,
      'type': type,
      'circleId': circle?.toJson(),
      'invitedBy': invitedBy?.toJson(),
      'leftBy': leftBy?.toJson(),
      'users': users?.map((u) => u.toJson()).toList(),
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}


class NotificationUser {
  String? userId;
  bool? isRead;
  String? id;

  NotificationUser({this.userId, this.isRead, this.id});

  factory NotificationUser.fromJson(Map<String, dynamic> json) {
    return NotificationUser(
      userId: json['userId'] as String?,
      isRead: json['isRead'] as bool?,
      id: (json['_id'] ?? json['id']) as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      "isRead": isRead,
      "_id": id,
    };
  }
}

class InvitedByUser {
  String? id;
  String? fullName;
  String? email;
  String? phone;
  String? profilePic;

  InvitedByUser({
    this.id,
    this.fullName,
    this.email,
    this.phone,
    this.profilePic,
  });

  factory InvitedByUser.fromJson(Map<String, dynamic> json) {
    return InvitedByUser(
      id: (json['id'] ?? json['_id']) as String?,
      fullName: json['fullName'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      profilePic: json['profilePic'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'profilePic': profilePic,
    };
  }
}