class OtherProfileData {
  OtherProfileData({
    this.id,
    this.phone,
    this.profilePic,
    this.email,
    this.fullName,
    this.planTitle,
    this.moneyCircle,
  });

  String? id;
  String? phone;
  String? profilePic;
  String? email;
  String? fullName;
  String? planTitle;
  List<dynamic>? moneyCircle;

  factory OtherProfileData.fromJson(Map<String, dynamic> json) {
    final userJson = json['user'] ?? {};
    return OtherProfileData(
      id: userJson['_id'],
      phone: userJson['phone'],
      profilePic: userJson['profilePic'],
      email: userJson['email'],
      fullName: userJson['fullName'],
      planTitle: userJson['plan']?['planTitle'],
      moneyCircle: json['moneyCircle'] ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': {
        '_id': id,
        'phone': phone,
        'profilePic': profilePic,
        'email': email,
        'fullName': fullName,
        'plan': {
          'planTitle': planTitle,
        },
      },
      'moneyCircle': moneyCircle ?? [],
    };
  }
}
