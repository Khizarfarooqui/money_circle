import '../../common_response.dart';
import 'report_member_data.dart';

class ReportMemberResponse extends CommonResponse {
  String? errorReason;
  ReportMemberData? data;

  ReportMemberResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory ReportMemberResponse.fromJson(dynamic json) {
    return ReportMemberResponse(
      status: json['status'] ?? 1,
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? ReportMemberData.fromJson(json['data']) : null,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final map = super.toJson();
    map['reason'] = errorReason;
    if (data != null) {
      map['data'] = data!.toJson();
    }
    return map;
  }
}
