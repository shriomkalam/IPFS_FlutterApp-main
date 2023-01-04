import 'dart:convert';

UserChildrens userChildrensFromJson(String str) =>
    UserChildrens.fromJson(json.decode(str));

// String userChildrensToJson(UserChildrens data) => json.encode(data.toJson());

class UserChildrens {
  UserChildrens({
    required this.status,
    required this.success,
    required this.message,
    required this.data,
  });

  int status;
  bool success;
  String message;
  List<ChildDetails> data;

  factory UserChildrens.fromJson(Map<String, dynamic> json) => UserChildrens(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        data: List<ChildDetails>.from(
            json["data"].map((x) => ChildDetails.fromJson(x))),
      );

  // Map<String, dynamic> toJson() => {
  //       "status": status,
  //       "success": success,
  //       "message": message,
  //       "data": List<dynamic>.from(data.map((x) => x.toJson())),
  //     };
}

class ChildDetails {
  ChildDetails({
    required this.id,
    required this.member_id,
    required this.user_id,
    required this.isPremium,
    required this.isExpire,
    required this.expireDate,
    required this.childs_id,
    required this.isSort,
    required this.isBirthday,
    required this.edit_option,
    required this.create_by,
    required this.type,
    required this.name,
    required this.dob,
    required this.old_birth_date,
    required this.old_year,
    required this.old_month,
    required this.old_day,
    required this.icon,
    required this.gender,
    required this.qrcode,
    required this.members,
    // required this.members,
    //required this.relations,
  });

  int id;
  dynamic member_id;
  int user_id;

  int childs_id;

  String isPremium;
  String isExpire;
  String expireDate;
  int isSort;
  int isBirthday;
  bool edit_option;
  String create_by;
  String type;
  String name;
  String dob;
  String old_birth_date;
  String old_year;
  String old_month;
  String old_day;
  String icon;
  String gender;
  String qrcode;
  // String qrcode;
  List<Member> members;
  //List<dynamic> relations;

  factory ChildDetails.fromJson(Map<String, dynamic> json) => ChildDetails(
        id: json["id"],
        member_id: json["member_id"],
        user_id: json["user_id"],
        isPremium: json['isPremium'],
        isExpire: json['isExpire'],
        expireDate: json['expireDate'].toString().substring(0, 10),
        childs_id: json["childs_id"],
        isSort: json["isSort"],
        isBirthday: json["isBirthday"],
        edit_option: json["edit_option"],
        create_by: json["create_by"],
        type: json["type"],
        name: json["name"],
        dob: json["dob"],
        old_birth_date: json["old_birth_date"],
        old_year: json["old_year"],
        old_month: json["old_month"],
        old_day: json["old_day"],
        icon: json['icon'],
        gender: json['gender'],
        qrcode: json['qrcode'],
        members:
            List<Member>.from(json["members"].map((x) => Member.fromJson(x))),
        // relations: json["relations"] == null ? null : List<dynamic>.from(json["relations"].map((x) => x)),
      );

  // Map<String, dynamic> toJson() => {
  //       "id": id,
  //       "member_id": memberId,
  //       "user_id": userId,
  //       "childs_id": childsId,
  //       "edit_option": editOption,
  //       "create_by": createBy,
  //       "name": name,
  //       "dob": dob,
  //       "old_year": oldYear,
  //       "old_month": oldMonth,
  //       "icon": icon,
  //       "gender": gender,
  //       "qrcode": qrcode,
  //       "members": List<dynamic>.from(members.map((x) => x.toJson())),
  //       // "relations": relations == null ? null : List<dynamic>.from(relations.map((x) => x)),
  //     };
}

class Member {
  Member({
    required this.id,
    required this.userId,
    required this.name,
    required this.permission,
    required this.group,
  });

  int id;
  dynamic userId;
  String name;

  String permission;
  String group;

  factory Member.fromJson(Map<String, dynamic> json) => Member(
        id: json["id"],
        userId: json["user_id"],
        name: json["name"],
        permission: json["permission"],
        group: json["group"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "name": name,
        "permission": permission,
        "group": group,
      };
}
