class DeleteUserData {
  DeleteUserData({
    this.id,
    this.fcmToken,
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
    this.profileBackgroundColor,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.email,
    this.fullName,
  });

  DeleteUserData.fromJson(dynamic json) {
    id = json['_id'] ?? json['id'];
    fcmToken = json['fcmToken'];
    password = json['password'];
    phone = json['phone'];
    profilePic = json['profilePic'];
    verificationStatus = json['verificationStatus'];
    isProfileSetup = json['isProfileSetup'];
    operatingSince = json['operatingSince'];
    token = json['token'];
    referalCode = json['referalCode'];
    userCount = json['userCount'];
    referredBy = json['referredBy'];
    plan = json['plan'];
    planType = json['planType'];
    subscriptions = json['subscriptions'] != null
        ? List<dynamic>.from(json['subscriptions'])
        : [];
    isActiveSubscription = json['isActiveSubscription'];
    isFreeSubscription = json['isFreeSubscription'];
    subscriptionExpiryDate = json['subscriptionExpiryDate'];
    stripeAccountId = json['stripeAccountId'];
    profileBackgroundColor = json['profileBackgroundColor'];
    isDeleted = json['isDeleted'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    email = json['email'];
    fullName = json['fullName'];
  }

  String? id;
  String? fcmToken;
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
  String? profileBackgroundColor;
  bool? isDeleted;
  String? createdAt;
  String? updatedAt;
  String? email;
  String? fullName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['fcmToken'] = fcmToken;
    map['password'] = password;
    map['phone'] = phone;
    map['profilePic'] = profilePic;
    map['verificationStatus'] = verificationStatus;
    map['isProfileSetup'] = isProfileSetup;
    map['operatingSince'] = operatingSince;
    map['token'] = token;
    map['referalCode'] = referalCode;
    map['userCount'] = userCount;
    map['referredBy'] = referredBy;
    map['plan'] = plan;
    map['planType'] = planType;
    map['subscriptions'] = subscriptions ?? [];
    map['isActiveSubscription'] = isActiveSubscription;
    map['isFreeSubscription'] = isFreeSubscription;
    map['subscriptionExpiryDate'] = subscriptionExpiryDate;
    map['stripeAccountId'] = stripeAccountId;
    map['profileBackgroundColor'] = profileBackgroundColor;
    map['isDeleted'] = isDeleted;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    map['email'] = email;
    map['fullName'] = fullName;
    return map;
  }
}
