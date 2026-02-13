class UserModel {
  final String email;
  final String name;
  final String password;
  final String pic;
  UserModel({
    required this.name,
    required this.email,
    required this.password,
    required this.pic,
  });
  Map<String, dynamic> toJson() {
    return {'email': email, 'name': name, 'password': password, 'pic': pic};
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      password: ['password'].toString(),
      pic: ['pic'].toString(),
    );
  }
}
