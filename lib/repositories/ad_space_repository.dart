import '../models/response/adSpace/ad_space_response.dart';
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class AdSpaceRepository extends BaseRepository {


  Future<AdSpaceResponse> getAdSpace() async {
    return await dioClient.safeApiCall(
      method: ApiMethod.get,
      endpoint: Endpoints.getAdSpace,
      decoder: AdSpaceResponse.fromJson,
    );
  }
}
