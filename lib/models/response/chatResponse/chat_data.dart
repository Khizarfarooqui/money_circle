class ChatData {
  ChatData({
    this.messages,
    this.total,
  });

  List<Message>? messages;
  int? total;

  factory ChatData.fromJson(Map<String, dynamic> json) {
    return ChatData(
      messages: (json['messages'] as List<dynamic>?)
          ?.map((e) => Message.fromJson(e))
          .toList(),
      total: json['total'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'messages': messages?.map((e) => e.toJson()).toList(),
      'total': total,
    };
  }
}

class Message {
  Message({
    this.id,
    this.groupId,
    this.sender,
    this.text,
    this.readBy,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  String? id;
  String? groupId;
  Sender? sender;
  String? text;
  List<dynamic>? readBy;
  String? createdAt;
  String? updatedAt;
  int? v;

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['_id'] ?? json['id'],
      groupId: json['groupId'],
      sender: json['sender'] != null ? Sender.fromJson(json['sender']) : null,
      text: json['text'],
      readBy: json['readBy'] ?? [],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'groupId': groupId,
      'sender': sender?.toJson(),
      'text': text,
      'readBy': readBy,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}

class Sender {
  Sender({
    this.id,
    this.profilePic,
  });

  String? id;
  String? profilePic;

  factory Sender.fromJson(Map<String, dynamic> json) {
    return Sender(
      id: json['_id'] ?? json['id'],
      profilePic: json['profilePic'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'profilePic': profilePic,
    };
  }
}
