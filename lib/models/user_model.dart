class UserModel {
  String id;
  String name;
  String contact;
  String password;
  String role;
  String? location;
  String? userType;
  String? bio;
  String? avatar;

  UserModel({
    required this.id,
    required this.name,
    required this.contact,
    required this.password,
    required this.role,
    this.location,
    this.userType,
    this.bio,
    this.avatar,
  });
}

