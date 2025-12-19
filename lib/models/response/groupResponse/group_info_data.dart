class GroupInfoData {
  String? id;
  String? groupName;
  String? circleId;
  List<GroupMember>? members;
  String? groupImage;
  bool? status;
  String? createdAt;
  String? updatedAt;

  GroupInfoData({
    this.id,
    this.groupName,
    this.circleId,
    this.members,
    this.groupImage,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory GroupInfoData.fromJson(Map<String, dynamic> json) {
    return GroupInfoData(
      id: json['id'],
      groupName: json['groupName'],
      circleId: json['circleId'],
      members: (json['members'] as List<dynamic>?)
          ?.map((e) => GroupMember.fromJson(e))
          .toList(),
      groupImage: json['groupImage'],
      status: json['status'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'groupName': groupName,
      'circleId': circleId,
      'members': members?.map((e) => e.toJson()).toList(),
      'groupImage': groupImage,
      'status': status,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class GroupMember {
  String? id;
  String? phone;
  String? profilePic;
  String? email;
  String? fullName;

  GroupMember({
    this.id,
    this.phone,
    this.profilePic,
    this.email,
    this.fullName,
  });

  factory GroupMember.fromJson(Map<String, dynamic> json) {
    return GroupMember(
      id: json['id'],
      phone: json['phone'],
      profilePic: json['profilePic'],
      email: json['email'],
      fullName: json['fullName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'phone': phone,
      'profilePic': profilePic,
      'email': email,
      'fullName': fullName,
    };
  }
}
