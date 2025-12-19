class PayInNowData {
  PayInNowData({
    this.id,
    this.circleId,
    this.userId,
    this.amount,
    this.turn,
    this.currency,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  PayInNowData.fromJson(dynamic json) {
    id = json['_id'] ?? json['id'];
    circleId = json['circleId'];
    userId = json['userId'];
    amount = (json['amount'] as num?)?.toDouble();
    turn = json['turn'];
    currency = json['currency'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  String? id;
  String? circleId;
  String? userId;
  double? amount;
  int? turn;
  String? currency;
  String? status;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['circleId'] = circleId;
    map['userId'] = userId;
    map['amount'] = amount;
    map['turn'] = turn;
    map['currency'] = currency;
    map['status'] = status;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    return map;
  }
}
