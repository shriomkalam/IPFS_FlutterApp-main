import 'dart:convert';

import '../../../../Constant/ConstantDetail.dart';

SocialSignUpResponse socialSignUpResponseFromJson(String str) =>
    SocialSignUpResponse.fromJson(json.decode(str));

String socialSignUpResponseToJson(SocialSignUpResponse data) =>
    json.encode(data.toJson());

class SocialSignUpResponse {
  SocialSignUpResponse({
    required this.status,
    required this.success,
    required this.message,
    required this.data,
  });

  int status;
  bool success;
  String message;
  Data data;

  factory SocialSignUpResponse.fromJson(Map<String, dynamic> json) =>
      SocialSignUpResponse(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": data.toJson(),
      };
}

class Data {
  Data({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.dob,
    required this.gender,
    required this.countryCode,
    required this.phoneNumber,
    required this.email,
    required this.profilePic,
    required this.deviceToken,
    required this.deviceType,
    required this.status,
    required this.accessToken,
    required this.singupType,
    required this.connectEmail,
    required this.childs,
  });

  int id;
  dynamic firstName;
  dynamic lastName;
  dynamic dob;
  dynamic gender;
  dynamic countryCode;
  dynamic phoneNumber;
  dynamic email;
  String profilePic;
  String deviceToken;
  String deviceType;
  dynamic status;
  String accessToken;
  String singupType;
  bool connectEmail;
  List<Child>? childs;

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        firstName: json["first_name"] == null ? null : json["first_name"],
        lastName: json["last_name"] == null ? null : json["last_name"],
        dob: json["dob"],
        gender: json["gender"],
        countryCode: json["countryCode"],
        phoneNumber: json["phoneNumber"] == null ? null : json["phoneNumber"],
        email: json["email"] == null ? null : json["email"],
        profilePic: json["profilePic"],
        deviceToken: json["deviceToken"],
        deviceType: json["deviceType"],
        status: json["status"],
        accessToken: json["accessToken"],
        singupType: json["singup_type"],
        connectEmail: json["connect_email"],
        childs: List<Child>.from(json["childs"].map((x) => Child.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "dob": dob,
        "gender": gender,
        "countryCode": countryCode,
        "phoneNumber": phoneNumber,
        "email": email,
        "profilePic": profilePic,
        "deviceToken": deviceToken,
        "deviceType": deviceType,
        "status": status,
        "accessToken": accessToken,
        "singup_type": singupType,
        "connect_email": connectEmail,
        "childs": List<dynamic>.from(childs?.map((x) => x.toJson()) ?? []),
      };

  void toSharedPreference() {
    Shared.get().then((sharedPreference) {
      if (accessToken.toString().isNotEmpty) {
        sharedPreference.setString("accessToken", accessToken.toString());
      }
      sharedPreference.setString("userId", id.toString());
      sharedPreference.setString("firstName", firstName.toString());

      sharedPreference.setString("lastName", lastName.toString());

      sharedPreference.setString("email", email.toString());

      sharedPreference.setString("MobilecountryCode", countryCode.toString());

      sharedPreference.setString("phoneNumber", phoneNumber.toString());

      sharedPreference.setString("gender", gender.toString());
      sharedPreference.setString("dob", dob.toString());

      sharedPreference.setString("profilePic", profilePic.toString());
    });
  }
}

class Child {
  Child({
    required this.id,
    required this.memberId,
    required this.userId,
    required this.childsId,
    required this.editOption,
    required this.createBy,
    required this.name,
    required this.icon,
    required this.gender,
    required this.qrcode,
    required this.members,
  });

  int id;
  dynamic memberId;
  int userId;
  int childsId;
  bool editOption;
  String createBy;
  String name;
  String icon;
  String gender;
  String qrcode;
  List<Member> members;

  factory Child.fromJson(Map<String, dynamic> json) => Child(
        id: json["id"],
        memberId: json["member_id"],
        userId: json["user_id"],
        childsId: json["childs_id"],
        editOption: json["edit_option"],
        createBy: json["create_by"],
        name: json["name"],
        icon: json["icon"],
        gender: json["gender"],
        qrcode: json["qrcode"],
        members:
            List<Member>.from(json["members"].map((x) => Member.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "member_id": memberId,
        "user_id": userId,
        "childs_id": childsId,
        "edit_option": editOption,
        "create_by": createBy,
        "name": name,
        "icon": icon,
        "gender": gender,
        "qrcode": qrcode,
        "members": List<dynamic>.from(members.map((x) => x.toJson())),
      };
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
