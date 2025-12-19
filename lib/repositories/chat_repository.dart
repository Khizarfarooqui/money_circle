import 'dart:ffi';
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class ChatRepository extends BaseRepository {

  Future<ChatResponse> conversationByIdApi({
    required String conversationId,
    required int skip,
    required int limit
  }) async {
    final body = {
      "skip": skip,
      "limit": limit,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: "${Endpoints.conversationById}$conversationId",
      body: body,
      decoder: ChatResponse.fromJson,
    );

    return json;
  }



}
