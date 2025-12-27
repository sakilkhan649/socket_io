class MessageModel {
  final int? senderId;
  final int? receiverId;
  final int? chatID;
  final String? message;
  final DateTime? createdAt;
  final bool? isMe;

  MessageModel({
    this.senderId,
    this.receiverId,
    this.chatID,
    this.message,
    this.createdAt,
    this.isMe,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) => MessageModel(
    senderId: json['sender_id'],
    receiverId: json['receiver_id'],
    chatID: json['chat_id'],
    message: json['message'],
    createdAt: DateTime.parse(json['created_at']),
    isMe: json['sender_id'] == 2, // Dummy current user ID
  );

  Map<String, dynamic> toJson() => {
    'sender_id': senderId,
    'receiver_id': receiverId,
    'chat_id': chatID,
    'message': message,
    'created_at': createdAt?.toIso8601String(),
  };
}
