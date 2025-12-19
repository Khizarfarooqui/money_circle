import '../authResponse/user_data.dart';
import 'Stripe3DSActionResponse.dart';

class PurchaseSubscriptionResponse {
  PurchaseSubscriptionResponse.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];

    ///Special case if data contains client_secret use [Stripe3DSActionData] else use [UserData]
    _data = json['data'] is Map
        ? !((json['data'] as Map).containsKey("client_secret"))
            ? UserData.fromJson(json['data'])
            : Stripe3DSActionData.fromJson(json['data'])
        : null;
  }

  bool? success;
  String? message;
  dynamic _data;

  UserData? get userData => (_data is UserData) ? (_data as UserData) : null;

  Stripe3DSActionData? get stripe3DSActionData =>
      (_data is Stripe3DSActionData) ? (_data as Stripe3DSActionData) : null;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    return map;
  }

  static Map<String, dynamic> mock() => {
        "success": true,
        "message": "User Subscription successful",
        "data": {
          "location": {
            "type": "Point",
            "coordinates": [24.8607, 66.990501]
          },
          "notificationSettings": {
            "friendRequest": false,
            "follow": true,
            "message": true,
            "sharePlace": true,
            "like": true,
            "reply": true,
            "replyRecommendationRequest": true,
            "tags": true
          },
          "suggestionSettings": {
            "locationRadius": true,
            "friendsRating": true,
            "category": true
          },
          "_id": "64aeb14feba73e95194b9214",
          "name": "Jahnzeb",
          "email": "mailto:jhnzeb@gmail.com",
          "profilePic": "",
          "googleId": "",
          "facebookId": "",
          "interests": ["6405fd8f12338be4835adf1e"],
          "followersCount": 0,
          "followingCount": 2,
          "friendsCount": 2,
          "reviewsCount": 0,
          "verificationStatus": "PENDING",
          "album": [],
          "collections": ["64b4e301ace6b099eba861e3"],
          "deviceId": "123",
          "isActive": true,
          "profileSetup": true,
          "subscriptionSetup": true,
          "isProfilePublic": true,
          "suggestedPlaces": [],
          "createdAt": "2023-07-12T13:57:35.044Z",
          "updatedAt": "2023-07-19T15:00:04.518Z",
          "dob": "1995-10-22T00:00:00.000Z",
          "isloggedIn": true,
          "fcm_token": "",
          "userSubscription": {
            "_id": "64b7fa74520ef3682a7d9ee8",
            "userId": "64aeb14feba73e95194b9214",
            "subscriptionId": {
              "_id": "64b7b784277ab2817cadc246",
              "name": "Basic",
              "description": "Tier 1: Basic",
              "price": 5,
              "duration": 1,
              "type": "USER",
              "benefits": [
                {
                  "name": "Removal of ads from companies not followed",
                  "isActive": true,
                  "_id": "64b7b784277ab2817cadc247"
                },
                {
                  "name": "C2C chat",
                  "isActive": false,
                  "_id": "64b7b784277ab2817cadc248"
                },
                {
                  "name": "B2C ability to comment on reviews",
                  "isActive": false,
                  "_id": "64b7b784277ab2817cadc249"
                },
                {
                  "name": "Increased visibility in activity feed",
                  "isActive": false,
                  "_id": "64b7b784277ab2817cadc24a"
                }
              ],
              "isActive": true,
              "stripeMembershipId": "price_1NVXOqDHddmdwdwcGkgMwdcB",
              "createdAt": "2023-07-19T10:14:28.853Z",
              "updatedAt": "2023-07-19T10:14:28.853Z"
            },
            "isCancelled": false,
            "createdAt": "2023-07-19T15:00:04.491Z",
            "updatedAt": "2023-07-19T15:00:04.491Z"
          },
          "stripeCustomerId": "cus_OHoQ1TxueeJ2kU"
        }
      };
}
