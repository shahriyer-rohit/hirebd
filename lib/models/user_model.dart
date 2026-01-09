/// Enhanced user model with profile fields.
class UserModel {
  final String id;
  final String name;
  final String contact;
  final String password;
  final String role;
  final String? location;
  final String? userType;
  final String? bio;
  final String? avatar;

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

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'contact': contact,
    'password': password,
    'role': role,
    'location': location,
    'userType': userType,
    'bio': bio,
    'avatar': avatar,
  };

  factory UserModel.fromMap(Map<dynamic, dynamic> m) => UserModel(
    id: m['id'] as String,
    name: m['name'] as String,
    contact: m['contact'] as String,
    password: m['password'] as String,
    role: m['role'] as String,
    location: m['location'] as String?,
    userType: m['userType'] as String?,
    bio: m['bio'] as String?,
    avatar: m['avatar'] as String?,
  );

  UserModel copyWith({
    String? id,
    String? name,
    String? contact,
    String? password,
    String? role,
    String? location,
    String? userType,
    String? bio,
    String? avatar,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      contact: contact ?? this.contact,
      password: password ?? this.password,
      role: role ?? this.role,
      location: location ?? this.location,
      userType: userType ?? this.userType,
      bio: bio ?? this.bio,
      avatar: avatar ?? this.avatar,
    );
  }
}
