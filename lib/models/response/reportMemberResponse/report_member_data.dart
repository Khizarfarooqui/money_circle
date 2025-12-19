class ReportMemberData {
  final String? groupId;
  final String? circleId;
  final String? memberId;
  final String? reporterId;
  final String? type;
  final String? reportType;
  final String? id;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  ReportMemberData({
    this.groupId,
    this.circleId,
    this.memberId,
    this.reporterId,
    this.type,
    this.reportType,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory ReportMemberData.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? json;
    return ReportMemberData(
      groupId: data['groupId'],
      circleId: data['circleId'],
      memberId: data['memberId'],
      reporterId: data['reporterId'],
      type: data['type'],
      reportType: data['reportType'],
      id: data['_id'] ?? data['id'],
      createdAt: data['createdAt'],
      updatedAt: data['updatedAt'],
      v: data['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "groupId": groupId,
      "circleId": circleId,
      "memberId": memberId,
      "reporterId": reporterId,
      "type": type,
      "reportType": reportType,
      "_id": id,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
      "__v": v,
    };
  }
}

