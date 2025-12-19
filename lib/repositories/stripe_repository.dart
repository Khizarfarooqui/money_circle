import '../models/response/stripeResponse/stripe_response.dart';
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class StripeRepository extends BaseRepository {


  Future<StripeResponse> createStripeAccount() async {
    var response =  await dioClient.safeApiCall(
      method: ApiMethod.get,
      endpoint: Endpoints.createStripeAccount,
      decoder: StripeResponse.fromJson,
      mockData: StripeResponse.mock(),
    );
    if (response.success == true && response.data != null) {

    }
    return response;
  }

  Future<StripeResponse> stripeAccountStatus() async {
    var response =  await dioClient.safeApiCall(
      method: ApiMethod.get,
      endpoint: Endpoints.stripeAccountStatus,
      decoder: StripeResponse.fromJson,
      mockData: StripeResponse.mock(),
    );
    if (response.success == true && response.data != null) {

    }
    return response;
  }
}
