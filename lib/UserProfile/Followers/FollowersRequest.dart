// To parse this JSON data, do
//
//     final followerRequest = followerRequestFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

FollowerRequest followerRequestFromJson(String str) =>
    FollowerRequest.fromJson(json.decode(str));

String followerRequestToJson(FollowerRequest data) =>
    json.encode(data.toJson());

class FollowerRequest {
  FollowerRequest({
    required this.status,
    required this.success,
    required this.message,
    required this.userRequest,
  });

  int status;
  bool success;
  String message;
  List<UserRequest> userRequest;

  factory FollowerRequest.fromJson(Map<String, dynamic> json) =>
      FollowerRequest(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        userRequest: List<UserRequest>.from(
            json["data"].map((x) => UserRequest.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": List<dynamic>.from(userRequest.map((x) => x.toJson())),
      };
}

class UserRequest {
  UserRequest({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userProfilePic,
    required this.toUserId,
    required this.toUserName,
    required this.toUserProfilePic,
    required this.requestType,
    required this.childRequest,
  });

  int id;
  int userId;
  String userName;
  String userProfilePic;
  int toUserId;
  String toUserName;
  String toUserProfilePic;
  String requestType;
  List<ChildRequest>? childRequest;

  factory UserRequest.fromJson(Map<String, dynamic> json) => UserRequest(
        id: json["id"],
        userId: json["user_id"],
        userName: json["user_name"],
        userProfilePic: json["user_profilePic"],
        toUserId: json["to_user_id"],
        toUserName: json["to_user_name"],
        toUserProfilePic: json["to_user_profilePic"],
        requestType: json["requestType"],
        childRequest: List<ChildRequest>.from(
            json["child"].map((x) => ChildRequest.fromJson(x)) ?? []),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "user_name": userName,
        "user_profilePic": userProfilePic,
        "to_user_id": toUserId,
        "to_user_name": toUserName,
        "to_user_profilePic": toUserProfilePic,
        "requestType": requestType,
        "child": List<dynamic>.from(childRequest?.map((x) => x.toJson()) ?? []),
      };
}

class ChildRequest {
  ChildRequest({
    required this.id,
    required this.childId,
    required this.requestId,
    required this.childName,
    required this.dob,
    required this.icon,
    required this.oldBirthDate,
  });

  int id;
  int childId;
  int requestId;
  String childName;
  String dob;
  String icon;
  String oldBirthDate;

  factory ChildRequest.fromJson(Map<String, dynamic> json) => ChildRequest(
        id: json["id"],
        childId: json["child_id"],
        requestId: json["request_id"],
        childName: json["child_name"],
        dob: json["dob"],
        icon: json["icon"],
        oldBirthDate: json["old_birth_date"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "child_id": childId,
        "request_id": requestId,
        "child_name": childName,
        "dob": dob,
        "old_birth_date": oldBirthDate,
      };
}
