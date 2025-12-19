import '../../common_response.dart';
import 'make_second_admin_data.dart';

class MakeSecondAdminResponse extends CommonResponse {
  String? errorReason;
  MakeSecondAdminData? data;

  MakeSecondAdminResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory MakeSecondAdminResponse.fromJson(dynamic json) {
    return MakeSecondAdminResponse(
      status: json['status'],
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? MakeSecondAdminData.fromJson(json['data']) : null,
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
      "message": "Second admin assigned successfully",
      "reason": null,
      "data": MakeSecondAdminData.mock(),
    };
  }
}
