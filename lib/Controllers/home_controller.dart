import 'package:get/get.dart';

import '../Models/user_model.dart';


class HomeController extends GetxController {
  var users = <UserModel>[
    UserModel(
      id: 1,
      name: "Sabbir",
      email: "sabbir@gmail.com",
      profilePicture: "https://i.pravatar.cc/150?img=1",
    ),
    UserModel(
      id: 2,
      name: "Jannat",
      email: "jannat@gmail.com",
      profilePicture: "https://i.pravatar.cc/150?img=2",
    ),
  ].obs;
}
