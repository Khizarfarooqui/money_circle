import '../../common_response.dart';
import 'messages_data.dart';

class MessagesResponse extends CommonResponse {
  String? errorReason;
  MessagesDataWrapper? data;

  MessagesResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory MessagesResponse.fromJson(dynamic json) {
    final map = json as Map<String, dynamic>;
    return MessagesResponse(
      status: map['status'] ?? 1,
      message: map['message'],
      success: map['success'],
      errorReason: map['reason'],
      data: map['data'] != null
          ? MessagesDataWrapper.fromJson(map['data'])
          : null,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = super.toJson();
    map['reason'] = errorReason;
    if (data != null) {
      map['data'] = data!.toJson();
    }
    return map;
  }
}