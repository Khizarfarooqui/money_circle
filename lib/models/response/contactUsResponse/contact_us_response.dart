import 'package:financial_familia/models/response/authResponse/user_data.dart';
import '../../common_response.dart';
import 'contact_us.dart';

class ContactUsResponse extends CommonResponse {
  String? errorReason;
  ContactUsData? data;

  ContactUsResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory ContactUsResponse.fromJson(dynamic json) {
    return ContactUsResponse(
      status: json['status'],
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? ContactUsData.fromJson(json['data']) : null,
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
