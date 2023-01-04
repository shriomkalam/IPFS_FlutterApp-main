// To parse this JSON data, do
//
//     final signUp = signUpFromJson(jsonString);

import 'dart:convert';

SignUpUser signUpFromJson(String str) => SignUpUser.fromJson(json.decode(str));

class SignUpUser {
  SignUpUser(
      {required this.email,
      required this.password,
      required this.deviceToken,
      required this.deviceType,
      required this.action,
      required this.phoneNumber,
      required this.countryCode,
      this.type_of_login});

  String email;
  String password;
  String deviceToken;
  String deviceType;
  String action;
  String phoneNumber;
  String countryCode;
  String? type_of_login;

  factory SignUpUser.fromJson(Map<String, dynamic> json) => SignUpUser(
      email: json["email"],
      password: json["password"],
      deviceToken: json["deviceToken"],
      deviceType: json["deviceType"],
      action: json["action"],
      phoneNumber: json["phoneNumber"],
      countryCode: json["countryCode"],
      type_of_login: json['type_of_login']);

  Map<String, dynamic> toJson() => {
        "email": email,
        "password": password,
        "deviceToken": deviceToken,
        "deviceType": deviceType,
        "action": action,
        "phoneNumber": phoneNumber,
        "countryCode": countryCode,
        "type_of_login": type_of_login
      };
}
