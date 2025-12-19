import '../models/response/dashboard/dashboard_response.dart';
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class DashboardRepository extends BaseRepository {


  Future<DashboardResponse> getDashboard() async {
    return await dioClient.safeApiCall(
      method: ApiMethod.get,
      endpoint: Endpoints.getDashboard,
      decoder: DashboardResponse.fromJson,
      mockData: DashboardResponse.mock(),
    );
  }
}
