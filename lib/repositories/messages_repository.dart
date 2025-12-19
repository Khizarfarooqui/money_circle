
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class MessagesRepository extends BaseRepository {


  Future<MessagesResponse> getConversationList() async {
    return await dioClient.safeApiCall(
      method: ApiMethod.get,
      endpoint: Endpoints.getConversationList,
      decoder: MessagesResponse.fromJson,
    );
  }
}
