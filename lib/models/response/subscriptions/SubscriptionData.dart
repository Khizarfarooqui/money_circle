import 'package:flutter/foundation.dart';

class SubscriptionData {
  SubscriptionData({
    this.id,
    this.name,
    this.description,
    this.price,
    this.duration,
    this.type,
    this.isActive,
    this.stripeMembershipId,
    // this.benefits,
    this.startSubscription,
    this.expiryInSeconds,
    this.isChatUsers,
    this.isChatBusiness,
    this.isRemoveAdverts,
    this.isAppearMore,
    this.isPageCustomizable,
    this.isShowOffers,
    this.isFreeAdverts,
    this.isReviewAllowed,
    this.isSurveysAllowed,
    this.appleSubscriptionId,
    this.appleSubscription,
    this.tier,
    this.isStripeEnabled,
  });

  SubscriptionData.fromJson(dynamic json) {
    id = json['_id'];
    name = json['name'];
    description = json['description'];
    price = json['price'];
    duration = json['duration'];
    type = json['type'];
    isActive = json['isActive'];
    stripeMembershipId = json['stripeMembershipId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    tier = json['tier'];
    isStripeEnabled = json['isStripeEnabled'];

    //user benefits
    isChatUsers = json['isChatUsers'];
    isChatBusiness = json['isChatBusiness'];
    isRemoveAdverts = json['isRemoveAdverts'];
    isAppearMore = json['isAppearMore'];
    //business benefits
    isPageCustomizable = json['isPageCustomizable'];
    isShowOffers = json['isShowOffers'];
    isFreeAdverts = json['isFreeAdverts'];
    isReviewAllowed = json['isReviewAllowed'];
    isSurveysAllowed = json['isSurveysAllowed'];
    appleSubscriptionId = json['appleSubscriptionId'];
    appleSubscription = json['appleSubscription'];
    try {
      startSubscription = json['startSubscription'];
      expiryInSeconds = json['expiry'];
    } catch (e) {
      debugPrint(e.toString());
    }

    // if (json['benefits'] != null) {
    //   benefits = [];
    //   json['benefits'].forEach((v) {
    //     benefits?.add(Banefit.fromJson(v));
    //   });
    // }
  }

  String? id;
  String? name;
  String? description;
  num? price;
  int? duration;
  String? type;
  bool? isActive;
  String? stripeMembershipId;
  // List<Banefit>? benefits;
  String? createdAt;
  String? updatedAt;
  int? startSubscription;
  int? expiryInSeconds;
  int? tier;
  bool? isStripeEnabled;

  //user benefits
  bool? isChatUsers;
  bool? isChatBusiness;
  bool? isRemoveAdverts;
  bool? isAppearMore;

  //business benefits
  bool? isPageCustomizable;
  bool? isShowOffers;
  bool? isFreeAdverts;
  bool? isReviewAllowed;
  bool? isSurveysAllowed;
  String? appleSubscriptionId;
  bool? appleSubscription;

  //  isChatUsers,
  //       isChatBusiness,
  //       isRemoveAdverts,
  //       isAppearMore,
  //       isPageCustomizable,
  //       isShowOffers,
  //       isFreeAdverts,
  //       isReviewAllowed,

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['name'] = name;
    map['description'] = description;
    map['price'] = price;
    map['duration'] = duration;
    map['type'] = type;
    map['isActive'] = isActive;
    map['stripeMembershipId'] = stripeMembershipId;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    map['startSubscription'] = startSubscription;
    map['expiry'] = expiryInSeconds;
    map['isChatUsers'] = isChatUsers;
    map['isChatBusiness'] = isChatBusiness;
    map['isRemoveAdverts'] = isRemoveAdverts;
    map['isAppearMore'] = isAppearMore;
    map['isPageCustomizable'] = isPageCustomizable;
    map['isShowOffers'] = isShowOffers;
    map['isFreeAdverts'] = isFreeAdverts;
    map['isReviewAllowed'] = isReviewAllowed;
    map['isSurveysAllowed'] = isSurveysAllowed;
    map['appleSubscriptionId'] = appleSubscriptionId;
    map['appleSubscription'] = appleSubscription;
    map['tier'] = tier;
    map['isStripeEnabled'] = isStripeEnabled;
    // if (benefits != null) {
    //   map['benefits'] = benefits?.map((v) => v.toJson()).toList();
    // }
    return map;
  }
}
