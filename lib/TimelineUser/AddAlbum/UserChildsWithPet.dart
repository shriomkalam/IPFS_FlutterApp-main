// To parse this JSON data, do
//
//     final userChildrensWithPet = userChildrensWithPetFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

UserChildrensWithPet userChildrensWithPetFromJson(String str) =>
    UserChildrensWithPet.fromJson(json.decode(str));

String userChildrensWithPetToJson(UserChildrensWithPet data) =>
    json.encode(data.toJson());

class UserChildrensWithPet {
  UserChildrensWithPet({
    required this.status,
    required this.success,
    required this.message,
    required this.petWithChilds,
  });

  int status;
  bool success;
  String message;
  List<PetWithChilds> petWithChilds;

  factory UserChildrensWithPet.fromJson(Map<String, dynamic> json) =>
      UserChildrensWithPet(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        petWithChilds: List<PetWithChilds>.from(
            json["data"].map((x) => PetWithChilds.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": List<dynamic>.from(petWithChilds.map((x) => x.toJson())),
      };
}

class PetWithChilds {
  PetWithChilds({
    required this.id,
    required this.name,
    required this.type,
  });

  int id;
  String name;
  String type;

  factory PetWithChilds.fromJson(Map<String, dynamic> json) => PetWithChilds(
        id: json["id"],
        name: json["name"],
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "type": type,
      };
}
