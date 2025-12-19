class SubscriptionData {
  final String subscriptionId;
  final String? clientSecret;

  SubscriptionData({
    required this.subscriptionId,
    this.clientSecret,
  });

  factory SubscriptionData.fromJson(Map<String, dynamic> json) {
    return SubscriptionData(
      subscriptionId: json['subscriptionId'],
      clientSecret: json['client_secret'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subscriptionId': subscriptionId,
      'client_secret': clientSecret,
    };
  }
}
