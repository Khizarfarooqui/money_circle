import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class VoteRepository extends BaseRepository {


  Future<VoteResponse> voteForPollApi({
    required String pollId,
    required String nomineeId,
  }) async {
    final body = {
      "nomineeId": nomineeId,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: "${Endpoints.voteForPole}/$pollId/vote",
      body: body,
      decoder: VoteResponse.fromJson,
    );

    return json;
  }

  Future<VoteResponse> voteForChangeReqApi({
    required String pollId,
    required String option,
  }) async {
    final body = {
      "pollId": pollId,
      "option": option,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.voteForChangeReq,
      body: body,
      decoder: VoteResponse.fromJson,
    );

    return json;
  }

  Future<VoteResponse> closeVotingApi({required String id}) async {
    return await dioClient.safeApiCall(
      method: ApiMethod.get,
      endpoint: "${Endpoints.closeVoting}/$id/closeVoting",
      decoder: VoteResponse.fromJson,
      mockData: VoteResponse.mock(),
    );
  }

  Future<VoteResponse> approveTurnChange({
    required String pollId,
    required String circleId,
    required String status,
  }) async {
    final body = {
      "pollId": pollId,
      "circleId": circleId,
      "status": status,
    };

    final json = await dioClient.safeApiCall(
      method: ApiMethod.post,
      endpoint: Endpoints.approveReqChange,
      body: body,
      decoder: VoteResponse.fromJson,
    );

    return json;
  }
}
