import '../models/response/otherUserProfileResponse/other_profile_response.dart';
import '../network/base_repository.dart';
import '../utils/enum/api_method.dart';

class OtherUserProfileRepository extends BaseRepository {

  Future<OtherProfileResponse> getOtherUserProfile(String userId) async {
    var response =  await dioClient.safeApiCall(
      method: ApiMethod.get,
      endpoint: "/api/user/$userId/profile",
      decoder: OtherProfileResponse.fromJson,
      mockData: OtherProfileResponse.mock(),
    );
    if (response.success == true && response.data != null) {

    }
    return response;
  }

}
