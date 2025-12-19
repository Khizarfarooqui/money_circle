import '../models/response/getAllPlans/get_all_plans_response.dart';
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class GetAllPlansRepository extends BaseRepository {


  Future<GetAllPlansResponse> getAllPlans() async {
    return await dioClient.safeApiCall(
      method: ApiMethod.get,
      endpoint: Endpoints.getAllPlans,
      decoder: GetAllPlansResponse.fromJson,
      mockData: GetAllPlansResponse.mock(),
    );
  }
}
