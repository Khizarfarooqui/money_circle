class GetAllPlansData {
  GetAllPlansData({
    this.totalPlans,
    this.plans,
  });

  GetAllPlansData.fromJson(dynamic json) {
    totalPlans = json['totalPlans'];
    if (json['plan'] != null) {
      plans = List<PlanModel>.from(
        json['plan'].map((e) => PlanModel.fromJson(e)),
      );
    }
  }

  int? totalPlans;
  List<PlanModel>? plans;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalPlans'] = totalPlans;
    map['plan'] = plans?.map((e) => e.toJson()).toList();
    return map;
  }
}

class PlanModel {
  PlanModel({
    this.id,
    this.circleAllowed,
    this.planTitle,
    this.description,
    this.planType,
    this.price,
    this.createdAt,
    this.updatedAt,
  });

  PlanModel.fromJson(dynamic json) {
    id = json['_id'] ?? json['id'];
    circleAllowed = json['circleAllowed'];
    planTitle = json['planTitle'];
    description = json['description'] != null
        ? List<String>.from(json['description'])
        : [];
    planType = json['planType'];
    final rawPrice = json['price'];
    price = rawPrice is int ? rawPrice.toDouble() : rawPrice?.toDouble();
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  String? id;
  int? circleAllowed;
  String? planTitle;
  List<String>? description;
  String? planType;
  double? price;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['circleAllowed'] = circleAllowed;
    map['planTitle'] = planTitle;
    map['description'] = description;
    map['planType'] = planType;
    map['price'] = price;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    return map;
  }
}

