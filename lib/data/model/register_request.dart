
class RegisterResponse {
    String fullName;
    String email;
    String password;

    RegisterResponse({
        required this.fullName,
        required this.email,
        required this.password,
    });



    Map<String, dynamic> toJson() => {
        "full_name": fullName,
        "email": email,
        "password": password,
    };
}
