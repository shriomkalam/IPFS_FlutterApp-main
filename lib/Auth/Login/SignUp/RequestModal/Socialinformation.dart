// To parse this JSON data, do
//
//     final socialGoogleInformation = socialGoogleInformationFromJson(jsonString);

import 'dart:convert';

SocialGoogleInformation socialGoogleInformationFromJson(String str) =>
    SocialGoogleInformation.fromJson(json.decode(str));

String socialGoogleInformationToJson(SocialGoogleInformation data) =>
    json.encode(data.toJson());

class SocialGoogleInformation {
  SocialGoogleInformation({
    required this.givenName,
    required this.locale,
    required this.familyName,
    required this.picture,
    required this.aud,
    required this.azp,
    required this.exp,
    required this.iat,
    required this.iss,
    required this.name,
    required this.email,
    required this.emailVerified,
  });

  String givenName;
  String locale;
  String familyName;
  String picture;
  String aud;
  String azp;
  String exp;
  String iat;
  String iss;
  String name;
  String email;
  dynamic emailVerified;

  factory SocialGoogleInformation.fromJson(Map<String, dynamic> json) =>
      SocialGoogleInformation(
        givenName: json["given_name"].toString(),
        locale: json["locale"].toString(),
        familyName: json["family_name"].toString(),
        picture: json["picture"].toString(),
        aud: json["aud"].toString(),
        azp: json["azp"].toString(),
        exp: json["exp"].toString(),
        iat: json["iat"].toString(),
        iss: json["iss"].toString(),
        name: json["name"].toString(),
        email: json["email"].toString(),
        emailVerified: json["email_verified"],
      );
  factory SocialGoogleInformation.fromJsonFB(Map<String, dynamic> json) =>
      SocialGoogleInformation(
        givenName: json["first_name"].toString(),
        locale: json["locale"].toString(),
        familyName: json["last_name"].toString(),
        picture: json["picture"].toString(),
        aud: json["aud"].toString(),
        azp: json["azp"].toString(),
        exp: json["exp"].toString(),
        iat: json["iat"].toString(),
        iss: json["iss"].toString(),
        name: json["name"].toString(),
        email: json["email"].toString(),
        emailVerified: json["email_verified"],
      );
  Map<String, dynamic> toJson() => {
        "given_name": givenName,
        "locale": locale,
        "family_name": familyName,
        "picture": picture,
        "aud": aud,
        "azp": azp,
        "exp": exp,
        "iat": iat,
        "iss": iss,
        "name": name,
        "email": email,
        "email_verified": emailVerified,
      };
}
