class SuggestedUserData {
  SuggestedUserData({
    this.id,
    this.phone,
    this.profilePic,
    this.email,
    this.userName,
    this.rating,
  });

  String? id;
  String? phone;
  String? profilePic;
  String? email;
  String? userName;
  int? rating;

  SuggestedUserData.fromJson(dynamic json) {
    id = json['_id'] as String?;
    phone = json['phone'] as String?;
    profilePic = json['profilePic'] as String?;
    email = json['email'] as String?;
    userName = json['fullName'] as String?;
    rating = json['rating'] is int ? json['rating'] : int.tryParse(json['rating']?.toString() ?? "");
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['phone'] = phone;
    map['profilePic'] = profilePic;
    map['email'] = email;
    map['fullName'] = userName;
    map['rating'] = rating;
    return map;
  }

  /// Mock for testing UI
  static SuggestedUserData mock({
    String? id,
    String? phone,
    String? email,
    String? profilePic,
    String? userName,
    int? rating,
  }) {
    return SuggestedUserData(
      id: id ?? "1",
      phone: phone ?? "+1234567890",
      email: email ?? "john.doe@example.com",
      userName: userName ?? "John Doe",
      profilePic: profilePic ?? "https://randomuser.me/api/portraits/men/1.jpg",
      rating: rating ?? 3,
    );
  }
}

class PreviouslyConnectedUserData {
  PreviouslyConnectedUserData({
    this.id,
    this.fullName,
    this.email,
    this.phone,
    this.profilePic,
    this.rating,
  });

  String? id;
  String? fullName;
  String? email;
  String? phone;
  String? profilePic;
  int? rating;

  factory PreviouslyConnectedUserData.fromJson(Map<String, dynamic> json) {
    return PreviouslyConnectedUserData(
      id: (json['_id'] as String?) ?? (json['id'] as String?),
      fullName: json['fullName'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      profilePic: json['profilePic'] as String?,
      rating: json['rating'] is int
          ? json['rating'] as int
          : int.tryParse(json['rating']?.toString() ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'profilePic': profilePic,
      'rating': rating,
    };
  }
}