import '../../common_response.dart';
import 'chat_data.dart';

class ChatResponse extends CommonResponse {
  String? errorReason;
  ChatData? data;

  ChatResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory ChatResponse.fromJson(dynamic json) {
    return ChatResponse(
      status: json['status'] ?? 1,
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? ChatData.fromJson(json['data']) : null,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final map = super.toJson();
    map['reason'] = errorReason;
    if (data != null) {
      map['data'] = data!.toJson();
    }
    return map;
  }
}
