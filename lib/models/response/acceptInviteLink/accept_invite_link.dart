class AcceptInviteLinkData {
  AcceptInviteLinkData({
    this.id,
    this.circleId,
    this.invitedUserEmail,
    this.invitedBy,
    this.url,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  AcceptInviteLinkData.fromJson(dynamic json) {
    id = json['_id'] ?? json['id'];
    circleId = json['circleId'];
    invitedUserEmail = json['invitedUserEmail'];
    invitedBy = json['invitedBy'];
    url = json['url'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  String? id;
  String? circleId;
  String? invitedUserEmail;
  String? invitedBy;
  String? url;
  String? status;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['circleId'] = circleId;
    map['invitedUserEmail'] = invitedUserEmail;
    map['invitedBy'] = invitedBy;
    map['url'] = url;
    map['status'] = status;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    return map;
  }
}
