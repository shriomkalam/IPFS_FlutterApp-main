import 'package:meta/meta.dart';
import 'dart:convert';

ShortVideoImages shortVideoImagesFromJson(String str) =>
    ShortVideoImages.fromJson(json.decode(str));

String shortVideoImagesToJson(ShortVideoImages data) =>
    json.encode(data.toJson());

class ShortVideoImages {
  ShortVideoImages({
    required this.status,
    required this.success,
    required this.message,
    required this.shortVideoYearImages,
  });

  int status;
  bool success;
  String message;
  List<ShortVideoYearImages> shortVideoYearImages;

  factory ShortVideoImages.fromJson(Map<String, dynamic> json) =>
      ShortVideoImages(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        shortVideoYearImages: List<ShortVideoYearImages>.from(
            json["data"].map((x) => ShortVideoYearImages.fromJson(x)) ?? []),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": List<dynamic>.from(shortVideoYearImages.map((x) => x.toJson())),
      };
}

class ShortVideoYearImages {
  ShortVideoYearImages({
    required this.childsId,
    required this.dob,
    required this.short,
    required this.url,
  });

  int childsId;
  String dob;
  int short;
  List<String> url;

  factory ShortVideoYearImages.fromJson(Map<String, dynamic> json) =>
      ShortVideoYearImages(
        childsId: int.parse(json["child_id"].toString()),
        dob: json["dob"].toString(),
        short: json['short'],
        url: List<String>.from(json["url"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "child_id": childsId,
        "url": List<dynamic>.from(url.map((x) => x)),
      };
}
