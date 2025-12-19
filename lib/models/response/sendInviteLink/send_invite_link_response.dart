import 'package:financial_familia/models/response/authResponse/user_data.dart';
import 'package:financial_familia/models/response/sendInviteLink/send_invite_link.dart';
import '../../common_response.dart';

class SendInviteLinkResponse extends CommonResponse {
  String? errorReason;
  SendInviteData? data;

  SendInviteLinkResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory SendInviteLinkResponse.fromJson(dynamic json) {
    return SendInviteLinkResponse(
      status: json['status'] ?? 1, // Provide a fallback or remove if unused
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'], // optional
      data: json['data'] != null ? SendInviteData.fromJson(json['data']) : null,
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
      "message": "Sent invite link successful",
      'reason':
      "Error",
      "data": UserData.mock(email: 'dummy@gmail.com')
    };
  }
}
