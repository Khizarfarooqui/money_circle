class VoteData {
  VoteData({
    this.id,
    this.circleId,
    this.title,
    this.type,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.options,
  });

  String? id;
  String? circleId;
  String? title;
  String? type;
  bool? isActive;
  String? createdAt;
  String? updatedAt;
  int? v;
  List<VoteOption>? options;

  factory VoteData.fromJson(Map<String, dynamic> json) {
    return VoteData(
      id: json['_id'],
      circleId: json['circleId'],
      title: json['title'],
      type: json['type'],
      isActive: json['isActive'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'],
      options: (json['options'] as List<dynamic>?)
          ?.map((e) => VoteOption.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'circleId': circleId,
      'title': title,
      'type': type,
      'isActive': isActive,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
      'options': options?.map((e) => e.toJson()).toList(),
    };
  }
}

class VoteOption {
  VoteOption({
    this.nomineeId,
    this.voters,
    this.id,
  });

  String? nomineeId;
  List<String>? voters;
  String? id;

  factory VoteOption.fromJson(Map<String, dynamic> json) {
    return VoteOption(
      nomineeId: json['nomineeId'],
      voters: (json['voters'] as List<dynamic>?)?.map((e) => e.toString()).toList(),
      id: json['_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nomineeId': nomineeId,
      'voters': voters,
      '_id': id,
    };
  }
}
