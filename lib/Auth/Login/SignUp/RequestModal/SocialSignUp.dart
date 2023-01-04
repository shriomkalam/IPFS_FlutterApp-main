// To parse this JSON data, do
//
//     final socialSignUp = socialSignUpFromJson(jsonString);

import 'dart:convert';

SocialSignUp socialSignUpFromJson(String str) =>
    SocialSignUp.fromJson(json.decode(str));

String socialSignUpToJson(SocialSignUp data) => json.encode(data.toJson());

class SocialSignUp {
  SocialSignUp({
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.socialiteId,
    required this.singupType,
    required this.deviceToken,
    required this.deviceType,
    required this.action,
    required this.phoneNumber,
    required this.countryCode,
     this.type_of_login,
  });

  String email;
  String firstName;
  String lastName;
  String socialiteId;
  String singupType;
  String deviceToken;
  String deviceType;
  String action;
  String phoneNumber;
  String countryCode;
  String? type_of_login;

  factory SocialSignUp.fromJson(Map<String, dynamic> json) => SocialSignUp(
        email: json["email"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        socialiteId: json["socialite_id"],
        singupType: json["singup_type"],
        deviceToken: json["deviceToken"],
        deviceType: json["deviceType"],
        action: json["action"],
        phoneNumber: json["phoneNumber"],
        countryCode: json["countryCode"],
        type_of_login: json["type_of_login"],
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "first_name": firstName,
        "last_name": lastName,
        "socialite_id": socialiteId,
        "singup_type": singupType,
        "deviceToken": deviceToken,
        "deviceType": deviceType,
        "action": action,
        "phoneNumber": phoneNumber,
        "countryCode": countryCode,
        "type_of_login": type_of_login
      };
}
