import 'package:financial_familia/models/response/dashboard/dashboard_data.dart';
import '../../common_response.dart';

class GetCircleByIdResponse extends CommonResponse {
  String? errorReason;
  DashboardCircle? circle;
  bool? turnPaymentStatus;
  String? groupId;

  GetCircleByIdResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.circle,
    this.turnPaymentStatus,
    this.groupId,
  });

  factory GetCircleByIdResponse.fromJson(dynamic json) {
    final data = json['data'];
    return GetCircleByIdResponse(
      status: json['status'] ?? 1,
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      turnPaymentStatus: data?['turnPaymentStatus'],
      groupId: data?['groupId'],
      circle: data?['circle'] != null
          ? DashboardCircle.fromJson(data['circle'])
          : null,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final map = super.toJson();
    map['reason'] = errorReason;
    map['data'] = {
      'turnPaymentStatus': turnPaymentStatus,
      'groupId': groupId,
      if (circle != null) 'circle': circle!.toJson(),
    };
    return map;
  }

  static Map<String, dynamic> mock() {
    return {
      "status": 1,
      "message": "Circle fetched successfully",
      "success": true,
      "reason": null,
      "data": {
        "circle": {
          "_id": "68c1a078c7454e9d62cd069c",
          "title": "vote test",
          "currency": "GBP",
          "amount": 10000,
          "turnAmount": 5000,
          "type": "monthly",
          "startDate": "2025-09-11T00:00:00.000Z",
          "endDate": "2025-11-11T00:00:00.000Z",
          "totalTurns": 3,
          "inviteLink": "financialfamilia/circle/t85kj2f6vx",
          "status": "active",
          "members": [
            {
              "userId": {
                "_id": "68aeda02e31d6c2389a0e89f",
                "phone": "8888888888",
                "profilePic":
                "uploads/profilePics/profilePic-1757936896711.jpg",
                "email": "albert@gmail.com",
                "fullName": "albert"
              },
              "turn": 1,
              "role": "owner",
              "addedBy": "68aeda02e31d6c2389a0e89f",
              "_id": "68c1a078c7454e9d62cd069d",
              "joinedAt": "2025-09-10T15:59:52.340Z"
            },
            {
              "userId": {
                "_id": "68af2b9de31d6c2389a0eb35",
                "phone": "9999999990",
                "profilePic":
                "uploads/profilePics/profilePic-1757948365617.jpg",
                "email": "john@gmail.com",
                "fullName": "johnny"
              },
              "role": "member",
              "turn": 2
            },
            {
              "userId": {
                "_id": "68b85bf3e44194b9fcd24a19",
                "phone": "1111111177",
                "profilePic":
                "uploads/profilePics/profilePic-1756912668780.jpg",
                "email": "fifi@gmail.com",
                "fullName": "fifi"
              },
              "role": "admin",
              "turn": 3
            }
          ],
          "createdAt": "2025-09-10T15:59:52.341Z",
          "updatedAt": "2025-09-15T16:13:50.017Z",
          "__v": 0,
          "currentTurn": 1,
          "invitation": null
        },
        "turnPaymentStatus": false,
        "groupId": "68c1a078c7454e9d62cd069f"
      }
    };
  }
}

