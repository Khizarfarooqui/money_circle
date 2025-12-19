import '../../common_response.dart';
import 'other_profile_data.dart';

class OtherProfileResponse extends CommonResponse {
  String? errorReason;
  OtherProfileData? data;

  OtherProfileResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory OtherProfileResponse.fromJson(dynamic json) {
    return OtherProfileResponse(
      status: json['status'],
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? OtherProfileData.fromJson(json['data']) : null,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = super.toJson();
    map['reason'] = errorReason;

    if (data != null) {
      map['data'] = data!.toJson();
    }
    return map;
  }

  static Map<String, dynamic> mock() {
    return {
      "status": 1,
      "statusCode": 200,
      "message": "Login successful",
      "reason": "",
      "data": {
        "_id": "68adb33ee31d6c2389a0e198",
        "phone": "3361361490",
        "profilePic": "uploads/profilePics/profilePic-1756214463368.jpg",
        "email": "dummy@gmail.com",
        "fullName": "Dummy User",
        "token": "mock_jwt_token_123456",
      }
    };
  }

}
