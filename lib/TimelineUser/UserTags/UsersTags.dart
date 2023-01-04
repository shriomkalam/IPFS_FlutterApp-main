// To parse this JSON data, do
//
//     final usersTags = usersTagsFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

UsersTags usersTagsFromJson(String str) => UsersTags.fromJson(json.decode(str));

// String usersTagsToJson(UsersTags data) => json.encode(data.toJson());

class UsersTags {
  UsersTags({
    required this.status,
    required this.success,
    required this.message,
    this.data,
  });

  int status;
  bool success;
  String message;
  List<USerTagsAlbum>? data;

  factory UsersTags.fromJson(Map<String, dynamic> json) => UsersTags(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        data: List<USerTagsAlbum>.from(
            json["data"].map((x) => USerTagsAlbum.fromJson(x))),
      );

  // Map<String, dynamic> toJson() => {
  //     "status": status,
  //     "success": success,
  //     "message": message,
  //     "data": List<dynamic>.from(data.map((x) => x.toJson())),
  // };
}

class USerTagsAlbum {
  USerTagsAlbum({
    required this.id,
    required this.userId,
    required this.name,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
  });

  int id;
  int userId;
  String name;
  int status;
  DateTime createdAt;
  DateTime updatedAt;
  dynamic deletedAt;

  factory USerTagsAlbum.fromJson(Map<String, dynamic> json) => USerTagsAlbum(
        id: json["id"],
        userId: json["user_id"],
        name: json["name"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "name": name,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "deleted_at": deletedAt,
      };
}
