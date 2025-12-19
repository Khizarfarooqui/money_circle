class StripeData {
  final String onboardingUrl;
  final String stripeAccountId;

  StripeData({
    required this.onboardingUrl,
    required this.stripeAccountId,
  });

  factory StripeData.fromJson(Map<String, dynamic> json) {
    return StripeData(
      onboardingUrl: json['onboardingUrl'] ?? '',
      stripeAccountId: json['stripeAccountId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'onboardingUrl': onboardingUrl,
    'stripeAccountId': stripeAccountId,
  };
}
