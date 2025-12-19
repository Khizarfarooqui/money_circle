import 'package:financial_familia/models/response/authResponse/user_data.dart';
import '../../common_response.dart';
import 'profile_update.dart';

class ProfileUpdateResponse extends CommonResponse {
  String? errorReason;
  ProfileUpdateData? data;

  ProfileUpdateResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory ProfileUpdateResponse.fromJson(dynamic json) {
    return ProfileUpdateResponse(
      status: json['status'],
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? ProfileUpdateData.fromJson(json['data']) : null,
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
      "statusCode": 200, //validation error code 400
      "message": "Login successful",
      'reason':
      "invalidCredentials", //Login: (invalidCredentials, emailNotRegistered)
      "data": UserData.mock(email: 'dummy@gmail.com')
    };
  }
}
