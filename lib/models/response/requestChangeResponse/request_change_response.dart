import 'package:financial_familia/models/response/requestChangeResponse/request_change_data.dart';
import '../../common_response.dart';

class RequestChangeResponse extends CommonResponse {
  String? errorReason;
  RequestChangeData? data;

  RequestChangeResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory RequestChangeResponse.fromJson(dynamic json) {
    return RequestChangeResponse(
      status: json['status'] ?? 1,
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? RequestChangeData.fromJson(json['data']) : null,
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
      "message": "Request change created successfully",
      "success": true,
      "reason": null,
      "data": {
        "circleId": "68c022a2fed5e9886843644f",
        "fromUser": "68adb5e7e31d6c2389a0e1ca",
        "toUser": "68adb5e7e31d6c2389a0e1cb",
        "status": "pending",
        "_id": "68cc356e1c725dcc3996073d",
        "createdAt": "2025-09-18T16:38:06.425Z",
        "updatedAt": "2025-09-18T16:38:06.437Z",
        "__v": 0,
        "pollId": "68cc356e1c725dcc3996073f",
        "id": "68cc356e1c725dcc3996073d"
      }
    };
  }
}
