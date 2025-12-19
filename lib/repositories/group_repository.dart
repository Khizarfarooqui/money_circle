import '../models/response/groupResponse/group_info_response.dart';
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class GroupRepository extends BaseRepository {

  Future<GroupInfoResponse> groupInfoApi({
    required String groupId,
  }) async {
    final json = await dioClient.safeApiCall(
      method: ApiMethod.get,
      endpoint: "${Endpoints.groupInfo}$groupId/groupInfo",
      decoder: GroupInfoResponse.fromJson,
    );

    return json;
  }
}
