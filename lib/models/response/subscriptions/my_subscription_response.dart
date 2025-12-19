import '../../common_response.dart';

class MySubscriptionResponse extends CommonResponse {
  SubscriptionDetailData? data;

  MySubscriptionResponse({
    super.status,
    super.message,
    this.data,
  });

  MySubscriptionResponse.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    data =
        json['data'] != null
            ? SubscriptionDetailData.fromJson(json['data'])
            : null;
  }

  static mock() => {
    "success": true,
    "status": 1,
    "message": "Subscription Details",
    "data": {
      "subscribeOn": "2024-11-15T16:39:23.000Z",
      "renewalDate": "2025-11-15T16:39:23.000Z",
      "amount": 59.99,
      "autoRenew": false,
    },
  };
}

class SubscriptionDetailData {
  DateTime? subscribeOn;
  DateTime? renewalDate;
  num? amount;
  bool? autoRenew;
  bool? appleSubscription;

  SubscriptionDetailData({
    this.subscribeOn,
    this.renewalDate,
    this.amount,
    this.autoRenew,
    this.appleSubscription,
  });

  SubscriptionDetailData.fromJson(dynamic json) {
    subscribeOn = DateTime.tryParse(json['subscribeOn'])?.toLocal();
    renewalDate = DateTime.tryParse(json['renewalDate'])?.toLocal();
    amount = json['amount'];
    autoRenew = json['autoRenew'];
    appleSubscription = json['appleSubscription'];
  }
}
