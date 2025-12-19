import 'package:financial_familia/models/response/authResponse/user_data.dart';
import '../../common_response.dart';
import 'dashboard_data.dart';

class DashboardResponse extends CommonResponse {
  String? errorReason;
  DashboardData? data;

  DashboardResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory DashboardResponse.fromJson(dynamic json) {
    return DashboardResponse(
      status: json['status'] ?? 1,
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? DashboardData.fromJson(json['data']) : null,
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
      "message": "Dashboard fetched successfully",
      "reason": "Error",
      "data": UserData.mock(email: 'dummy@gmail.com'),
    };
  }
}
