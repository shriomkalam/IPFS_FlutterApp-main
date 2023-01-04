// To parse this JSON data, do
//
//     final getTicket = getTicketFromJson(jsonString);

import 'dart:convert';

GetTicket getTicketFromJson(String str) => GetTicket.fromJson(json.decode(str));

String getTicketToJson(GetTicket data) => json.encode(data.toJson());

class GetTicket {
  GetTicket({
    required this.status,
    required this.success,
    required this.message,
    required this.data,
  });

  int status;
  bool success;
  String message;
  List<Datum> data;

  factory GetTicket.fromJson(Map<String, dynamic> json) => GetTicket(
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
    required this.userName,
    required this.profilePic,
    required this.isClose,
    required this.addDate,
    required this.date,
    required this.reply,
  });

  int id;
  String userName;
  String profilePic;
  int isClose;
  String addDate;
  String date;
  List<Reply> reply;

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        userName: json["user_name"],
        profilePic: json["profilePic"],
        isClose: json["isClose"],
        addDate: json["add_date"],
        date: json["date"],
        reply: List<Reply>.from(json["reply"].map((x) => Reply.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_name": userName,
        "profilePic": profilePic,
        "isClose": isClose,
        "add_date": addDate,
        "date": date,
        "reply": List<dynamic>.from(reply.map((x) => x.toJson())),
      };
}

class Reply {
  Reply({
    required this.id,
    required this.userName,
    required this.profilePic,
    required this.message,
    required this.addDate,
    required this.date,
  });

  int id;
  String userName;
  String profilePic;
  String message;
  String addDate;
  String date;

  factory Reply.fromJson(Map<String, dynamic> json) => Reply(
        id: json["id"],
        userName: json["user_name"],
        profilePic: json["profilePic"],
        message: json["message"],
        addDate: json["add_date"],
        date: json["date"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_name": userName,
        "profilePic": profilePic,
        "message": message,
        "add_date": addDate,
        "date": date,
      };
}
