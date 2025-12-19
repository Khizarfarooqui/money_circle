class MsgModel {
  final bool isReceiver;
  final String msg;
  final String localId;
  final String? senderId;
  final String? senderDpUrl;
  final DateTime? createdAt; // ✅ naya field

  MsgModel({
    required this.isReceiver,
    required this.msg,
    required this.localId,
    this.senderId,
    this.senderDpUrl,
    this.createdAt,
  });
}
