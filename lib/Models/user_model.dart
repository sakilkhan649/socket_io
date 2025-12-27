class UserModel {
  final int? id;
  final String? name;
  final String? email;
  final String? profilePicture;

  UserModel({this.id, this.name, this.email, this.profilePicture});

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'],
    name: json['name'],
    email: json['email'],
    profilePicture: json['profile_picture'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'profile_picture': profilePicture,
  };
}
