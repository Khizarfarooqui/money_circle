
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class ReportMemberRepository extends BaseRepository {


  Future<ReportMemberResponse> reportMemberApi({
    required String groupId,
    required String memberId,
    required String reportType,
  }) async {
    final body = {
      "groupId": groupId,
      "memberId": memberId,
      "reportType": reportType,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.reportMember,
      body: body,
      decoder: ReportMemberResponse.fromJson,
    );

    return json;
  }


  Future<ReportMemberResponse> reportConversationApi({
    required String groupId,
    required String reportType,
  }) async {
    final body = {
      "groupId": groupId,
      "reportType": reportType,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.reportConversation,
      body: body,
      decoder: ReportMemberResponse.fromJson,
    );

    return json;
  }
}
