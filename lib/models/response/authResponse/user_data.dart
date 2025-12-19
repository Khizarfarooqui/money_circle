import '../getAllPlans/get_all_plans_data.dart';

class UserData {
  UserData({
    this.fcmToken,
    this.phone,
    this.countryCode,
    this.referalCode,
    this.id,
    this.email,
    this.profilePic,
    this.verificationStatus,
    this.isProfileSetup,
    this.operatingSince,
    this.token,
    this.planType,
    this.subscriptions,
    this.isActiveSubscription,
    this.isFreeSubscription,
    this.subscriptionExpiryDate,
    this.createdAt,
    this.updatedAt,
    this.fullName,
    this.nickName,
    this.stripeAccountId,
    this.stripeCustomerId,
    this.userCount,
    this.referredBy,
    this.plan,
    this.profileBackgroundColor,
    this.isDeleted,
    this.password,
    this.v,
  });

  UserData.fromJson(dynamic json) {
    id = json['_id'] ?? json['id'];
    email = json['email'];
    profilePic = json['profilePic'];
    verificationStatus = json['verificationStatus'];
    isProfileSetup = json['isProfileSetup'];
    operatingSince = json['operatingSince'];
    token = json['token'];
    planType = json['planType'];
    subscriptions = json['subscriptions'] ?? [];
    isActiveSubscription = json['isActiveSubscription'];
    isFreeSubscription = json['isFreeSubscription'];
    subscriptionExpiryDate = json['subscriptionExpiryDate'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    fcmToken = json['fcmToken'];
    phone = json['phone'];
    countryCode = json['countryCode'];
    referalCode = json['referalCode'];
    fullName = json['fullName'];
    nickName = json['nickName'];
    stripeAccountId = json['stripeAccountId'];
    stripeCustomerId = json['stripeCustomerId'];
    userCount = json['userCount'];
    referredBy = json['referredBy'];
    profileBackgroundColor = json['profileBackgroundColor'];
    isDeleted = json['isDeleted'];
    password = json['password'];
    v = json['__v'];
    plan = json['plan'] != null ? PlanModel.fromJson(json['plan']) : null;
  }

  String? id;
  String? email;
  String? profilePic;
  String? verificationStatus;
  bool? isProfileSetup;
  int? operatingSince;
  String? token;
  String? planType;
  List<dynamic>? subscriptions;
  bool? isActiveSubscription;
  bool? isFreeSubscription;
  String? subscriptionExpiryDate;
  String? createdAt;
  String? updatedAt;
  String? phone;
  String? countryCode;
  String? fcmToken;
  String? referalCode;
  String? fullName;
  String? nickName;
  String? stripeAccountId;
  String? stripeCustomerId;
  int? userCount;
  dynamic referredBy;
  String? profileBackgroundColor;
  bool? isDeleted;
  String? password;
  int? v;
  PlanModel? plan;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['id'] = id;
    map['email'] = email;
    map['profilePic'] = profilePic;
    map['verificationStatus'] = verificationStatus;
    map['isProfileSetup'] = isProfileSetup;
    map['operatingSince'] = operatingSince;
    map['token'] = token;
    map['planType'] = planType;
    map['subscriptions'] = subscriptions;
    map['isActiveSubscription'] = isActiveSubscription;
    map['isFreeSubscription'] = isFreeSubscription;
    map['subscriptionExpiryDate'] = subscriptionExpiryDate;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    map['phone'] = phone;
    map['countryCode'] = countryCode;
    map['fcmToken'] = fcmToken;
    map['referalCode'] = referalCode;
    map['fullName'] = fullName;
    map['nickName'] = nickName;
    map['stripeAccountId'] = stripeAccountId;
    map['stripeCustomerId'] = stripeCustomerId;
    map['userCount'] = userCount;
    map['referredBy'] = referredBy;
    map['profileBackgroundColor'] = profileBackgroundColor;
    map['isDeleted'] = isDeleted;
    map['password'] = password;
    map['__v'] = v;
    map['plan'] = plan?.toJson();
    return map;
  }

  static Map<String, dynamic> mock({required String email}) => {
    "_id": "683ec3a9e039f7c2a5065bdb",
    "id": "683ec3a9e039f7c2a5065bdb",
    "email": email,
    "phone": "+923003013501",
    "countryCode": "+92",
    "profilePic": "",
    "verificationStatus": "APPROVED",
    "isProfileSetup": true,
    "operatingSince": 2025,
    "token":
    "GHA eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY4M2VjM2E5ZTAzOWY3YzJhNTA2NWJkYiIsImlhdCI6MTc0ODk0MzgyNX0.iBTQpRJCNub4A9bqHBTVgnpuYAlKDcCYZfzICbqiiWU",
    "planType": "Free",
    "subscriptions": [],
    "isActiveSubscription": false,
    "isFreeSubscription": true,
    "subscriptionExpiryDate": null,
    "stripeAccountId": "",
    "stripeCustomerId": "",
    "createdAt": "2025-06-03T09:43:05.962Z",
    "updatedAt": "2025-06-03T09:43:45.446Z",
    "referalCode": "8F40L1",
    "fcmToken": "",
    "profileBackgroundColor": "#FFFFFF",
    "isDeleted": false,
    "password": "",
    "__v": 0,
    "plan": {
      "circleAllowed": 1,
      "_id": "68403786e039f7c2a5065c0f",
      "planTitle": "Bronzes",
      "description": ["Test", "Test 1"],
      "planType": "Free",
      "price": 0,
      "createdAt": "2025-06-04T12:09:42.080Z",
      "updatedAt": "2025-06-04T12:09:42.080Z",
      "id": "68403786e039f7c2a5065c0f",
    }
  };
}
