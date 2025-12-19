import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class DeleteRepository extends BaseRepository {
  Future<DeleteResponse> deleteAccountApi() async {
    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.deleteAccount,
      decoder: DeleteResponse.fromJson,
    );

    return json;
  }
}
