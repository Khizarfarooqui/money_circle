class ProfileUpdateData {
  ProfileUpdateData({
    this.fcmToken,
    this.id,
    this.password,
    this.phone,
    this.profilePic,
    this.verificationStatus,
    this.isProfileSetup,
    this.operatingSince,
    this.token,
    this.referalCode,
    this.userCount,
    this.referredBy,
    this.plan,
    this.planType,
    this.subscriptions,
    this.isActiveSubscription,
    this.isFreeSubscription,
    this.subscriptionExpiryDate,
    this.stripeAccountId,
    this.createdAt,
    this.updatedAt,
    this.fullName,
  });

  String? fcmToken;
  String? id;
  String? password;
  String? phone;
  String? profilePic;
  String? verificationStatus;
  bool? isProfileSetup;
  int? operatingSince;
  String? token;
  String? referalCode;
  int? userCount;
  dynamic referredBy;
  dynamic plan;
  String? planType;
  List<dynamic>? subscriptions;
  bool? isActiveSubscription;
  bool? isFreeSubscription;
  dynamic subscriptionExpiryDate;
  String? stripeAccountId;
  String? createdAt;
  String? updatedAt;
  String? fullName;

  factory ProfileUpdateData.fromJson(Map<String, dynamic> json) {
    return ProfileUpdateData(
      fcmToken: json['fcmToken'],
      id: json['_id'] ?? json['id'],
      password: json['password'],
      phone: json['phone'],
      profilePic: json['profilePic'],
      verificationStatus: json['verificationStatus'],
      isProfileSetup: json['isProfileSetup'],
      operatingSince: json['operatingSince'],
      token: json['token'],
      referalCode: json['referalCode'],
      userCount: json['userCount'],
      referredBy: json['referredBy'],
      plan: json['plan'],
      planType: json['planType'],
      subscriptions: json['subscriptions'] ?? [],
      isActiveSubscription: json['isActiveSubscription'],
      isFreeSubscription: json['isFreeSubscription'],
      subscriptionExpiryDate: json['subscriptionExpiryDate'],
      stripeAccountId: json['stripeAccountId'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      fullName: json['fullName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fcmToken': fcmToken,
      '_id': id,
      'password': password,
      'phone': phone,
      'profilePic': profilePic,
      'verificationStatus': verificationStatus,
      'isProfileSetup': isProfileSetup,
      'operatingSince': operatingSince,
      'token': token,
      'referalCode': referalCode,
      'userCount': userCount,
      'referredBy': referredBy,
      'plan': plan,
      'planType': planType,
      'subscriptions': subscriptions ?? [],
      'isActiveSubscription': isActiveSubscription,
      'isFreeSubscription': isFreeSubscription,
      'subscriptionExpiryDate': subscriptionExpiryDate,
      'stripeAccountId': stripeAccountId,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'fullName': fullName,
    };
  }
}
