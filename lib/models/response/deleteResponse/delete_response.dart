import 'package:financial_familia/models/response/authResponse/user_data.dart';
import '../../common_response.dart';
import 'delete_user.dart';

class DeleteResponse extends CommonResponse {
  String? errorReason;
  DeleteUserData? data;

  DeleteResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory DeleteResponse.fromJson(dynamic json) {
    return DeleteResponse(
      status: json['status'],
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? DeleteUserData.fromJson(json['data']) : null,
    );
  }

  static DeleteResponse mock() {
    return DeleteResponse(
      status: 1,
      message: "Account deleted successfully",
      success: true,
      errorReason: "mock_reason",
      data: DeleteUserData(
        id: "mock_id",
        fullName: "Mock User",
        email: "deleted -mock",
        isDeleted: true,
        createdAt: DateTime.now().toIso8601String(),
        updatedAt: DateTime.now().toIso8601String(),
      ),
    );
  }

}
