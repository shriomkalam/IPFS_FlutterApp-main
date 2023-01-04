// To parse this JSON Albumdata, do
//
//     final singleAlbumDetail = singleAlbumDetailFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

SingleAlbumDetail singleAlbumDetailFromJson(String str) =>
    SingleAlbumDetail.fromJson(json.decode(str));

String singleAlbumDetailToJson(SingleAlbumDetail data) =>
    json.encode(data.toJson());

class SingleAlbumDetail {
  SingleAlbumDetail({
    required this.status,
    required this.success,
    required this.message,
    required this.data,
  });

  int status;
  bool success;
  String message;
  AlbumData data;

  factory SingleAlbumDetail.fromJson(Map<String, dynamic> json) =>
      SingleAlbumDetail(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        data: AlbumData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": data.toJson(),
      };
}

class AlbumData {
  AlbumData({
    required this.id,
    required this.userId,
    required this.postType,
    required this.name,
    required this.userName,
    required this.childId,
    required this.childName,
    required this.relation,
    required this.date,
    required this.childBirthDate,
    required this.oldBirthDate,
    required this.oldDate,
    required this.description,
    required this.editDeleteOption,
    required this.visible,
    required this.like,
    required this.isLike,
    required this.share,
    required this.contentCount,
    required this.commentCount,
  });

  int id;
  int userId;
  String postType;
  dynamic name;
  String userName;
  int childId;
  String childName;
  String relation;
  String date;
  String childBirthDate;
  String oldBirthDate;
  String oldDate;
  dynamic description;
  bool editDeleteOption;
  String visible;
  int like;
  bool isLike;
  String share;
  int contentCount;
  int commentCount;

  factory AlbumData.fromJson(Map<String, dynamic> json) => AlbumData(
        id: json["id"],
        userId: json["user_id"],
        postType: json["post_type"],
        name: json["name"],
        userName: json["user_name"],
        childId: json["child_id"],
        childName: json["child_name"],
        relation: json["relation"],
        date: json["date"],
        childBirthDate: json["child_birth_date"],
        oldBirthDate: json["old_birth_date"],
        oldDate: json["old_date"],
        description: json["description"],
        editDeleteOption: json["edit_delete_option"],
        visible: json["visible"],
        like: json["like"],
        isLike: json["isLike"],
        share: json["share"],
        contentCount: json["content_count"],
        commentCount: json["comment_count"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "post_type": postType,
        "name": name,
        "user_name": userName,
        "child_id": childId,
        "child_name": childName,
        "relation": relation,
        "date": date,
        "child_birth_date": childBirthDate,
        "old_birth_date": oldBirthDate,
        "old_date": oldDate,
        "description": description,
        "edit_delete_option": editDeleteOption,
        "visible": visible,
        "like": like,
        "isLike": isLike,
        "share": share,
        "content_count": contentCount,
        "comment_count": commentCount,
      };
}
