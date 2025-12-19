

class LoginRequest {
  String? phone;
  String? countryCode;
  String? password;
  String? fcmToken;

  String? idToken;
  String? accessToken;

  LoginRequest({
    required this.phone,
    required this.countryCode,
    required this.password,
    this.fcmToken,
  });

  LoginRequest.google({
    this.fcmToken,
    this.accessToken,
  });

  LoginRequest.apple({
    this.fcmToken,
    this.idToken,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (phone.isNotNullOrEmpty()) data['phone'] = phone;
    if (phone.isNotNullOrEmpty()) data['countryCode'] = countryCode;
    if (password.isNotNullOrEmpty()) data['password'] = password;
    if (idToken.isNotNullOrEmpty()) data['idToken'] = idToken;
    if (accessToken.isNotNullOrEmpty()) data['accessToken'] = accessToken;
    if (fcmToken.isNotNullOrEmpty()) data['fcmToken'] = fcmToken;
    return data;
  }
}
