// To parse this JSON data, do
//
//     final userChildAlbumContent = userChildAlbumContentFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

UserChildAlbumContent userChildAlbumContentFromJson(String str) =>
    UserChildAlbumContent.fromJson(json.decode(str));

String userChildAlbumContentToJson(UserChildAlbumContent data) =>
    json.encode(data.toJson());

class UserChildAlbumContent {
  UserChildAlbumContent({
    required this.status,
    required this.success,
    required this.message,
    required this.data,
  });

  int status;
  bool success;
  String message;
  List<Datum> data;

  factory UserChildAlbumContent.fromJson(Map<String, dynamic> json) =>
      UserChildAlbumContent(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  Datum({
    required this.id,
    required this.userId,
    required this.albumId,
    required this.childId,
    required this.contentType,
    required this.video_type,
    required this.name,
    required this.cid,
    required this.url,
    required this.ipfsUrl,
    required this.thumbUrl,
    required this.ipfsThumbUrl,
    required this.duration,
    required this.date,
    required this.oldDate,
    required this.childBirthDate,
    required this.oldBirthDate,
    required this.description,
    required this.editDeleteOption,
    required this.visible,
    required this.like,
    required this.isLike,
    required this.isFavourite,
    required this.share,
    required this.tags,
    required this.commentCount,
    required this.comments,
  });

  int id;
  int userId;
  int albumId;
  int childId;
  String contentType;
  dynamic video_type;
  dynamic name;
  dynamic cid;
  dynamic url;
  dynamic ipfsUrl;
  dynamic thumbUrl;
  dynamic ipfsThumbUrl;
  dynamic duration;
  String date;
  String oldDate;
  String childBirthDate;
  String oldBirthDate;
  dynamic description;
  bool editDeleteOption;
  String visible;
  int like;
  bool isLike;
  bool isFavourite;
  String share;
  List<dynamic> tags;
  int commentCount;
  List<ParticularAlbumComment>? comments;

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        userId: json["user_id"],
        albumId: json["album_id"],
        childId: json["child_id"],
        contentType: json["content_type"],
        video_type: json["video_type"] == null ? null : json["video_type"],
        name: json["name"],
        cid: json["cid"],
        url: json["url"],
        ipfsUrl: json["ipfs_url"],
        thumbUrl: json["thumb_url"].toString(),
        ipfsThumbUrl: json["ipfs_thumb_url"],
        duration: json["duration"],
        date: json["date"],
        oldDate: json["old_date"],
        childBirthDate: json["child_birth_date"],
        oldBirthDate: json["old_birth_date"],
        description: json["description"],
        editDeleteOption: json["edit_delete_option"],
        visible: json["visible"],
        like: json["like"],
        isLike: json["isLike"],
        isFavourite: json["isFavourite"],
        share: json["share"],
        tags: List<dynamic>.from(json["tags"].map((x) => x)),
        commentCount: json["comment_count"],
        comments: List<ParticularAlbumComment>.from(
            json["comments"].map((x) => ParticularAlbumComment.fromJson(x)) ??
                []),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "album_id": albumId,
        "content_type": contentType,
        "name": name,
        "cid": cid,
        "url": url,
        "ipfs_url": ipfsUrl,
        "date": date,
        "old_date": oldDate,
        "child_birth_date": childBirthDate,
        "old_birth_date": oldBirthDate,
        "description": description,
        "edit_delete_option": editDeleteOption,
        "visible": visible,
        "like": like,
        "share": share,
        "tags": List<dynamic>.from(tags.map((x) => x)),
        "comment_count": commentCount,
        "comments": List<dynamic>.from(comments?.map((x) => x) ?? []),
      };
}

class UserChildAlbumParticularContent {
  UserChildAlbumParticularContent({
    required this.status,
    required this.success,
    required this.message,
    required this.data,
  });

  int status;
  bool success;
  String message;
  List<ParticularAlbumComment>? data;

  factory UserChildAlbumParticularContent.fromJson(Map<String, dynamic> json) =>
      UserChildAlbumParticularContent(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        data: List<ParticularAlbumComment>.from(
            json["data"].map((x) => ParticularAlbumComment.fromJson(x)) ?? []),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": List<dynamic>.from(data?.map((x) => x.toJson()) ?? []),
      };
}

class ParticularAlbumComment {
  ParticularAlbumComment({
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
  List<ChlildParticularCommentReply>? chlildComments;

  factory ParticularAlbumComment.fromJson(Map<String, dynamic> json) =>
      ParticularAlbumComment(
        id: json["id"],
        userId: json["user_id"],
        comment: json["comment"],
        userName: json["user_name"],
        isDelete: json["isDelete"],
        isEdit: json["isEdit"],
        date: json["date"],
        chlildComments: List<ChlildParticularCommentReply>.from(
            json["chlildComments"]
                    .map((x) => ChlildParticularCommentReply.fromJson(x)) ??
                []),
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

class ChlildParticularCommentReply {
  ChlildParticularCommentReply({
    required this.id,
    required this.userId,
    required this.comment,
    required this.userName,
    required this.isDelete,
    required this.isEdit,
    required this.date,
    //  required this.chlildComments,
  });

  int id;
  int userId;
  String comment;
  String userName;
  bool isDelete;
  bool isEdit;
  String date;
  // List<dynamic> chlildComments;

  factory ChlildParticularCommentReply.fromJson(Map<String, dynamic> json) =>
      ChlildParticularCommentReply(
        id: json["id"],
        userId: json["user_id"],
        comment: json["comment"],
        userName: json["user_name"],
        isDelete: json["isDelete"],
        isEdit: json["isEdit"],
        date: json["date"],

        /// chlildComments: List<dynamic>.from(json["chlildComments"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "comment": comment,
        "user_name": userName,
        "isDelete": isDelete,
        "isEdit": isEdit,
        "date": date,
        // "chlildComments": List<dynamic>.from(chlildComments.map((x) => x)),
      };
}


/*

   Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Chip(
                                      backgroundColor: Colors.black26,
                                      labelPadding: EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 0),
                                      // padding: EdgeInsets
                                      //     .symmetric(
                                      //         horizontal: 3,
                                      //         vertical: 0),

                                      label: Text(
                                        "${content_count.toString()}",
                                        style: TextStyle(
                                            fontSize: 22,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600),
                                      )))
                            ],
                          )

*/