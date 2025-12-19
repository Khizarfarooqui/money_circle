import 'SubscriptionData.dart';

class UserSubscription {
  String? id;
  String? createdAt;
  bool? isCancelled;
  dynamic subscriptionId;
  String? updatedAt;
  String? userId;

  UserSubscription(
      {this.id,
      this.createdAt,
      this.isCancelled,
      this.subscriptionId,
      this.updatedAt,
      this.userId});

  factory UserSubscription.fromJson(Map<String, dynamic> json) {
    return UserSubscription(
      id: json['_id'],
      createdAt: json['createdAt'],
      isCancelled: json['isCancelled'],
      updatedAt: json['updatedAt'],
      userId: json['userId'],
      subscriptionId: json['subscriptionId'] != null
          ? json['subscriptionId'] is Map
              ? SubscriptionData.fromJson(json['subscriptionId'])
              : json['subscriptionId']
          : null,
    );
  }

  SubscriptionData? get subscriptionIdObj =>
      (subscriptionId is SubscriptionData) ? subscriptionId : null;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['createdAt'] = createdAt;
    data['isCancelled'] = isCancelled;
    data['updatedAt'] = updatedAt;
    data['userId'] = userId;
    if (subscriptionId != null) {
      data['subscriptionId'] = (data['subscriptionId'] is String)
          ? subscriptionId
          : subscriptionId!.toJson();
    }
    return data;
  }
}
