// To parse this JSON data, do
//
//     final updateUserProfile = updateUserProfileFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

UpdateChildProfile updateUserProfileFromJson(String str) =>
    UpdateChildProfile.fromJson(json.decode(str));

String updateUserProfileToJson(UpdateChildProfile data) =>
    json.encode(data.toJson());

class UpdateChildProfile {
  UpdateChildProfile({
    required this.name,
    required this.dob,
    required this.gender,
    required this.profilePic,
  });

  String name;
  String dob;
  String gender;
  String profilePic;

  factory UpdateChildProfile.fromJson(Map<String, dynamic> json) =>
      UpdateChildProfile(
        name: json["name"],
        dob: json["dob"],
        gender: json["gender"],
        profilePic: json["profilePic"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "dob": dob,
        "gender": gender,
        "icon": profilePic,
      };
}
