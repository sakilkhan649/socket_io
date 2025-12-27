import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Controllers/MessageController/MessageController.dart';
import '../Models/user_model.dart';


class MessageScreen extends StatelessWidget {
  final UserModel user;
  MessageScreen({super.key, required this.user});
  late final MessageController controller = Get.put(MessageController(user));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(user.name ?? 'Chat')),
      body: Column(
        children: [
          Expanded(
            child: Obx(() => ListView.builder(
              reverse: true,
              itemCount: controller.messages.length,
              itemBuilder: (_, index) {
                final msg = controller.messages[
                controller.messages.length - 1 - index];
                return Align(
                  alignment: msg.isMe!
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: msg.isMe! ? Colors.blue : Colors.grey[300],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      msg.message!,
                      style: TextStyle(
                        color: msg.isMe! ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            )),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller.messageController,
                    decoration: const InputDecoration(
                      hintText: "Type a message...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: controller.sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
