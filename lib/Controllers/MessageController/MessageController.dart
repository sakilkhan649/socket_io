import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Models/MessageModel.dart';
import '../../Models/user_model.dart';
import '../../Services/SocketService/SocketService.dart';


class MessageController extends GetxController {
  final UserModel user;
  final int myUserId = 2; // Replace with actual user ID

  MessageController(this.user);

  final RxList<MessageModel> messages = <MessageModel>[].obs;
  final TextEditingController messageController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    SocketService().connect(userId: myUserId);
    _listenForMessages();
  }

  void _listenForMessages() {
    SocketService().onNewMessage((data) {
      messages.add(MessageModel.fromJson(data));
    });
  }

  void sendMessage() {
    final text = messageController.text.trim();
    if (text.isEmpty) return;

    final msg = MessageModel(
      senderId: myUserId,
      receiverId: user.id!,
      message: text,
      chatID: 1,
      createdAt: DateTime.now(),
      isMe: true,
    );

    messages.add(msg);
    SocketService().sendMessage(msg.toJson());
    messageController.clear();
  }

  @override
  void onClose() {
    SocketService().disconnect();
    super.onClose();
  }
}
