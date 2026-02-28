class AuthModel {
  final String email;
  final String password;
  final String fullname;

  AuthModel({
    required this.email,
    required this.password,
    required this.fullname,
  });

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "password": password,
      "fullname": fullname,
    };
  }
}
