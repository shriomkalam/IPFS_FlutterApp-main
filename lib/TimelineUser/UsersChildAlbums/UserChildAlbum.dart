import 'package:meta/meta.dart';
import 'dart:convert';

UsersChildAlbums usersChildAlbumsFromJson(String str) =>
    UsersChildAlbums.fromJson(json.decode(str));

class UsersChildAlbums {
  UsersChildAlbums({
    required this.status,
    required this.success,
    required this.message,
    required this.data,
    required this.sildeContent,
  });

  int status;
  bool success;
  String message;
  List<AlbumDetail>? data;
  List<SildeContent>? sildeContent;
  factory UsersChildAlbums.fromJson(Map<String, dynamic> json) =>
      UsersChildAlbums(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        data: List<AlbumDetail>.from(
          json["data"].map((x) => AlbumDetail.fromJson(x)) ?? [],
        ),
        sildeContent: json["sildeContent"] == null
            ? null
            : List<SildeContent>.from(
                json["sildeContent"].map((x) => SildeContent.fromJson(x)) ??
                    []),
      );
}

class AlbumDetail {
  AlbumDetail({
    required this.id,
    required this.userId,
    required this.postType,
    required this.name,
    required this.userName,
    required this.child_id,
    required this.childName,
    required this.icon,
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
    required this.isFavourite,
    required this.share,
    required this.content_count,
    required this.commentCount,
    required this.tags,
    required this.contentsDetail,
    required this.comments,
  });

  int id;
  int userId;
  String postType;
  dynamic name;
  String userName;
  String childName;
  String icon;
  int child_id;
  String relation;
  String date;
  String childBirthDate;
  String oldBirthDate;
  String oldDate;
  var description;
  bool editDeleteOption;
  String visible;
  bool isLike;
  bool isFavourite;
  int like;
  String share;
  int commentCount;
  dynamic content_count;
  List<Tag>? tags;
  List<Content>? contentsDetail;
  List<dynamic>? comments;

  factory AlbumDetail.fromJson(Map<String, dynamic> json) => AlbumDetail(
        id: json["id"],
        userId: json["user_id"],
        postType: json["post_type"],
        name: json["name"],
        userName: json["user_name"],
        childName: json["child_name"],
        icon: json['icon'],
        child_id: json['child_id'],
        relation: json["relation"],
        date: json["date"],
        childBirthDate: json["child_birth_date"],
        oldBirthDate: json["old_birth_date"],
        oldDate: json["old_date"],
        description: json["description"],
        editDeleteOption: json["edit_delete_option"],
        visible: json["visible"],
        like: json["like"],
        isFavourite: json["isFavourite"],
        isLike: json["isLike"],
        share: json["share"],
        content_count: json['content_count'],
        commentCount: json["comment_count"],
        tags: List<Tag>.from(json["tags"]?.map((x) => Tag.fromJson(x)) ?? []),
        contentsDetail: List<Content>.from(
            json["contents"]?.map((x) => Content.fromJson(x)) ?? []),
        comments: List<dynamic>.from(json["comments"]?.map((x) => x) ?? []),
      );
}

class Content {
  Content({
    required this.id,
    required this.userId,
    required this.albumId,
    required this.contentType,
    required this.name,
    required this.cid,
    required this.url,
    required this.ipfsUrl,
    required this.thumb_url,
    required this.ipfs_thumb_url,
    required this.duration,
    required this.date,
    required this.oldDate,
    required this.childBirthDate,
    required this.oldBirthDate,
    required this.description,
    required this.editDeleteOption,
    required this.visible,
    required this.like,
    required this.share,
    required this.tags,
    required this.commentCount,
    required this.comments,
  });

  int id;
  int userId;
  int albumId;
  String contentType;
  dynamic name;
  dynamic cid;
  dynamic url;
  dynamic ipfsUrl;

  dynamic thumb_url;
  dynamic ipfs_thumb_url;
  dynamic duration;

  String date;
  String oldDate;
  String childBirthDate;
  String oldBirthDate;
  var description;
  bool editDeleteOption;
  String visible;
  int like;
  String share;
  List<Tag>? tags;
  int commentCount;
  List<dynamic>? comments;

  factory Content.fromJson(Map<String, dynamic> json) => Content(
        id: json["id"],
        userId: json["user_id"],
        albumId: json["album_id"],
        contentType: json["content_type"],
        name: json["name"],
        cid: json["cid"],
        url: json["url"],
        ipfsUrl: json["ipfs_url"],
        thumb_url: json['thumb_url'].toString(),
        ipfs_thumb_url: json['ipfs_thumb_url'].toString(),
        duration: json['duration'].toString(),
        date: json["date"],
        oldDate: json["old_date"],
        childBirthDate: json["child_birth_date"],
        oldBirthDate: json["old_birth_date"],
        description: json["description"],
        editDeleteOption: json["edit_delete_option"],
        visible: json["visible"],
        like: json["like"],
        share: json["share"],
        tags: List<Tag>.from(json["tags"].map((x) => Tag.fromJson(x)) ?? []),
        commentCount: json["comment_count"],
        comments: List<dynamic>.from(json["comments"].map((x) => x) ?? []),
      );
}

class Tag {
  Tag({
    required this.id,
    required this.tagsId,
    required this.name,
  });

  int id;
  int tagsId;
  String name;

  factory Tag.fromJson(Map<String, dynamic> json) => Tag(
        id: json["id"],
        tagsId: json["tags_id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "tags_id": tagsId,
        "name": name,
      };
}

class SildeContent {
  SildeContent({
    required this.childId,
    required this.icon,
    required this.name,
    required this.oldBirthDate,
    required this.agoDate,
    required this.creationdate,
    required this.content,
  });

  int childId;
  String icon;
  String name;
  String oldBirthDate;
  String agoDate;
  String creationdate;

  List<String> content;

  factory SildeContent.fromJson(Map<String, dynamic> json) => SildeContent(
        childId: json["child_id"],
        icon: json["icon"],
        name: json["name"],
        oldBirthDate: json["old_birth_date"],
        agoDate: json["ago_date"],
        creationdate: json["creation_date"],
        content: List<String>.from(json["content"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "child_id": childId,
        "icon": icon,
        "name": name,
        "old_birth_date": oldBirthDate,
        "ago_date": agoDate,
        "content": List<dynamic>.from(content.map((x) => x)),
      };
}
