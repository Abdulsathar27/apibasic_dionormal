class UsersModels {
  final int id;
  final String name;
  final String email;
  final String password;
  final String? avatar;

  UsersModels({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    this.avatar,
  });

  factory UsersModels.fromJson(Map<String, dynamic> json) {
    return UsersModels(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      password: json['password'],
    );
  }
}
