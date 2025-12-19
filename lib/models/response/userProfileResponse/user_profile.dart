class UserProfileData {
  String? id;
  String? phone;
  String? profilePic;
  String? verificationStatus;
  bool? isProfileSetup;
  int? operatingSince;
  String? referalCode;
  int? userCount;
  dynamic referredBy;
  Plan? plan;
  String? planType;
  bool? isActiveSubscription;
  bool? isFreeSubscription;
  String? subscriptionExpiryDate;
  String? stripeAccountId;
  String? profileBackgroundColor;
  String? createdAt;
  String? updatedAt;
  String? email;
  String? fullName;
  String? nickName;
  String? stripeCustomerId;
  Subscription? subscription;

  UserProfileData({
    this.id,
    this.phone,
    this.profilePic,
    this.verificationStatus,
    this.isProfileSetup,
    this.operatingSince,
    this.referalCode,
    this.userCount,
    this.referredBy,
    this.plan,
    this.planType,
    this.isActiveSubscription,
    this.isFreeSubscription,
    this.subscriptionExpiryDate,
    this.stripeAccountId,
    this.profileBackgroundColor,
    this.createdAt,
    this.updatedAt,
    this.email,
    this.fullName,
    this.nickName,
    this.stripeCustomerId,
    this.subscription,
  });

  factory UserProfileData.fromJson(Map<String, dynamic> json) {
    return UserProfileData(
      id: json['_id'],
      phone: json['phone'],
      profilePic: json['profilePic'],
      verificationStatus: json['verificationStatus'],
      isProfileSetup: json['isProfileSetup'],
      operatingSince: json['operatingSince'],
      referalCode: json['referalCode'],
      userCount: json['userCount'],
      referredBy: json['referredBy'],
      plan: json['plan'] != null ? Plan.fromJson(json['plan']) : null,
      planType: json['planType'],
      isActiveSubscription: json['isActiveSubscription'],
      isFreeSubscription: json['isFreeSubscription'],
      subscriptionExpiryDate: json['subscriptionExpiryDate'],
      stripeAccountId: json['stripeAccountId'],
      profileBackgroundColor: json['profileBackgroundColor'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      email: json['email'],
      fullName: json['fullName'],
      nickName: json['nickName'],
      stripeCustomerId: json['stripeCustomerId'],
      subscription: json['subscription'] != null
          ? Subscription.fromJson(json['subscription'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'phone': phone,
      'profilePic': profilePic,
      'verificationStatus': verificationStatus,
      'isProfileSetup': isProfileSetup,
      'operatingSince': operatingSince,
      'referalCode': referalCode,
      'userCount': userCount,
      'referredBy': referredBy,
      'plan': plan?.toJson(),
      'planType': planType,
      'isActiveSubscription': isActiveSubscription,
      'isFreeSubscription': isFreeSubscription,
      'subscriptionExpiryDate': subscriptionExpiryDate,
      'stripeAccountId': stripeAccountId,
      'profileBackgroundColor': profileBackgroundColor,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'email': email,
      'fullName': fullName,
      'nickName': nickName,
      'stripeCustomerId': stripeCustomerId,
      'subscription': subscription?.toJson(),
    };
  }
}

class Plan {
  String? id;
  String? planTitle;
  List<String>? description;
  String? planType;
  double? price;
  String? interval;
  int? intervalCount;
  int? circleAllowed;
  String? stripeProductId;
  String? stripePriceId;
  String? createdAt;
  String? updatedAt;
  bool? isProfileCustomizationAllowed;

  Plan({
    this.id,
    this.planTitle,
    this.description,
    this.planType,
    this.price,
    this.interval,
    this.intervalCount,
    this.circleAllowed,
    this.stripeProductId,
    this.stripePriceId,
    this.createdAt,
    this.updatedAt,
    this.isProfileCustomizationAllowed,
  });

  factory Plan.fromJson(Map<String, dynamic> json) {
    return Plan(
      id: json['_id'],
      planTitle: json['planTitle'],
      description:
      (json['description'] as List?)?.map((e) => e.toString()).toList(),
      planType: json['planType'],
      price: (json['price'] as num?)?.toDouble(),
      interval: json['interval'],
      intervalCount: json['interval_count'],
      circleAllowed: json['circleAllowed'],
      stripeProductId: json['stripeProductId'],
      stripePriceId: json['stripePriceId'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      isProfileCustomizationAllowed: json['isProfileCustomizationAllowed'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'planTitle': planTitle,
      'description': description,
      'planType': planType,
      'price': price,
      'interval': interval,
      'interval_count': intervalCount,
      'circleAllowed': circleAllowed,
      'stripeProductId': stripeProductId,
      'stripePriceId': stripePriceId,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'isProfileCustomizationAllowed': isProfileCustomizationAllowed,
    };
  }
}

class Subscription {
  String? id;
  String? userId;
  String? plan;
  String? paymentType;
  String? stripeSubscriptionId;
  String? status;
  String? subscriptionStartDate;
  String? subscriptionEndDate;
  String? createdAt;
  String? updatedAt;

  Subscription({
    this.id,
    this.userId,
    this.plan,
    this.paymentType,
    this.stripeSubscriptionId,
    this.status,
    this.subscriptionStartDate,
    this.subscriptionEndDate,
    this.createdAt,
    this.updatedAt,
  });

  factory Subscription.fromJson(Map<String, dynamic> json) {
    return Subscription(
      id: json['_id'],
      userId: json['userId'],
      plan: json['plan'],
      paymentType: json['paymentType'],
      stripeSubscriptionId: json['stripeSubscriptionId'],
      status: json['status'],
      subscriptionStartDate: json['subscriptionStartDate'],
      subscriptionEndDate: json['subscriptionEndDate'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userId': userId,
      'plan': plan,
      'paymentType': paymentType,
      'stripeSubscriptionId': stripeSubscriptionId,
      'status': status,
      'subscriptionStartDate': subscriptionStartDate,
      'subscriptionEndDate': subscriptionEndDate,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}
