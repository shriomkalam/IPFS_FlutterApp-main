import 'package:meta/meta.dart';
import 'dart:convert';

UsersFavouriteAlbums usersChildAlbumsFromJson(String str) =>
    UsersFavouriteAlbums.fromJson(json.decode(str));

class UsersFavouriteAlbums {
  UsersFavouriteAlbums({
    required this.status,
    required this.success,
    required this.message,
    required this.favouriteAlbumsDetail,
  });

  int status;
  bool success;
  String message;
  List<FavouriteAlbumDetail>? favouriteAlbumsDetail;

  factory UsersFavouriteAlbums.fromJson(Map<String, dynamic> json) =>
      UsersFavouriteAlbums(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        favouriteAlbumsDetail: List<FavouriteAlbumDetail>.from(
            json["data"].map((x) => FavouriteAlbumDetail.fromJson(x)) ?? []),
      );
}

class FavouriteAlbumDetail {
  FavouriteAlbumDetail({
    required this.id,
    required this.albumid,
    required this.userId,
    required this.postType,
    required this.name,
    required this.userName,
    required this.child_id,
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
    required this.isFavourite,
    required this.share,
    required this.content_count,
    required this.commentCount,
    required this.tags,
    required this.contentsDetail,
    required this.comments,
  });

  int id;
  int albumid;
  int userId;
  String postType;
  dynamic name;
  String userName;
  String childName;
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
  List<FavouriteAlbumDetailContentTag>? tags;
  List<FavouriteAlbumDetailContent>? contentsDetail;
  List<dynamic>? comments;

  factory FavouriteAlbumDetail.fromJson(Map<String, dynamic> json) =>
      FavouriteAlbumDetail(
        id: json["id"],
        albumid: json['album_id'],
        userId: json["user_id"],
        postType: json["post_type"],
        name: json["name"],
        userName: json["user_name"],
        childName: json["child_name"],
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
        tags: List<FavouriteAlbumDetailContentTag>.from(json["tags"]
                ?.map((x) => FavouriteAlbumDetailContentTag.fromJson(x)) ??
            []),
        contentsDetail: List<FavouriteAlbumDetailContent>.from(json["contents"]
                ?.map((x) => FavouriteAlbumDetailContent.fromJson(x)) ??
            []),
        comments: List<dynamic>.from(json["comments"]?.map((x) => x) ?? []),
      );
}

class FavouriteAlbumDetailContent {
  FavouriteAlbumDetailContent({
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
  List<FavouriteAlbumDetailContentTag>? tags;
  int commentCount;
  List<dynamic>? comments;

  factory FavouriteAlbumDetailContent.fromJson(Map<String, dynamic> json) =>
      FavouriteAlbumDetailContent(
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
        tags: List<FavouriteAlbumDetailContentTag>.from(json["tags"]
                .map((x) => FavouriteAlbumDetailContentTag.fromJson(x)) ??
            []),
        commentCount: json["comment_count"],
        comments: List<dynamic>.from(json["comments"].map((x) => x) ?? []),
      );
}

class FavouriteAlbumDetailContentTag {
  FavouriteAlbumDetailContentTag({
    required this.id,
    required this.tagsId,
    required this.name,
  });

  int id;
  int tagsId;
  String name;

  factory FavouriteAlbumDetailContentTag.fromJson(Map<String, dynamic> json) =>
      FavouriteAlbumDetailContentTag(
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
