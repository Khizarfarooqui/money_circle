import '../../common_response.dart';
import 'new_circle.dart';

class NewCircleResponse extends CommonResponse {
  String? errorReason;
  NewCircleData? data;

  NewCircleResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory NewCircleResponse.fromJson(dynamic json) {
    return NewCircleResponse(
      status: json['status'],
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? NewCircleData.fromJson(json['data']) : null,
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
