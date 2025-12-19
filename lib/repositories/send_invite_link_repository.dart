import '../models/response/sendInviteLink/send_invite_link_response.dart';
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class SendInviteLinkRepository extends BaseRepository {
  Future<SendInviteLinkResponse> sendInviteLinkApi({
    required String circleId,
    required String email,
  }) async {
    final body = {
      "circleId": circleId,
      "email": email,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.shareInviteLink,
      body: body,
      decoder: SendInviteLinkResponse.fromJson,
    );

    return json;
  }
}
