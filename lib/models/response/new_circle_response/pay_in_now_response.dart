import 'package:financial_familia/models/response/new_circle_response/pay_in_now_data.dart';

import '../../common_response.dart';

class PayInNowResponse extends CommonResponse {
  String? errorReason;
  PayInNowData? data;

  PayInNowResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory PayInNowResponse.fromJson(dynamic json) {
    return PayInNowResponse(
      status: json['status'],
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? PayInNowData.fromJson(json['data']) : null,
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
}
