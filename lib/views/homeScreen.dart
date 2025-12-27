import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Controllers/home_controller.dart';
import 'MessageScreen.dart';


class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chats")),
      body: Obx(() => ListView.builder(
        itemCount: controller.users.length,
        itemBuilder: (_, index) {
          final user = controller.users[index];
          return ListTile(
            onTap: () => Get.to(() => MessageScreen(user: user)),
            leading: CircleAvatar(
              backgroundImage: NetworkImage(user.profilePicture!),
            ),
            title: Text(user.name!),
            subtitle: Text(user.email!),
          );
        },
      )),
    );
  }
}
