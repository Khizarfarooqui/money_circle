import '../../common_response.dart';

class Stripe3DSActionResponse extends CommonResponse {
  Stripe3DSActionResponse({
    super.message,
    this.data,
  });

  Stripe3DSActionResponse.fromJson(dynamic json) {
    message = json['message'];
    data = json['data'] != null
        ? Stripe3DSActionData.fromJson(json['data'])
        : null;
  }

  Stripe3DSActionData? data;

  @override
  Map<String, dynamic> toJson() {
    final map = super.toJson();
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }
}

class Stripe3DSActionData {
  Stripe3DSActionData({
    this.clientSecret,
    this.stripeSubscriptionId,
    this.id,
    this.url,
  });

  Stripe3DSActionData.fromJson(dynamic json) {
    clientSecret = json['client_secret'];
    stripeSubscriptionId = json['stripeSubscriptionId'];
    id = json['id'];
    url = json['url'];
  }

  String? clientSecret;
  String? stripeSubscriptionId;
  String? id;
  String? url;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['client_secret'] = clientSecret;
    map['stripeSubscriptionId'] = stripeSubscriptionId;
    map['id'] = id;
    map['url'] = url;
    return map;
  }
}
