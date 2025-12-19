class LeaveCircleData {
  LeaveCircleData({
    this.id,
    this.circleId,
    this.userId,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  LeaveCircleData.fromJson(dynamic json) {
    id = json['_id'] ?? json['id'];
    circleId = json['circleId'];
    userId = json['userId'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  String? id;
  String? circleId;
  String? userId;
  String? status;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['circleId'] = circleId;
    map['userId'] = userId;
    map['status'] = status;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    return map;
  }
}
