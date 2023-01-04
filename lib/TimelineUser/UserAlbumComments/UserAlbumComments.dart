// To parse this JSON data, do
//
//     final userAlbumComments = userAlbumCommentsFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

UserAlbumComments userAlbumCommentsFromJson(String str) =>
    UserAlbumComments.fromJson(json.decode(str));

String userAlbumCommentsToJson(UserAlbumComments data) =>
    json.encode(data.toJson());

class UserAlbumComments {
  UserAlbumComments({
    required this.status,
    required this.success,
    required this.message,
    required this.albumComments,
  });

  int status;
  bool success;
  String message;
  List<AlbumComments>? albumComments;

  factory UserAlbumComments.fromJson(Map<String, dynamic> json) =>
      UserAlbumComments(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        albumComments: List<AlbumComments>.from(
            json["data"].map((x) => AlbumComments.fromJson(x)) ?? []),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": List<dynamic>.from(albumComments?.map((x) => x.toJson()) ?? []),
      };
}

class AlbumComments {
  AlbumComments({
    required this.id,
    required this.userId,
    required this.comment,
    required this.userName,
    required this.isDelete,
    required this.isEdit,
    required this.date,
    required this.chlildComments,
  });

  int id;
  int userId;
  String comment;
  String userName;
  bool isDelete;
  bool isEdit;
  String date;
  List<ChlildComment>? chlildComments;

  factory AlbumComments.fromJson(Map<String, dynamic> json) => AlbumComments(
        id: json["id"],
        userId: json["user_id"],
        comment: json["comment"],
        userName: json["user_name"],
        isDelete: json["isDelete"],
        isEdit: json["isEdit"],
        date: json["date"],
        chlildComments: List<ChlildComment>.from(
            json["chlildComments"].map((x) => ChlildComment.fromJson(x)) ?? []),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "comment": comment,
        "user_name": userName,
        "isDelete": isDelete,
        "isEdit": isEdit,
        "date": date,
        "chlildComments":
            List<dynamic>.from(chlildComments?.map((x) => x.toJson()) ?? []),
      };
}

class ChlildComment {
  ChlildComment({
    required this.id,
    required this.userId,
    required this.comment,
    required this.userName,
    required this.isDelete,
    required this.isEdit,
    required this.date,
  });

  int id;
  int userId;
  String comment;
  String userName;
  bool isDelete;
  bool isEdit;
  String date;

  factory ChlildComment.fromJson(Map<String, dynamic> json) => ChlildComment(
        id: json["id"],
        userId: json["user_id"],
        comment: json["comment"],
        userName: json["user_name"],
        isDelete: json["isDelete"],
        isEdit: json["isEdit"],
        date: json["date"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "comment": comment,
        "user_name": userName,
        "isDelete": isDelete,
        "isEdit": isEdit,
        "date": date,
      };
}
