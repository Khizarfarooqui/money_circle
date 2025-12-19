import 'package:financial_familia/models/response/authResponse/user_data.dart';
import 'package:financial_familia/utils/extensions/object_extension.dart';
import '../../common_response.dart';

class AuthResponse extends CommonResponse {
  String? errorReason;
  UserData? data;

  AuthResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory AuthResponse.fromJson(dynamic json) {
    return AuthResponse(
      status: json['status'],
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? UserData.fromJson(json['data']['user']) : null,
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

  bool isValid() {
    if (data == null) {
      return false;
    }
    if (data!.id.isNullOrEmpty() || data!.token.isNullOrEmpty()) {
      return false;
    }

    return true;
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
