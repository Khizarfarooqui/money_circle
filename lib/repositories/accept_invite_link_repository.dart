

import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class AcceptInviteLinkRepository extends BaseRepository {
  Future<AcceptInviteLinkResponse> acceptInviteLinkApi({
    required String url,
  }) async {
    final body = {
      "url": url,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.acceptInviteLink,
      body: body,
      decoder: AcceptInviteLinkResponse.fromJson,
    );

    return json;
  }
}
