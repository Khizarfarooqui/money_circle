class MessagesDataWrapper {
  List<MessagesData>? conversations;
  List<MessagesData>? expiredConversations;

  MessagesDataWrapper({
    this.conversations,
    this.expiredConversations,
  });

  factory MessagesDataWrapper.fromJson(Map<String, dynamic> json) {
    return MessagesDataWrapper(
      conversations: (json['conversations'] as List<dynamic>?)
          ?.map((e) => MessagesData.fromJson(e))
          .toList(),
      expiredConversations: (json['expiredConversations'] as List<dynamic>?)
          ?.map((e) => MessagesData.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'conversations': conversations?.map((e) => e.toJson()).toList(),
      'expiredConversations': expiredConversations?.map((e) => e.toJson()).toList(),
    };
  }
}

class MessagesData {
  String? id;
  String? groupName;
  CircleId? circleId;
  List<Member>? members;
  String? groupImage;
  bool? status;
  String? createdAt;
  String? updatedAt;
  LastMessage? lastMessage;

  MessagesData({
    this.id,
    this.groupName,
    this.circleId,
    this.members,
    this.groupImage,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.lastMessage,
  });

  factory MessagesData.fromJson(Map<String, dynamic> json) {
    return MessagesData(
      id: json['_id'],
      groupName: json['groupName'],
      circleId: json['circleId'] != null ? CircleId.fromJson(json['circleId']) : null,
      members: (json['members'] as List<dynamic>?)
          ?.map((e) => Member.fromJson(e))
          .toList(),
      groupImage: json['groupImage'],
      status: json['status'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      lastMessage: json['lastMessage'] != null ? LastMessage.fromJson(json['lastMessage']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'groupName': groupName,
      'circleId': circleId?.toJson(),
      'members': members?.map((e) => e.toJson()).toList(),
      'groupImage': groupImage,
      'status': status,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'lastMessage': lastMessage?.toJson(),
    };
  }
}

class CircleId {
  String? id;
  String? title;
  String? status;
  String? createdAt;

  CircleId({
    this.id,
    this.title,
    this.status,
    this.createdAt,
  });

  factory CircleId.fromJson(Map<String, dynamic> json) {
    return CircleId(
      id: json['_id'],
      title: json['title'],
      status: json['status'],
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'status': status,
      'createdAt': createdAt,
    };
  }
}

class Member {
  String? id;
  String? profilePic;
  String? email;
  String? fullName;

  Member({
    this.id,
    this.profilePic,
    this.email,
    this.fullName,
  });

  factory Member.fromJson(Map<String, dynamic> json) {
    return Member(
      id: json['_id'] ?? json['id'],
      profilePic: json['profilePic'],
      email: json['email'],
      fullName: json['fullName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'profilePic': profilePic,
      'email': email,
      'fullName': fullName,
    };
  }
}

class LastMessage {
  String? id;
  String? text;
  Sender? sender;
  String? createdAt;

  LastMessage({
    this.id,
    this.text,
    this.sender,
    this.createdAt,
  });

  factory LastMessage.fromJson(Map<String, dynamic> json) {
    return LastMessage(
      id: json['_id'],
      text: json['text'],
      sender: json['sender'] != null ? Sender.fromJson(json['sender']) : null,
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'text': text,
      'sender': sender?.toJson(),
      'createdAt': createdAt,
    };
  }
}

class Sender {
  String? id;
  String? phone;
  String? countryCode;
  String? profilePic;
  String? email;
  String? fullName;
  String? nickName;
  String? verificationStatus;
  String? accountStatus;
  bool? isProfileSetup;
  int? operatingSince;
  int? rating;

  Sender({
    this.id,
    this.phone,
    this.countryCode,
    this.profilePic,
    this.email,
    this.fullName,
    this.nickName,
    this.verificationStatus,
    this.accountStatus,
    this.isProfileSetup,
    this.operatingSince,
    this.rating,
  });

  factory Sender.fromJson(Map<String, dynamic> json) {
    return Sender(
      id: json['_id'],
      phone: json['phone'],
      countryCode: json['countryCode'],
      profilePic: json['profilePic'],
      email: json['email'],
      fullName: json['fullName'],
      nickName: json['nickName'],
      verificationStatus: json['verificationStatus'],
      accountStatus: json['AccountStatus'],
      isProfileSetup: json['isProfileSetup'],
      operatingSince: json['operatingSince'],
      rating: json['rating'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'phone': phone,
      'countryCode': countryCode,
      'profilePic': profilePic,
      'email': email,
      'fullName': fullName,
      'nickName': nickName,
      'verificationStatus': verificationStatus,
      'AccountStatus': accountStatus,
      'isProfileSetup': isProfileSetup,
      'operatingSince': operatingSince,
      'rating': rating,
    };
  }
}
