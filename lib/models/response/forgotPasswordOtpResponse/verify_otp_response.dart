import '../../common_response.dart';
import '../authResponse/user_data.dart';

class VerifyOtpResponse extends CommonResponse {
  VerifyOtpResponse({
    status,
    message,
    this.data,
  }) : super(status: status, message: message);

  VerifyOtpResponse.fromJson(dynamic json) : super.fromJson(json) {
    data = json['data'] != null
        ? VerifyOtpResponseData.fromJson(json['data'])
        : null;
  }

  VerifyOtpResponseData? data;

  @override
  Map<String, dynamic> toJson() {
    final map = super.toJson();
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

  static Map<String, dynamic> mockVerifyRegistrationResponse() => {
    "status": 1,
    "message": "Successful",
    "data": {
      "user": UserData.mock(email: "test@example.com"),
      "token":
      "GHA eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
    },
  };

  static Map<String, dynamic> mockVerifyPasswordResponse() => {
    "status": 1,
    "message": "Successful",
    "data": {
      "_id": "5f9a2b2b2b2b2b2b2b2b2b2b",
      "passwordResetToken": "5f9a2b2b2b2b2b2b2b2b2b2b"
    },
  };
}

class VerifyOtpResponseData {
  VerifyOtpResponseData({
    this.id,
    this.passwordResetToken,
    this.token,
    this.user,
  });

  VerifyOtpResponseData.fromJson(dynamic json) {
    id = json['_id'];
    passwordResetToken = json['passwordResetToken'];
    token = json['token'];
    user = json['user'] != null ? UserData.fromJson(json['user']) : null;
  }

  String? id;
  String? passwordResetToken;
  String? token;
  UserData? user;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['passwordResetToken'] = passwordResetToken;
    map['token'] = token;
    if (user != null) map['user'] = user!.toJson();
    return map;
  }
}
