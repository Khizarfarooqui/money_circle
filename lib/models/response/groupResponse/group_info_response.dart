import '../../common_response.dart';
import 'group_info_data.dart';

class GroupInfoResponse extends CommonResponse {
  String? errorReason;
  GroupInfoData? data;

  GroupInfoResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory GroupInfoResponse.fromJson(dynamic json) {
    return GroupInfoResponse(
      status: json['status'] ?? 1,
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? GroupInfoData.fromJson(json['data']) : null,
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
