import 'dart:developer';

import '../models/response/getCircleById/get_circle_by_id_response.dart';
import '../models/response/getCircleByUrl/get_circle_by_url_response.dart';
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class GetCircleByIdRepository extends BaseRepository {


  Future<GetCircleByIdResponse> getCircleById({required String id}) async {
    return await dioClient.safeApiCall(
      method: ApiMethod.get,
      endpoint: "${Endpoints.getCircleById}/$id/get",
      decoder: GetCircleByIdResponse.fromJson,
      mockData: GetCircleByIdResponse.mock(),
    );
  }

  Future<GetCircleByUrlResponse> getCircleByUrlApi({required String url}) async {
    final body = {"url": url};

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.getCircleByUrl,
      body: body,
      decoder: GetCircleByUrlResponse.fromJson,
    );

    return json;
  }

  Future<GetCircleByUrlResponse> acceptCircleByUrlApi({required String url}) async {
    final body = {"url": url};

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.acceptCircleByUrl,
      body: body,
      decoder: GetCircleByUrlResponse.fromJson,
    );

    return json;
  }

}
