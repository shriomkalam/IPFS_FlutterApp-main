// To parse this JSON data, do
//
//     final childLetters = childLettersFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

ChildLetters childLettersFromJson(String str) =>
    ChildLetters.fromJson(json.decode(str));

String childLettersToJson(ChildLetters data) => json.encode(data.toJson());

class ChildLetters {
  ChildLetters({
    required this.status,
    required this.success,
    required this.message,
    required this.childLetterDetail,
  });

  int status;
  bool success;
  String message;
  List<ChildLetterDetail> childLetterDetail;

  factory ChildLetters.fromJson(Map<String, dynamic> json) => ChildLetters(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        childLetterDetail: List<ChildLetterDetail>.from(
            json["data"].map((x) => ChildLetterDetail.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": List<dynamic>.from(childLetterDetail.map((x) => x.toJson())),
      };
}

class ChildLetterDetail {
  ChildLetterDetail({
    required this.id,
    required this.userId,
    required this.userName,
    required this.childName,
    required this.child_icon,
    required this.relation,
    required this.sendDate,
    required this.deliveryDate,
    required this.day,
    required this.description,
    required this.saveDraft,
    required this.isEdit,
    required this.isDelete,
    required this.contents,
  });

  int id;
  int userId;
  String userName;
  String childName;
  String child_icon;
  String relation;
  String sendDate;
  String deliveryDate;
  String day;
  dynamic description;
  String saveDraft;
  bool isEdit;
  bool isDelete;
  List<ContentData> contents;

  factory ChildLetterDetail.fromJson(Map<String, dynamic> json) =>
      ChildLetterDetail(
        id: json["id"],
        userId: json["user_id"],
        userName: json["user_name"],
        childName: json["child_name"],
        child_icon: json["child_icon"],
        relation: json["relation"],
        sendDate: json["send_date"],
        deliveryDate: json["delivery_date"],
        day: json["day"],
        description: json["description"],
        saveDraft: json["save_draft"],
        isEdit: json["isEdit"],
        isDelete: json["isDelete"],
        contents: List<ContentData>.from(
            json["contents"].map((x) => ContentData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "user_name": userName,
        "child_name": childName,
        "relation": relation,
        "send_date": sendDate,
        "delivery_date": deliveryDate,
        "day": day,
        "description": description,
        "save_draft": saveDraft,
        "isEdit": isEdit,
        "isDelete": isDelete,
        "contents": List<dynamic>.from(contents.map((x) => x.toJson())),
      };
}

class ContentData {
  ContentData({
    required this.id,
    required this.userId,
    required this.childId,
    required this.letterId,
    required this.contentType,
    required this.name,
    required this.cid,
    required this.url,
    required this.ipfsUrl,
    required this.thumbUrl,
    required this.ipfsThumbUrl,
    required this.duration,
    required this.description,
  });

  int id;
  int userId;
  int childId;
  int letterId;
  String contentType;
  dynamic name;
  dynamic cid;
  dynamic url;
  dynamic ipfsUrl;
  dynamic thumbUrl;
  dynamic ipfsThumbUrl;
  dynamic duration;
  dynamic description;

  factory ContentData.fromJson(Map<String, dynamic> json) => ContentData(
        id: json["id"],
        userId: json["user_id"],
        childId: json["child_id"],
        letterId: json["letter_id"],
        contentType: json["content_type"],
        name: json["name"],
        cid: json["cid"],
        url: json["url"],
        ipfsUrl: json["ipfs_url"],
        thumbUrl: json["thumb_url"],
        ipfsThumbUrl: json["ipfs_thumb_url"],
        duration: json["duration"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "child_id": childId,
        "letter_id": letterId,
        "content_type": contentType,
        "name": name,
        "cid": cid,
        "url": url,
        "ipfs_url": ipfsUrl,
        "thumb_url": thumbUrl,
        "ipfs_thumb_url": ipfsThumbUrl,
        "duration": duration,
        "description": description,
      };
}
