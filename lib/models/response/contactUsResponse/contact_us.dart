class ContactUsData {
  ContactUsData({
    this.id,
    this.name,
    this.email,
    this.issue,
    this.images,
    this.createdAt,
    this.updatedAt,
  });

  ContactUsData.fromJson(dynamic json) {
    id = json['_id'] ?? json['id'];
    name = json['name'];
    email = json['email'];
    issue = json['issue'];
    images = json['images'] != null ? List<String>.from(json['images']) : [];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  String? id;
  String? name;
  String? email;
  String? issue;
  List<String>? images;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['name'] = name;
    map['email'] = email;
    map['issue'] = issue;
    map['images'] = images ?? [];
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    return map;
  }
}
