
import 'dart:convert';

UserRelations userRelationsFromJson(String str) =>
    UserRelations.fromJson(json.decode(str));

String userRelationsToJson(UserRelations data) => json.encode(data.toJson());

class UserRelations {
  UserRelations({
    required this.status,
    required this.success,
    required this.message,
    required this.data,
  });

  int status;
  bool success;
  String message;
  List<Relations> data;

  factory UserRelations.fromJson(Map<String, dynamic> json) => UserRelations(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        data: List<Relations>.from(
            json["data"].map((x) => Relations.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Relations {
  Relations({
    required this.id,
    required this.userId,
    required this.name,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
  });

  int id;
  dynamic userId;
  String name;
  int status;
  DateTime createdAt;
  DateTime updatedAt;
  dynamic deletedAt;

  factory Relations.fromJson(Map<String, dynamic> json) => Relations(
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
