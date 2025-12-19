class RequestChangeData {
  String? id;
  String? circleId;
  String? fromUser;
  String? toUser;
  int? fromUserTurn;
  int? toUserTurn;
  String? status;
  String? createdAt;
  String? updatedAt;
  String? pollId;
  int? v;

  RequestChangeData({
    this.id,
    this.circleId,
    this.fromUser,
    this.toUser,
    this.fromUserTurn,
    this.toUserTurn,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.pollId,
    this.v,
  });

  RequestChangeData.fromJson(dynamic json) {
    id = json['_id'] ?? json['id'];
    circleId = json['circleId'];
    fromUser = json['fromUser'];
    toUser = json['toUser'];
    fromUserTurn = json['fromUserTurn'];
    toUserTurn = json['toUserTurn'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    pollId = json['pollId'];
    v = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['circleId'] = circleId;
    map['fromUser'] = fromUser;
    map['toUser'] = toUser;
    map['fromUserTurn'] = fromUserTurn;
    map['toUserTurn'] = toUserTurn;
    map['status'] = status;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    map['pollId'] = pollId;
    map['__v'] = v;
    return map;
  }
}
