import 'package:financial_familia/models/response/authResponse/user_data.dart';
import '../../common_response.dart';
import 'ad_space_data.dart';

class AdSpaceResponse extends CommonResponse {
  String? errorReason;
  List<AdSpaceData>? data;

  AdSpaceResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory AdSpaceResponse.fromJson(dynamic json) {
    return AdSpaceResponse(
      status: json['status'] ?? 1,
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null
          ? List<AdSpaceData>.from(
        (json['data'] as List).map((e) => AdSpaceData.fromJson(e)),
      )
          : [],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = super.toJson();
    map['reason'] = errorReason;
    if (data != null) {
      map['data'] = data!.map((e) => e.toJson()).toList();
    }
    return map;
  }
}
