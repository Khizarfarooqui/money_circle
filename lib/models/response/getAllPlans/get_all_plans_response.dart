import '../../common_response.dart';
import 'get_all_plans_data.dart';

class GetAllPlansResponse extends CommonResponse {
  String? errorReason;
  GetAllPlansData? data;

  GetAllPlansResponse({
    super.status,
    super.message,
    super.success,
    this.errorReason,
    this.data,
  });

  factory GetAllPlansResponse.fromJson(dynamic json) {
    return GetAllPlansResponse(
      status: json['status'] ?? 1,
      message: json['message'],
      success: json['success'],
      errorReason: json['reason'],
      data: json['data'] != null ? GetAllPlansData.fromJson(json['data']) : null,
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

  static Map<String, dynamic> mock() {
    return {
      "status": 1,
      "statusCode": 200,
      "message": "Get All Plans",
      "reason": "Mocked for testing",
      "data": GetAllPlansData(
        totalPlans: 1,
        plans: [
          PlanModel(
            id: "mock-id",
            circleAllowed: 1,
            planTitle: "Mock Plan",
            description: ["Mock description"],
            planType: "Free",
            price: 0,
            createdAt: DateTime.now().toIso8601String(),
            updatedAt: DateTime.now().toIso8601String(),
          ),
        ],
      ).toJson(),
    };
  }
}
