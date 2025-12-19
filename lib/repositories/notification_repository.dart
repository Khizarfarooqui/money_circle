import '../models/response/notificationResponse/notification_count_response.dart';
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class NotificationRepository extends BaseRepository {

  Future<NotificationResponse> getNotificationApi() async {
    return await dioClient.safeApiCall(
      method: ApiMethod.get,
      endpoint: Endpoints.getNotification,
      decoder: NotificationResponse.fromJson,
    );
  }

  Future<NotificationResponse> getMarkReadNotificationApi() async {
    return await dioClient.safeApiCall(
      method: ApiMethod.get,
      endpoint: Endpoints.getMarkReadNotification,
      decoder: NotificationResponse.fromJson,
    );
  }

  Future<NotificationCountResponse> getNotificationCountApi() async {
    return await dioClient.safeApiCall(
      method: ApiMethod.get,
      endpoint: Endpoints.getNotificationCount,
      decoder: NotificationCountResponse.fromJson,
    );
  }
}
