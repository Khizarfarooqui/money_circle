import '../../common_response.dart';
import 'subscription.dart';

class SubscriptionResponse extends CommonResponse {
  String? errorReason;
  SubscriptionData? data;

  SubscriptionResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory SubscriptionResponse.fromJson(dynamic json) {
    return SubscriptionResponse(
      status: json['status'],
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? SubscriptionData.fromJson(json['data']) : null,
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
