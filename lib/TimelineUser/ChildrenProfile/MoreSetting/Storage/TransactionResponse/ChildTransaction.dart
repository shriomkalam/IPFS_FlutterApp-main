import 'dart:convert';

ChildPlanTransaction childPlanTransactionFromJson(String str) =>
    ChildPlanTransaction.fromJson(json.decode(str));

String childPlanTransactionToJson(ChildPlanTransaction data) =>
    json.encode(data.toJson());

class ChildPlanTransaction {
  ChildPlanTransaction({
    required this.status,
    required this.success,
    required this.message,
    required this.childPlanTransaction,
  });

  int status;
  bool success;
  String message;
  ChildPlanTransactionDetail childPlanTransaction;

  factory ChildPlanTransaction.fromJson(Map<String, dynamic> json) =>
      ChildPlanTransaction(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        childPlanTransaction: ChildPlanTransactionDetail.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": childPlanTransaction.toJson(),
      };
}

class ChildPlanTransactionDetail {
  ChildPlanTransactionDetail({
    required this.id,
    required this.childId,
    required this.childName,
    required this.childIcon,
    required this.isPremium,
    required this.isExpire,
    required this.expireDate,
    required this.isFirst,
    required this.history,
  });

  int id;
  int childId;
  String childName;
  String childIcon;
  String isPremium;
  String isExpire;
  DateTime expireDate;
  int isFirst;
  List<History> history;

  factory ChildPlanTransactionDetail.fromJson(Map<String, dynamic> json) =>
      ChildPlanTransactionDetail(
        id: json["id"],
        childId: json["child_id"],
        childName: json["child_name"],
        childIcon: json["child_icon"],
        isPremium: json["isPremium"],
        isExpire: json["isExpire"],
        expireDate: DateTime.parse(json["expireDate"]),
        isFirst: json["isFirst"],
        history:
            List<History>.from(json["history"].map((x) => History.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "child_id": childId,
        "child_name": childName,
        "child_icon": childIcon,
        "isPremium": isPremium,
        "isExpire": isExpire,
        "expireDate":
            "${expireDate.year.toString().padLeft(4, '0')}-${expireDate.month.toString().padLeft(2, '0')}-${expireDate.day.toString().padLeft(2, '0')}",
        "isFirst": isFirst,
        "history": List<dynamic>.from(history.map((x) => x.toJson())),
      };
}

class History {
  History({
    required this.id,
    required this.date,
    required this.paymentBy,
    required this.time,
    required this.expireDate,
    required this.planType,
    required this.planStatus,
    required this.paymentId,
    required this.amount,
  });

  int id;
  DateTime date;
  String paymentBy;
  String time;
  DateTime expireDate;
  String planType;
  String planStatus;
  String? paymentId;
  String amount;

  factory History.fromJson(Map<String, dynamic> json) => History(
        id: json["id"],
        date: DateTime.parse(json["date"]),
        paymentBy: json["paymentBy"],
        time: json["time"],
        expireDate: DateTime.parse(json["expireDate"]),
        planType: json["planType"],
        planStatus: json["planStatus"],
        paymentId: json["paymentId"] == null ? null : json["paymentId"],
        amount: json["amount"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "date":
            "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
        "paymentBy": paymentBy,
        "time": time,
        "expireDate":
            "${expireDate.year.toString().padLeft(4, '0')}-${expireDate.month.toString().padLeft(2, '0')}-${expireDate.day.toString().padLeft(2, '0')}",
        "planType": planType,
        "planStatus": planStatus,
        "paymentId": paymentId == null ? null : paymentId,
        "amount": amount,
      };
}
