import 'package:financial_familia/models/response/new_circle_response/suggested_users_data.dart';

import '../../common_response.dart';

class SuggestedUsersResponse extends CommonResponse {
  String? errorReason;
  List<PreviouslyConnectedUserData>? previouslyConnectedUsers;
  List<SuggestedUserData>? suggestedUsers;

  SuggestedUsersResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.previouslyConnectedUsers,
    this.suggestedUsers,
  });

  factory SuggestedUsersResponse.fromJson(dynamic json) {
    final data = json['data'];
    return SuggestedUsersResponse(
      status: json['status'],
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      previouslyConnectedUsers: data?['previouslyConnectedUsers'] != null
          ? (data['previouslyConnectedUsers'] as List)
          .map((e) => PreviouslyConnectedUserData.fromJson(e))
          .toList()
          : [],
      suggestedUsers: data?['suggestedUsers'] != null
          ? (data['suggestedUsers'] as List)
          .map((e) => SuggestedUserData.fromJson(e))
          .toList()
          : [],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = super.toJson();
    map['reason'] = errorReason;

    map['data'] = {
      "previouslyConnectedUsers": previouslyConnectedUsers?.map((e) => e.toJson()).toList(),
      "suggestedUsers": suggestedUsers?.map((e) => e.toJson()).toList(),
    };

    return map;
  }

  static Map<String, dynamic> mock() {
    return {
      "status": true,
      "message": "success",
      "success": true,
      "reason": null,
      "data": {
        "previouslyConnectedUsers": [
          {
            "_id": "68adec05e31d6c2389a0e422",
            "fullName": "g",
            "email": "s@p.com",
            "phone": "9999999999",
            "profilePic": "https://randomuser.me/api/portraits/men/2.jpg",
            "rating": 3
          }
        ],
        "suggestedUsers": [
          {
            "_id": "68b02028e31d6c2389a0f16d",
            "fullName": "Will Traver",
            "email": "will@gmail.com",
            "phone": "9898989898",
            "profilePic": "https://randomuser.me/api/portraits/men/3.jpg",
            "rating": 3
          }
        ]
      }
    };
  }
}

