class MakeSecondAdminData {
  MakeSecondAdminData({
    this.id,
    this.phone,
    this.profilePic,
    this.email,
    this.userName,
  });

  MakeSecondAdminData.fromJson(dynamic json) {
    id = json['_id'];
    phone = json['phone'];
    profilePic = json['profilePic'];
    email = json['email'];
    userName = json['userName'];
  }

  String? id;
  String? phone;
  String? profilePic;
  String? email;
  String? userName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['phone'] = phone;
    map['profilePic'] = profilePic;
    map['email'] = email;
    map['userName'] = userName;
    return map;
  }

  /// Mock for testing UI
  static MakeSecondAdminData mock({
    String? id,
    String? phone,
    String? email,
    String? profilePic,
    String? userName,
  }) {
    return MakeSecondAdminData(
      id: id ?? "1",
      phone: phone ?? "+1234567890",
      email: email ?? "john.doe@example.com",
      userName: userName ?? "john",
      profilePic: profilePic ?? "https://randomuser.me/api/portraits/men/1.jpg",
    );
  }
}
