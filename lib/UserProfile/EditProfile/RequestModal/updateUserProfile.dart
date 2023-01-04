// To parse this JSON data, do
//
//     final updateUserProfile = updateUserProfileFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

UpdateUserProfile updateUserProfileFromJson(String str) =>
    UpdateUserProfile.fromJson(json.decode(str));

String updateUserProfileToJson(UpdateUserProfile data) =>
    json.encode(data.toJson());

class UpdateUserProfile {
  UpdateUserProfile(
      {required this.firstName,
      this.lastName,
      this.dob,
      this.gender,
      required this.countryCode,
      required this.phoneNumber,
      this.profilePic,
      this.emailId});

  String firstName;
  String? lastName;
  String? dob;
  String? gender;
  String countryCode;
  String phoneNumber;
  String? profilePic;
  String? emailId;

  factory UpdateUserProfile.fromJson(Map<String, dynamic> json) =>
      UpdateUserProfile(
        firstName: json["first_name"],
        lastName: json["last_name"],
        dob: json["dob"],
        gender: json["gender"],
        countryCode: json["countryCode"],
        phoneNumber: json["phoneNumber"],
        profilePic: json["profilePic"],
      );

  Map<String, dynamic> toJson() => {
        "first_name": firstName,
        "last_name": lastName,
        "dob": dob,
        "gender": gender,
        "countryCode": countryCode,
        "phoneNumber": phoneNumber,
        "profilePic": profilePic,
      };
}
