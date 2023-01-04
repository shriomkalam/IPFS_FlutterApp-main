// To parse this JSON data, do
//
//     final userProfile = userProfileFromJson(jsonString);

import 'dart:convert';

UserProfileResponse userProfileFromJson(String str) =>
    UserProfileResponse.fromJson(json.decode(str));

String userProfileToJson(UserProfileResponse data) =>
    json.encode(data.toJson());

class UserProfileResponse {
  UserProfileResponse({
    required this.status,
    required this.success,
    required this.message,
    required this.userProfileDetail,
  });

  int status;
  bool success;
  String message;
  UserProfileDetail userProfileDetail;

  factory UserProfileResponse.fromJson(Map<String, dynamic> json) =>
      UserProfileResponse(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        userProfileDetail: UserProfileDetail.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": userProfileDetail.toJson(),
      };
}

class UserProfileDetail {
  UserProfileDetail({
    required this.id,
    required this.firstName,
    this.lastName,
    required this.isExpire,
    this.dob,
    required this.typeOfLogin,
    this.gender,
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
    this.childs,
  });

  int id;
  String firstName;
  dynamic lastName;
  String isExpire;
  dynamic dob;
  String typeOfLogin;
  dynamic gender;
  String countryCode;
  String phoneNumber;
  String email;
  String profilePic;
  String deviceToken;
  String deviceType;
  int status;
  String accessToken;
  String singupType;
  bool connectEmail;
  List<Child>? childs;

  factory UserProfileDetail.fromJson(Map<String, dynamic> json) =>
      UserProfileDetail(
        id: json["id"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        isExpire: json["isExpire"],
        dob: json["dob"],
        typeOfLogin: json["type_of_login"],
        gender: json["gender"],
        countryCode: json["countryCode"],
        phoneNumber: json["phoneNumber"],
        email: json["email"],
        profilePic: json["profilePic"],
        deviceToken: json["deviceToken"],
        deviceType: json["deviceType"],
        status: json["status"],
        accessToken: json["accessToken"],
        singupType: json["singup_type"],
        connectEmail: json["connect_email"],
        childs: json["childs"] == null
            ? null
            : List<Child>.from(json["childs"].map((x) => Child.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "isExpire": isExpire,
        "dob": dob,
        "type_of_login": typeOfLogin,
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
      };
}

class Child {
  Child({
    required this.id,
  });

  int id;

  factory Child.fromJson(Map<String, dynamic> json) => Child(
        id: json["id"] == null ? null : json["id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id == null ? null : id,
      };
}
