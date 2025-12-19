

import 'dart:convert';
import 'dart:developer';

import 'package:get_storage/get_storage.dart';

abstract class LocalStorageService {
  static const containerName = "user";

  static const keyAutoLogin = "autoLogin";
  static const keyRememberMe = "rememberMe";
  static const keyToken = "token";
  static const keyEmail = "email";
  static const keyPhone = "phone";
  static const keyColor = "color";
  static const keyCountryCode = "countryCode";
  static const keyProfilePic = "profilePic";
  static const keyUsername = "username";
  static const keySubscription = "subscription";
  static const keySubscriptionId = 'subscriptionId';
  static const keyUserId = "userId";
  static const keyUserType = "userType";
  static const keyUserData = 'user_data';
  static const keyIsNewLogin = 'is_new_login';
  static const keySavedPassword = 'savedPassword';
  static const keyStripeConnected = "stripeConnected";

  static Future init() async {
    await GetStorage.init(containerName);
  }

  static GetStorage get _storage => GetStorage(containerName);

  //Token
  static Future saveToken(String token) {
    return _storage.write(keyToken, token);
  }

  static Future clearToken() {
    return _storage.remove(keyToken);
  }

  static String? get token => _storage.read(keyToken);

  //User ID
  static Future saveUserId(String userId) {
    return _storage.write(keyUserId, userId);
  }

  static String? get userId => _storage.read(keyUserId);

  // Stripe Connected
  static Future saveStripeConnected(bool value) {
    return _storage.write(keyStripeConnected, value);
  }

  static bool get isStripeConnected => _storage.read(keyStripeConnected) ?? false;

  static Future clearStripeConnection() {
    return _storage.remove(keyStripeConnected);
  }


  //User Type
  static Future saveUserType(String userType) {
    return _storage.write(keyUserType, userType);
  }

  static String? get userType => _storage.read(keyUserType);

  //Email
  static Future saveEmail(String emailAddress) {
    return _storage.write(keyEmail, emailAddress);
  }

  static String get email => _storage.read(keyEmail) ?? '';


  //SavePassword
  static Future savePassword(String password) {
    return _storage.write(keySavedPassword, password);
  }

  static String get savedPassword => _storage.read(keySavedPassword) ?? '';
  static Future<void> clearSavedCredentials() async {
    await _storage.remove(keyPhone);
    await _storage.remove(keySavedPassword);
    await _storage.remove(keyRememberMe);
  }

  // //Auto Login
  static Future setAutoLogin(bool value) {
    return _storage.write(keyAutoLogin, value);
  }

  static bool get isAutoLogin => _storage.read(keyAutoLogin) ?? false;

  // Remember Me
  static Future setRememberMe(bool value) {
    return _storage.write(keyRememberMe, value);
  }

  static bool get isRememberMe => _storage.read(keyRememberMe) ?? false;

  //BgColor
  static Future saveProfileBgColor(String bgColor) {
    return _storage.write(keyColor, bgColor);
  }

  static String get backgroundColor => _storage.read(keyColor) ?? '';

  //Clear BgColor
  static void clearBackgroundColor() {
    _storage.remove(keyColor);
  }

  // User Name
  static Future saveUsername(String name) {
    return _storage.write(keyUsername, name);
  }

  static String get username => _storage.read(keyUsername) ?? '';

  // User Data
  static Future<void> saveUserData(Map<String, dynamic> user) async {
    await _storage.write(keyUserData, jsonEncode(user));
  }

  static Map<String, dynamic>? get userData {
    final jsonString = _storage.read(keyUserData);
    if (jsonString != null) {
      return jsonDecode(jsonString);
    }
    return null;
  }

  static bool get isProfileSetup =>
      userData?['isProfileSetup']?.toString() == 'true';


// New Login
//   static bool get isNewLogin => _storage.read(keyIsNewLogin) == true;
//
//   static void clearNewLoginFlag() {
//     _storage.remove(keyIsNewLogin);
//   }


  //phoneNum
  static Future savePhoneNum(String phoneNum) {
    return _storage.write(keyPhone, phoneNum.replaceAll("+", ""));
  }

  static String get phoneNumber => _storage.read(keyPhone) ?? '';

  //countryCode
  static Future saveCountryCode(String countryCode) {
    log("local storage code: ${countryCode}");
    return _storage.write(keyCountryCode, countryCode);
  }

  static String get countryCode => _storage.read(keyCountryCode) ?? '';

  //profilePic
  static Future saveProfilePic(String profilePicPath) {
    return _storage.write(keyProfilePic, profilePicPath);
  }

  static String get profilePicture => _storage.read(keyProfilePic) ?? '';


  static Future get clear => _storage.erase();

  // Subscription
  static Future saveSubscription(String subscriptionType) {
    return _storage.write(keySubscription, subscriptionType);
  }

  static String get subscriptionType => _storage.read(keySubscription) ?? '';

  static Future saveSubscriptionId(String id) {
    return _storage.write(keySubscriptionId, id);
  }

  static String get id => _storage.read(keySubscriptionId) ?? '';

}
