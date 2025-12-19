import 'dart:io';

import 'package:dio/dio.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:http_parser/http_parser.dart';
import '../models/response/profileResponse/profile_update_response.dart';
import '../models/response/userProfileResponse/user_profile_response.dart';
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class ProfileRepository extends BaseRepository {

  static final ProfileRepository _instance = ProfileRepository._internal();

  factory ProfileRepository() {
    return _instance;
  }

  ProfileRepository._internal();
  Rxn<UserData> user = Rxn(null);
  // user.value = tempUser;

  Future<UserProfileResponse> getUserProfile() async {
    var response =  await dioClient.safeApiCall(
      method: ApiMethod.get,
      endpoint: Endpoints.getUserProfile,
      decoder: UserProfileResponse.fromJson,
      mockData: UserProfileResponse.mock(),
    );
    if (response.success == true && response.data != null) {

    }
    return response;
  }

  Future<ProfileUpdateResponse> profileUpdateApi({
    String? fullName,
    String? phone,
    String? countryCode,
    File? profilePic,
  }) async {
    final formData = FormData();

    if (fullName != null && fullName.trim().isNotEmpty) {
      formData.fields.add(MapEntry('fullName', fullName.trim()));
    }

    if (phone != null && phone.trim().isNotEmpty) {
      formData.fields.add(MapEntry('phone', phone.trim()));
    }

    if (countryCode != null && countryCode.trim().isNotEmpty) {
      formData.fields.add(MapEntry('countryCode', countryCode.trim()));
    }

    if (profilePic != null) {
      final fileName = profilePic.path.split('/').last;
      final contentType =
      fileName.endsWith('.png')
          ? 'image/png'
          : fileName.endsWith('.jpg') || fileName.endsWith('.jpeg')
          ? 'image/jpeg'
          : fileName.endsWith('.gif')
          ? 'image/gif'
          : 'application/octet-stream';

      formData.files.add(
        MapEntry(
          'profilePic',
          await MultipartFile.fromFile(
            profilePic.path,
            filename: fileName,
            contentType: MediaType.parse(contentType),
          ),
        ),
      );
    }

    final json = await dioClient.safeFormDataRequest(
      method: ApiMethod.post,
      endpoint: Endpoints.updateProfile,
      body: formData,
      decoder: ProfileUpdateResponse.fromJson,
      mockData: ProfileUpdateResponse.mock(),
    );

    return json;
  }

  Future<CommonResponse> profileCustomisationApi({
    required String color,
  }) async {
    final body = {"profileBackgroundColor": color};

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.profileCustomization,
      body: body,
      decoder: CommonResponse.fromJson,
    );

    return json;
  }
}
