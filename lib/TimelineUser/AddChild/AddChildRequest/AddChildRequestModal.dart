import 'dart:convert';

AddChildRequest signUpFromJson(String str) =>
    AddChildRequest.fromJson(json.decode(str));

class AddChildRequest {
  AddChildRequest(
      {required this.name,
      required this.dob,
      required this.gender,
      required this.relation_id,
      required this.type});

  String dob;
  String name;
  String relation_id;
  String gender;
  String type;

  factory AddChildRequest.fromJson(Map<String, dynamic> json) =>
      AddChildRequest(
          name: json["email"],
          dob: json["action"],
          gender: json["phoneNumber"],
          relation_id: json["countryCode"],
          type: json['type']);

  Map<String, dynamic> toJson() => {
        "name": name,
        "dob": dob,
        "gender": gender,
        "relation_id": relation_id,
        "type": type
      };
}
