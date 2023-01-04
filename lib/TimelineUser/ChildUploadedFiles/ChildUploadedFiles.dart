// To parse this JSON data, do
//
//     final childUploadedFiles = childUploadedFilesFromJson(jsonString);

import 'dart:convert';

ChildUploadedFiles childUploadedFilesFromJson(String str) =>
    ChildUploadedFiles.fromJson(json.decode(str));

String childUploadedFilesToJson(ChildUploadedFiles data) =>
    json.encode(data.toJson());

class ChildUploadedFiles {
  ChildUploadedFiles({
    required this.status,
    required this.success,
    required this.message,
    required this.childsProfiles,
  });

  int status;
  bool success;
  String message;
  List<ChildsProfiles> childsProfiles;

  factory ChildUploadedFiles.fromJson(Map<String, dynamic> json) =>
      ChildUploadedFiles(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        childsProfiles: List<ChildsProfiles>.from(
            json["data"].map((x) => ChildsProfiles.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": List<dynamic>.from(childsProfiles.map((x) => x.toJson())),
      };
}

class ChildsProfiles {
  ChildsProfiles({
    required this.icon,
    required this.contentId,
  });

  String icon;
  String? contentId;

  factory ChildsProfiles.fromJson(Map<String, dynamic> json) => ChildsProfiles(
        icon: json["icon"],
        contentId: json["contentId"] == null ? null : json["contentId"],
      );

  Map<String, dynamic> toJson() => {
        "icon": icon,
        "contentId": contentId,
      };
}
