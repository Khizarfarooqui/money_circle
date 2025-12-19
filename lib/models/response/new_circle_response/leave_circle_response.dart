import 'package:financial_familia/models/response/new_circle_response/pay_in_now_data.dart';

import '../../common_response.dart';
import 'leave_circle_data.dart';

class LeaveCircleResponse extends CommonResponse {
  String? errorReason;
  LeaveCircleData? data;

  LeaveCircleResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory LeaveCircleResponse.fromJson(dynamic json) {
    return LeaveCircleResponse(
      status: json['status'],
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? LeaveCircleData.fromJson(json['data']) : null,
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
