import '../models/response/new_circle_response/leave_circle_response.dart';
import '../models/response/new_circle_response/suggested_users_response.dart';
import '../models/response/reportMemberResponse/report_member_response.dart';
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class MoneyCircleRepository extends BaseRepository {

  Future<NewCircleResponse> createNewCircleApi({
    required String title,
    required String currency,
    required int amount,
    required String type,
    required String startDate,
    required String endDate,
    required String inviteLink,
    List<String>? inviteIds,
  }) async {
    final body = {
      "title": title,
      "currency": currency,
      "amount": amount,
      "type": type,
      "startDate": startDate,
      "endDate": endDate,
      "inviteLink": inviteLink,
      "inviteIds": inviteIds,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.createMoneyCircle,
      body: body,
      decoder: NewCircleResponse.fromJson,
    );

    return json;
  }
  Future<SuggestedUsersResponse> getSuggestedUsersApi({
    required String circleId,
  }) async {
    final body = {
      "circleId": circleId,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.getSuggestedUsers,
      body: body,
      decoder: SuggestedUsersResponse.fromJson,
    );

    return json;
  }

  Future<ReportMemberResponse> reportCircleApi({
    required String circleId,
    required String reportType,
  }) async {
    final body = {
      "circleId": circleId,
      "reportType": reportType,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.reportCircle,
      body: body,
      decoder: ReportMemberResponse.fromJson,
    );

    return json;
  }

  Future<RequestChangeResponse> requestChaneApi({
    required String toUser,
    required String circleId,
  }) async {
    final body = {
      "toUser": toUser,
      "circleId": circleId,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.requestChange,
      body: body,
      decoder: RequestChangeResponse.fromJson,
    );

    return json;
  }

  Future<NewCircleResponse> editMoneyCircleApi({
    required String title,
    required int amount,
    required String startDate,
    required String endDate,
    required String circleId,
    required List<String>? memberIds,
  }) async {
    final body = {
      "title": title,
      "amount": amount,
      "startDate": startDate,
      "endDate": endDate,
    };

    if (memberIds != null && memberIds.isNotEmpty) {
      body["memberId"] = memberIds;
    }

    final json = await dioClient.safeApiCall(
      method: ApiMethod.patch,
      endpoint: "${Endpoints.editMoneyCircle}/$circleId/edit",
      body: body,
      decoder: NewCircleResponse.fromJson,
    );

    return json;
  }

  Future<NewCircleResponse> payInNowApi({
    required String circleId,
  }) async {
    final body = {
      "circleId": circleId,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.payInNow,
      body: body,
      decoder: NewCircleResponse.fromJson,
    );

    return json;
  }

Future<NewCircleResponse> leaveCircleRequest({
    required String circleId,
  }) async {
    final body = {
      "circleId": circleId,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.leaveCircleRequest,
      body: body,
      decoder: NewCircleResponse.fromJson,
    );

    return json;
  }

  Future<LeaveCircleResponse> leaveCircleStatus({
    required String circleId,
    required String status,
  }) async {
    final body = {
      "circleId": circleId,
      "status": status,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.patch,
      endpoint: Endpoints.leaveCircleStatus,
      body: body,
      decoder: LeaveCircleResponse.fromJson,
    );

    return json;
  }

}
