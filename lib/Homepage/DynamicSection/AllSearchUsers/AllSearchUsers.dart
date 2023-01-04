import 'package:meta/meta.dart';
import 'dart:convert';

AllSearchUsers allSearchUsersFromJson(String str) =>
    AllSearchUsers.fromJson(json.decode(str));

String allSearchUsersToJson(AllSearchUsers data) => json.encode(data.toJson());

class AllSearchUsers {
  AllSearchUsers({
    required this.status,
    required this.success,
    required this.message,
    required this.users,
  });

  int status;
  bool success;
  String message;
  List<Users> users;

  factory AllSearchUsers.fromJson(Map<String, dynamic> json) => AllSearchUsers(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        users: List<Users>.from(json["data"].map((x) => Users.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": List<dynamic>.from(users.map((x) => x.toJson())),
      };
}

class Users {
  Users({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.dob,
    required this.gender,
    required this.email,
    required this.profilePic,
    required this.childCount,
  });

  int id;
  String firstName;
  String lastName;
  String dob;
  String gender;
  String email;
  String profilePic;
  int childCount;

  factory Users.fromJson(Map<String, dynamic> json) => Users(
        id: json["id"],
        firstName: json["first_name"] == null ? "Unamed" : json["first_name"],
        lastName: json["last_name"] == null ? "" : json["last_name"],
        dob: json["dob"] == null ? "" : json["dob"].toString(),
        gender: json["gender"] == null ? "" : json["gender"].toString(),
        email: json["email"],
        profilePic: json["profilePic"],
        childCount: json["childCount"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "first_name": firstName == null ? "" : firstName,
        "last_name": lastName == null ? "" : lastName,
        "dob": dob == null ? "" : "${dob.toString()}",
        "gender": gender == null ? "" : gender,
        "email": email,
        "profilePic": profilePic,
        "childCount": childCount,
      };
}
