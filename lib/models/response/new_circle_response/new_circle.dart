  class NewCircleData {
    NewCircleData({
      this.id,
      this.title,
      this.currency,
      this.amount,
      this.type,
      this.startDate,
      this.endDate,
      this.status,
      this.members,
      this.createdAt,
      this.updatedAt,
    });

    NewCircleData.fromJson(dynamic json) {
      id = json['_id'] ?? json['id'];
      title = json['title'];
      amount = (json['amount'] as num?)?.toInt();
      type = json['type'];
      startDate = json['startDate'];
      endDate = json['endDate'];
      status = json['status'];
      createdAt = json['createdAt'];
      updatedAt = json['updatedAt'];

      if (json['members'] != null) {
        members = List<CircleMember>.from(
          json['members'].map((x) => CircleMember.fromJson(x)),
        );
      } else {
        members = [];
      }
    }

    String? id;
    String? title;
    String? currency;
    int? amount;
    String? type;
    String? startDate;
    String? endDate;
    String? status;
    List<CircleMember>? members;
    String? createdAt;
    String? updatedAt;

    Map<String, dynamic> toJson() {
      final map = <String, dynamic>{};
      map['_id'] = id;
      map['title'] = title;
      map['currency'] = currency;
      map['amount'] = amount;
      map['type'] = type;
      map['startDate'] = startDate;
      map['endDate'] = endDate;
      map['status'] = status;
      map['createdAt'] = createdAt;
      map['updatedAt'] = updatedAt;
      map['members'] = members?.map((x) => x.toJson()).toList() ?? [];
      return map;
    }
  }

class CircleMember {
  CircleMember({
    this.userId,
    this.role,
    this.addedBy,
    this.joinedAt,
    this.id,
  });

  CircleMember.fromJson(dynamic json) {
    userId = json['userId'];
    role = json['role'];
    addedBy = json['addedBy'];
    joinedAt = json['joinedAt'];
    id = json['_id'] ?? json['id'];
  }

  String? userId;
  String? role;
  String? addedBy;
  String? joinedAt;
  String? id;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['userId'] = userId;
    map['role'] = role;
    map['addedBy'] = addedBy;
    map['joinedAt'] = joinedAt;
    map['_id'] = id;
    return map;
  }
}
