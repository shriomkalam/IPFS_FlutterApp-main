import 'dart:convert';

UserForgotPassword signUpFromJson(String str) =>
    UserForgotPassword.fromJson(json.decode(str));

class UserForgotPassword {
  UserForgotPassword({
    required this.email,
    required this.action,
    required this.phoneNumber,
    required this.countryCode,
  });

  String action;
  String email;
  String countryCode;
  String phoneNumber;

  factory UserForgotPassword.fromJson(Map<String, dynamic> json) =>
      UserForgotPassword(
        email: json["email"],
        action: json["action"],
        phoneNumber: json["phoneNumber"],
        countryCode: json["countryCode"],
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "action": action,
        "phoneNumber": phoneNumber,
        "countryCode": countryCode,
      };
}
