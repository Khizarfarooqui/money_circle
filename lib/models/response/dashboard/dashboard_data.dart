
import 'package:financial_familia/common_imports.dart';

class DashboardData {
  DashboardData({
    this.runningCircles,
    this.completedCircles,
  });

  List<DashboardCircle>? runningCircles;
  List<DashboardCircle>? completedCircles;

  factory DashboardData.fromJson(dynamic json) {
    return DashboardData(
      runningCircles: json['runningCircles'] != null
          ? List<DashboardCircle>.from(
        json['runningCircles'].map((e) => DashboardCircle.fromJson(e)),
      )
          : [],
      completedCircles: json['completedCircles'] != null
          ? List<DashboardCircle>.from(
        json['completedCircles'].map((e) => DashboardCircle.fromJson(e)),
      )
          : [],
    );
  }
  DashboardData.empty();

  Map<String, dynamic> toJson() {
    return {
      'runningCircles': runningCircles?.map((e) => e.toJson()).toList(),
      'completedCircles': completedCircles?.map((e) => e.toJson()).toList(),
    };
  }
}

class DashboardCircle {
  DashboardCircle({
    this.id,
    this.title,
    this.currency,
    this.amount,
    this.turnAmount,
    this.type,
    this.startDate,
    this.endDate,
    this.totalTurns,
    this.inviteLink,
    this.status,
    this.currentTurn,
    this.payinDate,
    this.payoutDate,
    this.nextPayinDate,
    this.createdAt,
    this.updatedAt,
    this.members,
    this.polls,
    this.turnPaymentStatus,
    this.turnPayments,
    this.turnChangeRequest,
    this.toUserTurn,
    this.fromUserTurn,
  });

  DashboardCircle.fromJson(dynamic json) {
    id = json['_id'] ?? json['id'];
    title = json['title'];
    currency = json['currency'];
    amount = (json['amount'] as num?)?.toInt();
    turnAmount = (json['turnAmount'] as num?)?.toDouble();
    type = json['type'];
    fromUserTurn = json['fromUserTurn'];
    toUserTurn = json['toUserTurn'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    totalTurns = json['totalTurns'];
    inviteLink = json['inviteLink'];
    status = json['status'];

    currentTurn = json['currentTurn'];
    payinDate = json['payinDate'];
    payoutDate = json['payoutDate'];
    nextPayinDate = json['nextPayinDate'];

    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];

    if (json['members'] != null && json['members'] is List) {
      members = (json['members'] as List)
          .map((e) => DashboardCircleMember.fromJson(e))
          .toList();
    } else {
      members = [];
    }

    if (json['polls'] != null && json['polls'] is List) {
      polls = List<CirclePoll>.from(
        json['polls'].map((e) => CirclePoll.fromJson(e)),
      );
    }

    turnPaymentStatus = json['turnPaymentStatus'] == true;

    if (json['turnPayments'] != null && json['turnPayments'] is List) {
      turnPayments = (json['turnPayments'] as List)
          .map((e) => TurnPayment.fromJson(e))
          .toList();
    } else {
      turnPayments = [];
    }

    if (json['turnChangeRequest'] != null && json['turnChangeRequest'] is List) {
      turnChangeRequest = (json['turnChangeRequest'] as List)
          .map((e) => TurnChangeRequest.fromJson(e))
          .toList();
    }
  }

  String? id;
  String? title;
  String? currency;
  int? amount;
  double? turnAmount;
  String? type;
  String? startDate;
  String? endDate;
  int? totalTurns;
  String? inviteLink;
  String? status;
  int? fromUserTurn;
  int? toUserTurn;


  int? currentTurn;
  String? payinDate;
  String? payoutDate;
  String? nextPayinDate;

  String? createdAt;
  String? updatedAt;
  List<DashboardCircleMember>? members;
  List<CirclePoll>? polls;
  bool? turnPaymentStatus;
  List<TurnPayment>? turnPayments;
  List<TurnChangeRequest>? turnChangeRequest;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['title'] = title;
    map['currency'] = currency;
    map['amount'] = amount;
    map['turnAmount'] = turnAmount;
    map['totalTurns'] = totalTurns;
    map['type'] = type;
    map['startDate'] = startDate;
    map['endDate'] = endDate;
    map['inviteLink'] = inviteLink;
    map['status'] = status;

    map['currentTurn'] = currentTurn;
    map['payinDate'] = payinDate;
    map['payoutDate'] = payoutDate;
    map['nextPayinDate'] = nextPayinDate;

    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    map['members'] = members?.map((e) => e.toJson()).toList();
    map['polls'] = polls?.map((e) => e.toJson()).toList();
    map['turnPaymentStatus'] = turnPaymentStatus;
    map['turnPayments'] = turnPayments?.map((e) => e.toJson()).toList();
    map['turnChangeRequest'] = turnChangeRequest?.map((e) => e.toJson()).toList();

    return map;
  }
}

class TurnChangeRequest {
  TurnChangeRequest({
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

  String? id;
  String? circleId;
  CircleMemberUser? fromUser;
  CircleMemberUser? toUser;
  int? fromUserTurn;
  int? toUserTurn;
  String? status;
  String? createdAt;
  String? updatedAt;
  String? pollId;
  int? v;

  factory TurnChangeRequest.fromJson(Map<String, dynamic> json) {
    return TurnChangeRequest(
      id: json['_id'] ?? json['id'],
      circleId: json['circleId'],
      fromUser: json['fromUser'] != null
          ? CircleMemberUser.fromJson(json['fromUser'])
          : null,
      toUser: json['toUser'] != null
          ? CircleMemberUser.fromJson(json['toUser'])
          : null,
      fromUserTurn: json['fromUserTurn'],
      toUserTurn: json['toUserTurn'],
      status: json['status'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      pollId: json['pollId'],
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['circleId'] = circleId;
    if (fromUser != null) map['fromUser'] = fromUser!.toJson();
    if (toUser != null) map['toUser'] = toUser!.toJson();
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

class CircleMemberUser {
  CircleMemberUser({
    this.id,
    this.fullName,
    this.email,
    this.phone,
    this.profilePic,
  });

  String? id;
  String? fullName;
  String? email;
  String? phone;
  String? profilePic;

  factory CircleMemberUser.fromJson(Map<String, dynamic> json) {
    return CircleMemberUser(
      id: json['_id'] ?? json['id'],
      fullName: json['fullName'],
      email: json['email'],
      phone: json['phone'],
      profilePic: json['profilePic'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['fullName'] = fullName;
    map['email'] = email;
    map['phone'] = phone;
    map['profilePic'] = profilePic;
    return map;
  }
}


class TurnPayment {
  TurnPayment({
    this.id,
    this.amount,
    this.turn,
    this.status,
    this.createdAt,
  });

  TurnPayment.fromJson(dynamic json) {
    id = json['_id'] ?? json['id'];
    amount = (json['amount'] as num?)?.toDouble();
    turn = json['turn'];
    status = json['status'];
    createdAt = json['createdAt'];
  }

  String? id;
  double? amount;
  int? turn;
  String? status;
  String? createdAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['amount'] = amount;
    map['turn'] = turn;
    map['status'] = status;
    map['createdAt'] = createdAt;
    return map;
  }
}

class DashboardCircleMember {
  DashboardCircleMember({
    this.id,
    this.role,
    this.addedBy,
    this.joinedAt,
    this.userId,
    this.turn,
  });

  DashboardCircleMember.fromJson(dynamic json) {
    id = json['_id'] ?? json['id'];
    role = json['role'];
    turn = json['turn'];
    addedBy = json['addedBy'];
    joinedAt = json['joinedAt'];

    if (json['userId'] is String) {
      userId = DashboardUser(id: json['userId']);
    } else if (json['userId'] is Map<String, dynamic>) {
      userId = DashboardUser.fromJson(json['userId']);
    } else {
      userId = null;
    }
  }


  String? id;
  String? role;
  int? turn;
  String? addedBy;
  String? joinedAt;
  DashboardUser? userId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['role'] = role;
    map['turn'] = turn;
    map['addedBy'] = addedBy;
    map['joinedAt'] = joinedAt;
    map['userId'] = userId?.toJson();
    return map;
  }
}

class DashboardUser {
  DashboardUser({
    this.id,
    this.phone,
    this.profilePic,
    this.fullName,
    this.email,
  });

  String? id;
  String? phone;
  String? profilePic;
  String? fullName;
  String? email;

  factory DashboardUser.fromJson(dynamic json) {
    return DashboardUser(
      id: json['_id'] ?? json['id'],
      phone: json['phone'],
      profilePic: json['profilePic'],
      fullName: json['fullName'],
      email: json['email'],
    );
  }

  factory DashboardUser.withId(String id) {
    return DashboardUser(id: id);
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'phone': phone,
      'profilePic': profilePic,
      'fullName': fullName,
      'email': email,
    };
  }
}

class CirclePoll {
  CirclePoll({
    this.id,
    this.circleId,
    this.title,
    this.type,
    this.isActive,
    this.status,
    this.endsAt,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.options,
    bool? hasVoted,
  }) : hasVoted = (hasVoted ?? false).obs;

  String? id;
  String? circleId;
  String? title;
  String? type;
  bool? isActive;
  String? status;
  String? endsAt;
  String? createdAt;
  String? updatedAt;
  int? v;
  List<Option>? options;

  /// 🟢 This is local UI state, not from backend
  RxBool hasVoted = false.obs;

  factory CirclePoll.fromJson(Map<String, dynamic> json) {
    return CirclePoll(
      id: json['_id'],
      circleId: json['circleId'],
      title: json['title'],
      type: json['type'],
      isActive: json['isActive'],
      status: json['status'],
      endsAt: json['endsAt'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'],
      options: (json['options'] as List<dynamic>?)
          ?.map((e) => Option.fromJson(e))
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
      'status': status,
      'endsAt': endsAt,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
      'options': options?.map((e) => e.toJson()).toList(),
    };
  }
}

class Option {
  Option({
    this.id,
    this.nomineeId,
    this.nominee,
    this.voters,
    this.label,
  });

  String? id;
  String? nomineeId;
  Nominee? nominee;
  List<String>? voters;
  String? label;

  factory Option.fromJson(Map<String, dynamic> json) {
    final nomineeData = json['nomineeId'];

    Nominee? nominee;
    String? nomineeId;

    if (nomineeData != null) {
      if (nomineeData is String) {
        nomineeId = nomineeData;
      } else if (nomineeData is Map<String, dynamic>) {
        nominee = Nominee.fromJson(nomineeData);
        nomineeId = nomineeData['_id'] ?? nomineeData['id'];
      }
    }

    return Option(
      id: json['_id'],
      nomineeId: nomineeId,
      nominee: nominee,
      label: json['label'],
      voters: (json['voters'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'nomineeId': nominee?.toJson() ?? nomineeId,
      'label': label,
      'voters': voters,
    };
  }
}

class Nominee {
  Nominee({
    this.id,
    this.fullName,
    this.email,
    this.phone,
    this.profilePic,
  });

  String? id;
  String? fullName;
  String? email;
  String? phone;
  String? profilePic;

  factory Nominee.fromJson(Map<String, dynamic> json) {
    return Nominee(
      id: json['_id'] ?? json['id'],
      fullName: json['fullName'],
      email: json['email'],
      phone: json['phone'],
      profilePic: json['profilePic'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'profilePic': profilePic,
    };
  }
}


