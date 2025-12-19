import '../../common_response.dart';

class SavedCardResponse extends CommonResponse {
  SavedCardResponseData? data;

  SavedCardResponse({super.status, super.message, this.data});

  SavedCardResponse.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    data =
        json['data'] != null
            ? SavedCardResponseData.fromJson(json['data'])
            : null;
  }

  static Map<String, dynamic> mock() => {
    "status": 1,
    "message": "Payment methods Details",
    "data": {"last4": "4242", "brand": "visa"},
  };
}

class SavedCardResponseData {
  String? last4;
  String? brand;
  String? paymentId;

  SavedCardResponseData({this.last4, this.brand, this.paymentId});

  SavedCardResponseData.fromJson(Map<String, dynamic> json) {
    last4 = json['last4'];
    brand = json['brand'];
    paymentId = json['paymentId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['last4'] = last4;
    data['brand'] = brand;
    data['paymentId'] = paymentId;
    return data;
  }
}
