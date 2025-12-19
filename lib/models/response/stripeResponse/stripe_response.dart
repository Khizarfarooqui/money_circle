import '../../common_response.dart';
import 'stripe_data.dart';

class StripeResponse extends CommonResponse {
  String? errorReason;
  StripeData? data;

  StripeResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory StripeResponse.fromJson(dynamic json) {
    return StripeResponse(
      status: json['status'],
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? StripeData.fromJson(json['data']) : null,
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
      "message": "Subscription created successfully",
      "reason": null,
      "data": {
        "message": "Subscription created successfully",
        "subscriptionId": "68836fa76f54f68efb8058f6",
        "client_secret": null
      }
    };
  }

}
