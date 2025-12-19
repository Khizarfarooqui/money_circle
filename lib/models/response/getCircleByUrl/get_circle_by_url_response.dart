import 'package:financial_familia/models/response/dashboard/dashboard_data.dart';

import '../../common_response.dart';

class GetCircleByUrlResponse extends CommonResponse {
  String? errorReason;
  DashboardCircle? circle;
  bool? turnPaymentStatus;
  String? groupId;

  GetCircleByUrlResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.circle,
    this.turnPaymentStatus,
    this.groupId,
  });

  factory GetCircleByUrlResponse.fromJson(dynamic json) {
    final data = json['data'];
    return GetCircleByUrlResponse(
      status: json['status'] ?? 1,
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      turnPaymentStatus: data?['turnPaymentStatus'],
      groupId: data?['groupId'],
      circle: data != null ? DashboardCircle.fromJson(data) : null,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final map = super.toJson();
    map['reason'] = errorReason;
    map['data'] = {
      if (turnPaymentStatus != null) 'turnPaymentStatus': turnPaymentStatus,
      if (groupId != null) 'groupId': groupId,
      if (circle != null) ...circle!.toJson(),
    };
    return map;
  }

  /// ✅ Mock data (matches your API response format)
  static Map<String, dynamic> mock() {
    return {
      "status": 1,
      "message": "Circle fetched successfully",
      "success": true,
      "reason": null,
      "data": {
        "_id": "68e90642db68efdbcab0fc2c",
        "title": "circle test",
        "currency": "GBP",
        "amount": 12000,
        "turnAmount": 1000,
        "type": "monthly",
        "startDate": "2025-10-10T00:00:00.000Z",
        "currentTurn": 2,
        "payinDate": "2025-11-10T00:00:00.000Z",
        "payoutDate": "2025-11-10T00:00:00.000Z",
        "nextPayinDate": "2025-11-10T00:00:00.000Z",
        "endDate": "2026-10-10T00:00:00.000Z",
        "totalTurns": 12,
        "inviteLink": "financialfamilia/circle/8yallcmj92",
        "status": "active",
        "members": [
          {
            "userId": {
              "_id": "68e9025f07aa039a0b650622",
              "phone": "1111111111",
              "profilePic": "uploads/profilePics/profilePic-1760100984344.jpg",
              "email": "khizarfarooqui4@gmail.com",
              "fullName": "khizar"
            },
            "turn": 1,
            "role": "owner",
            "addedBy": "68e9025f07aa039a0b650622",
            "_id": "68e90642db68efdbcab0fc2d",
            "joinedAt": "2025-10-10T13:12:34.053Z"
          },
          {
            "userId": {
              "_id": "68e9039c07aa039a0b6506cb",
              "phone": "3333905411",
              "profilePic": "uploads/profilePics/profilePic-1760101931030.jpg",
              "email": "asad@gmail.com",
              "fullName": "test as"
            },
            "turn": 2,
            "role": "admin",
            "addedBy": "68e9025f07aa039a0b650622",
            "_id": "68e90657db68efdbcab0fc75",
            "joinedAt": "2025-10-10T13:12:55.446Z"
          }
        ],
        "createdAt": "2025-10-10T13:12:34.053Z",
        "updatedAt": "2025-10-14T12:38:17.240Z",
        "__v": 3,
        "invitation": null
      }
    };
  }
}

