import '../models/common_response.dart';
import '../models/response/linkedPaymentMethodReesponse/delete_linked_payment_method_response.dart';
import '../models/response/linkedPaymentMethodReesponse/linked_payment_method_response.dart';
import '../models/response/subscriptionResponse/subscription_response.dart';
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class LinkedPaymentMethodRepository extends BaseRepository {

  Future<CommonResponse> addPaymentMethodApi({
    required String paymentMethodId,
  }) async {
    final body = {
      "paymentMethodId": paymentMethodId,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.addPaymentMethodId,
      body: body,
      decoder: LinkedPaymentMethodResponse.fromJson,
    );

    return json;
  }

  Future<LinkedPaymentMethodResponse> getPaymentMethodApi() async {
    var response =  await dioClient.safeApiCall(
      method: ApiMethod.get,
      endpoint: Endpoints.getPaymentMethod,
      decoder: LinkedPaymentMethodResponse.fromJson,
      mockData: LinkedPaymentMethodResponse.mock(),
    );
    if (response.success == true) {

    }
    return response;
  }
  Future<DeleteLinkedPaymentMethodResponse> deletePaymentMethodApi(String paymentMethodId) async {
    var response =  await dioClient.safeApiCall(
      method: ApiMethod.delete,
      endpoint: "${Endpoints.deletePaymentMethod}$paymentMethodId",
      decoder: DeleteLinkedPaymentMethodResponse.fromJson,
      mockData: DeleteLinkedPaymentMethodResponse.mock(),
    );
    if (response.success == true) {

    }
    return response;
  }


}
