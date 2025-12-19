import '../models/common_response.dart';
import '../models/response/subscriptionResponse/subscription_response.dart';
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class SubscriptionRepository extends BaseRepository {

  Future<SubscriptionResponse> createSubscriptionApi({
    required String planId,
    required String paymentMethodId,
    required String paymentType,
  }) async {
    final body = {
      "planId": planId,
      "paymentMethodId": paymentMethodId,
      "paymentType": paymentType,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.createSubscription,
      body: body,
      decoder: SubscriptionResponse.fromJson,
    );

    return json;
  }

  Future<CommonResponse> cancelSubscriptionApi() async {
    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.cancelSubscription,
      decoder: CommonResponse.fromJson,
    );

    return json;
  }

  Future<CommonResponse> upgradeSubscriptionApi({
    required String planId,
  }) async {
    final body = {
      "planId": planId,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.upgradeSubscription,
      body: body,
      decoder: SubscriptionResponse.fromJson,
    );

    return json;
  }

  Future<CommonResponse> updateSubscriptionStatusApi(String subscriptionId) async {
    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: "/api/auth/updateSubscriptionStatus/$subscriptionId",
      decoder: CommonResponse.fromJson,
    );

    return json;
  }
}
