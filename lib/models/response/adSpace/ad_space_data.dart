class AdSpaceData {
  AdSpaceData({
    this.businessName,
    this.link,
    this.logo,
    this.startDate,
    this.endDate,
    this.active,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  String? businessName;
  String? link;
  String? logo;
  String? startDate;
  String? endDate;
  bool? active;
  String? id;
  String? createdAt;
  String? updatedAt;
  int? v;

  factory AdSpaceData.fromJson(Map<String, dynamic> json) {
    return AdSpaceData(
      businessName: json['businessName'],
      link: json['link'],
      logo: json['logo'],
      startDate: json['startDate'],
      endDate: json['endDate'],
      active: json['active'],
      id: json['_id'] ?? json['id'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'businessName': businessName,
      'link': link,
      'logo': logo,
      'startDate': startDate,
      'endDate': endDate,
      'active': active,
      '_id': id,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}
