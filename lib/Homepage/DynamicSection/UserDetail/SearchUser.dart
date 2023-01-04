// To parse this JSON data, do
//
//     final searchUser = searchUserFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

SearchUser searchUserFromJson(String str) =>
    SearchUser.fromJson(json.decode(str));

String searchUserToJson(SearchUser data) => json.encode(data.toJson());

class SearchUser {
  SearchUser({
    required this.status,
    required this.success,
    required this.message,
    required this.searchUser,
  });

  int status;
  bool success;
  String message;
  SearchUserDetail searchUser;

  factory SearchUser.fromJson(Map<String, dynamic> json) => SearchUser(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        searchUser: SearchUserDetail.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": searchUser.toJson(),
      };
}

class SearchUserDetail {
  SearchUserDetail({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.dob,
    required this.gender,
    required this.email,
    required this.profilePic,
    required this.childCount,
    required this.child,
  });

  int id;
  String firstName;
  String lastName;
  String dob;
  String gender;
  String email;
  String profilePic;
  int childCount;
  List<Child>? child;

  factory SearchUserDetail.fromJson(Map<String, dynamic> json) =>
      SearchUserDetail(
        id: json["id"],
        firstName: json["first_name"] == null ? "Unamed" : json["first_name"],
        lastName: json["last_name"] == null ? "" : json["last_name"],
        dob: json["dob"] == null ? "" : json["dob"].toString(),
        gender: json["gender"] == null ? "" : json["gender"].toString(),
        email: json["email"],
        profilePic: json["profilePic"],
        childCount: json["childCount"],
        child:
            List<Child>.from(json["child"].map((x) => Child.fromJson(x)) ?? []),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "dob": "${dob.toString()}",
        "gender": gender,
        "email": email,
        "profilePic": profilePic,
        "childCount": childCount,
        "child": List<dynamic>.from(child?.map((x) => x.toJson()) ?? []),
      };
}

class Child {
  Child({
    required this.id,
    required this.userId,
    required this.isPremium,
    required this.isExpire,
    required this.expireDate,
    required this.childsId,
    required this.createBy,
    required this.isAdded,
    required this.isSend,
    required this.type,
    required this.name,
    required this.permission,
    required this.dob,
    required this.oldBirthDate,
    required this.icon,
    required this.gender,
    required this.qrcode,
  });

  int id;
  int userId;
  int childsId;
  String isPremium;
  String isExpire;
  String expireDate;
  String createBy;
  bool isAdded;
  bool isSend;
  String type;
  String name;
  String permission;
  String dob;
  String oldBirthDate;
  String icon;
  String gender;
  String qrcode;

  factory Child.fromJson(Map<String, dynamic> json) => Child(
        id: json["id"],
        userId: json["user_id"],
        childsId: json["childs_id"],
        isPremium: json['isPremium'],
        isExpire: json['isExpire'],
        expireDate: json['expireDate'].toString().substring(0, 10),
        createBy: json["create_by"],
        isAdded: json["isAdded"],
        isSend: json['isSend'],
        type: json["type"],
        name: json["name"],
        permission: json["permission"],
        dob: json["dob"],
        oldBirthDate: json["old_birth_date"],
        icon: json["icon"],
        gender: json["gender"],
        qrcode: json["qrcode"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "childs_id": childsId,
        "create_by": createBy,
        "isAdded": isAdded,
        "type": type,
        "name": name,
        "permission": permission,
        "dob": dob,
        "old_birth_date": oldBirthDate,
        "icon": icon,
        "gender": gender,
        "qrcode": qrcode,
      };
}
