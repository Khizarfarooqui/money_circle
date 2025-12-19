class LinkedPaymentMethodData {
  LinkedPaymentMethodData({
    this.applePayCards,
    this.googlePayCards,
    this.regularCards,
  });

  List<RegularCard>? applePayCards;
  List<RegularCard>? googlePayCards;
  List<RegularCard>? regularCards;

  LinkedPaymentMethodData.fromJson(dynamic json) {
    applePayCards = (json?['applePayCards'] as List?)
        ?.map((e) => RegularCard.fromJson(e))
        .toList() ?? [];

    googlePayCards = (json?['googlePayCards'] as List?)
        ?.map((e) => RegularCard.fromJson(e))
        .toList() ?? [];

    regularCards = (json?['regularCards'] as List?)
        ?.map((e) => RegularCard.fromJson(e))
        .toList() ?? [];
  }

  Map<String, dynamic> toJson() {
    return {
      'applePayCards': applePayCards?.map((e) => e.toJson()).toList() ?? [],
      'googlePayCards': googlePayCards?.map((e) => e.toJson()).toList() ?? [],
      'regularCards': regularCards?.map((e) => e.toJson()).toList() ?? [],
    };
  }
}

class RegularCard {
  final String id;
  final String brand;
  final String last4;
  final int expMonth;
  final int expYear;
  final String walletType;
  final bool isDefault;

  RegularCard({
    required this.id,
    required this.brand,
    required this.last4,
    required this.expMonth,
    required this.expYear,
    required this.walletType,
    required this.isDefault,
  });

  factory RegularCard.fromJson(Map<String, dynamic> json) {
    return RegularCard(
      id: json['id'],
      brand: json['brand'],
      last4: json['last4'],
      expMonth: json['exp_month'],
      expYear: json['exp_year'],
      walletType: json['walletType'],
      isDefault: json['isDefault'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'brand': brand,
      'last4': last4,
      'exp_month': expMonth,
      'exp_year': expYear,
      'walletType': walletType,
      'isDefault': isDefault,
    };
  }
}





