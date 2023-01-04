// To parse this JSON data, do
//
//     final childProfileDetail = childProfileDetailFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

ChildProfileDetail childProfileDetailFromJson(String str) =>
    ChildProfileDetail.fromJson(json.decode(str));

String childProfileDetailToJson(ChildProfileDetail data) =>
    json.encode(data.toJson());

class ChildProfileDetail {
  ChildProfileDetail({
    required this.status,
    required this.success,
    required this.message,
    required this.childProfile,
  });

  int status;
  bool success;
  String message;
  ChildProfile childProfile;

  factory ChildProfileDetail.fromJson(Map<String, dynamic> json) =>
      ChildProfileDetail(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        childProfile: ChildProfile.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": childProfile.toJson(),
      };
}

class ChildProfile {
  ChildProfile({
    required this.id,
    required this.userId,
    required this.childsId,
    required this.isPremium,
    required this.isExpire,
    required this.expireDate,
    required this.editOption,
    required this.createBy,
    required this.name,
    required this.type,
    required this.permission,
    required this.dob,
    required this.oldBirthDate,
    required this.oldYear,
    required this.oldMonth,
    required this.oldDay,
    required this.icon,
    required this.gender,
    required this.qrcode,
    required this.members,
    required this.relations,
    required this.customeGroup,
  });
//"isPremium":"free","isExpire":"deactive","expireDate":"2022-11-04","isSort":1,"isBirthday":1,
  int id;
  int userId;
  int childsId;

  String isPremium;
  String isExpire;
  String expireDate;

  bool editOption;
  String createBy;
  String type;
  String name;

  String permission;
  String dob;
  String oldBirthDate;
  String oldYear;
  String oldMonth;
  String oldDay;
  String icon;
  String gender;
  String qrcode;
  List<Member> members;
  List<Relation> relations;
  List<CustomeGroup>? customeGroup;
  factory ChildProfile.fromJson(Map<String, dynamic> json) => ChildProfile(
        id: json["id"],
        userId: json["user_id"],
        childsId: json["childs_id"],
        isPremium: json['isPremium'],
        isExpire: json['isExpire'],
        expireDate: json['expireDate'].toString().substring(0, 10),
        editOption: json["edit_option"],
        createBy: json["create_by"],
        type: json["type"],
        name: json["name"],
        permission: json["permission"],
        dob: json["dob"],
        oldBirthDate: json["old_birth_date"],
        oldYear: json["old_year"],
        oldMonth: json["old_month"],
        oldDay: json["old_day"],
        icon: json["icon"],
        gender: json["gender"],
        qrcode: json["qrcode"],
        members:
            List<Member>.from(json["members"].map((x) => Member.fromJson(x))),
        relations: List<Relation>.from(
            json["relations"].map((x) => Relation.fromJson(x))),
        customeGroup: List<CustomeGroup>.from(
            json["customeGroup"].map((x) => CustomeGroup.fromJson(x)) ?? []),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "childs_id": childsId,
        "edit_option": editOption,
        "create_by": createBy,
        "name": name,
        "dob": dob,
        "old_birth_date": oldBirthDate,
        "old_year": oldYear,
        "old_month": oldMonth,
        "old_day": oldDay,
        "icon": icon,
        "gender": gender,
        "qrcode": qrcode,
        "members": List<dynamic>.from(members.map((x) => x.toJson())),
        "relations": List<dynamic>.from(relations.map((x) => x.toJson())),
        "customeGroup":
            List<dynamic>.from(customeGroup?.map((x) => x.toJson()) ?? []),
      };
}

class CustomeGroup {
  CustomeGroup({
    required this.id,
    required this.createBy,
    required this.childId,
    required this.name,
    required this.groupMember,
  });

  int id;
  int createBy;
  int childId;
  String name;
  List<Member> groupMember;

  factory CustomeGroup.fromJson(Map<String, dynamic> json) => CustomeGroup(
        id: json["id"],
        createBy: json["create_by"],
        childId: json["child_id"],
        name: json["name"],
        groupMember: List<Member>.from(
            json["group_member"].map((x) => Member.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "create_by": createBy,
        "child_id": childId,
        "name": name,
        "group_member": List<dynamic>.from(groupMember.map((x) => x.toJson())),
      };
}

class Member {
  Member({
    required this.id,
    required this.memberId,
    required this.name,
    required this.relation,
    required this.permission,
    required this.group,
  });

  int id;
  int memberId;
  String name;
  dynamic relation;
  String permission;
  String group;

  factory Member.fromJson(Map<String, dynamic> json) => Member(
        id: json["id"],
        memberId: json["member_id"],
        name: json["name"],
        relation: json["relation"],
        permission: json["permission"],
        group: json["group"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "member_id": memberId,
        "name": name,
        "relation": relation,
        "permission": permission,
        "group": group,
      };
}

class Relation {
  Relation({
    required this.id,
    required this.name,
  });

  int id;
  String name;

  factory Relation.fromJson(Map<String, dynamic> json) => Relation(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}
