import 'dart:convert';

AddChildPetRequest signUpFromJson(String str) =>
    AddChildPetRequest.fromJson(json.decode(str));

class AddChildPetRequest {
  AddChildPetRequest(
      {required this.name,
      required this.dob,
      required this.gender,
      required this.type});

  String dob;
  String name;

  String gender;
  String type;

  factory AddChildPetRequest.fromJson(Map<String, dynamic> json) =>
      AddChildPetRequest(
          name: json["email"],
          dob: json["action"],
          gender: json["phoneNumber"],
          type: json['type']);

  Map<String, dynamic> toJson() =>
      {"name": name, "dob": dob, "gender": gender, "type": type};
}
