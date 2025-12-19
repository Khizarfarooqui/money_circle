

import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_disposable.dart';
import 'package:money_circle/utils/extensions/future_extension.dart';
import 'package:money_circle/utils/extensions/string_extensions.dart';

import '../models/response/userProfileResponse/user_profile.dart';
import '../models/response/userProfileResponse/user_profile_response.dart';
import '../repositories/profile_repository.dart';
import 'local_storage_service.dart';

class UserProfileService extends GetxService {
  static final UserProfileService _instance = UserProfileService._internal();
  
  factory UserProfileService() {
    return _instance;
  }
  
  UserProfileService._internal();
  
  // Repository instance
  final ProfileRepository _profileRepository = ProfileRepository();
  
  // Observable user profile data
  final Rxn<UserProfileData> userData = Rxn<UserProfileData>();
  
  // Common user data fields that might be needed across the app
  final RxString fullName = RxString('');
  final RxString email = RxString('');
  final RxString phone = RxString('');
  final RxString countryCode = RxString('');
  final RxString profilePic = RxString('');
  final RxString planTitle = RxString('');
  final RxString profileBackgroundColor = RxString('');
  
  /// Initialize the service
  Future<UserProfileService> init() async {
    // Load initial data from local storage
    _loadFromLocalStorage();
    return this;
  }
  
  /// Load user data from local storage
  void _loadFromLocalStorage() {
    fullName.value = LocalStorageService.username;
    email.value = LocalStorageService.email;
    phone.value = LocalStorageService.phoneNumber;
    profilePic.value = LocalStorageService.profilePicture;
    planTitle.value = LocalStorageService.subscriptionType;
    profileBackgroundColor.value = LocalStorageService.backgroundColor;
  }
  
  /// Get user profile from API
  Future<UserProfileResponse> getUserProfile({bool showLoader = true}) async {
    final response = showLoader 
        ? await _profileRepository.getUserProfile().showLoader()
        : await _profileRepository.getUserProfile();
    
    if (response.success == true && response.data != null) {
      // Update the user data
      userData.value = response.data;
      
      // Update individual fields
      fullName.value = response.data?.fullName ?? '';
      email.value = response.data?.email ?? '';
      phone.value = response.data?.phone ?? '';
      profilePic.value = response.data?.profilePic ?? '';
      planTitle.value = response.data?.plan?.planTitle ?? '';
      profileBackgroundColor.value = response.data?.profileBackgroundColor ?? '';
      
      // Save to local storage
      await LocalStorageService.saveUsername(fullName.value);
      await LocalStorageService.saveEmail(email.value);
      await LocalStorageService.savePhoneNum(phone.value);
      if (profilePic.value.isNotEmpty) {
        await LocalStorageService.saveProfilePic(profilePic.value);
      }
      await LocalStorageService.saveSubscription(planTitle.value);
      if (profileBackgroundColor.value.isNotEmpty) {
        await LocalStorageService.saveProfileBgColor(profileBackgroundColor.value);
      }
    } else {
      response.message.showErrorToast();
    }
    
    return response;
  }

  /// Update user profile in local service (call after profile update API)
  Future<void> updateUserData({
    String? fullName,
    String? email,
    String? phone,
    String? countryCode,
    String? profilePic,
    String? planTitle,
    String? profileBackgroundColor,
  }) async {
    if (fullName != null) {
      this.fullName.value = fullName;
      await LocalStorageService.saveUsername(fullName);
    }
    if (email != null) {
      this.email.value = email;
      await LocalStorageService.saveEmail(email);
    }
    if (phone != null) {
      this.phone.value = phone;
      await LocalStorageService.savePhoneNum(phone);
    }
    if (countryCode != null) {
      this.countryCode.value = countryCode;
      await LocalStorageService.saveCountryCode(countryCode);
    }
    if (profilePic != null) {
      this.profilePic.value = profilePic;
      await LocalStorageService.saveProfilePic(profilePic);
    }
    if (planTitle != null) {
      this.planTitle.value = planTitle;
      await LocalStorageService.saveSubscription(planTitle);
    }
    if (profileBackgroundColor != null) {
      this.profileBackgroundColor.value = profileBackgroundColor;
      await LocalStorageService.saveProfileBgColor(profileBackgroundColor);
    }
  }
  
  /// Clear user data (on logout)
  void clearUserData() {
    userData.value = null;
    fullName.value = '';
    email.value = '';
    phone.value = '';
    profilePic.value = '';
    planTitle.value = '';
    profileBackgroundColor.value = '';
  }
}