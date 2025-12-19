import '../models/common_response.dart';
import '../models/response/getCircleById/get_circle_by_id_response.dart';
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class MakeSecondAdminRepository extends BaseRepository {


  Future<MakeSecondAdminResponse> makeSecondAdminApi({
    required String circleId,
    required String memberId,
  }) async {
    final body = {
      "circleId": circleId,
      "memberId": memberId,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.makeSecondAdmin,
      body: body,
      decoder: MakeSecondAdminResponse.fromJson,
    );

    return json;
  }

}
