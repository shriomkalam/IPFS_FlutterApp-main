// import 'dart:io';

// import 'package:get/get_connect/http/src/multipart/multipart_file.dart';
// import 'package:meta/meta.dart';
// import 'dart:convert';

// AddAlbumFileModal addAlbumFileModalFromJson(String str) =>
//     AddAlbumFileModal.fromJson(json.decode(str));

// String addAlbumFileModalToJson(AddAlbumFileModal data) =>
//     json.encode(data.toJson());

// class AddAlbumFileModal {
//   AddAlbumFileModal({
//     required this.childsId,
//     required this.date,
//     required this.description,
//     required this.visible,
//     required this.tags,
//     required this.content,
//   });

//   String childsId;
//   String date;
//   String description;
//   String visible;
//   List<dynamic>? tags;
//   List<FileModal>? content;

//   factory AddAlbumFileModal.fromJson(Map<String, dynamic> json) {
//     print(json['tags[]']);
//     return AddAlbumFileModal(
//       childsId: json["childs_id"],
//       date: json["date"],
//       description: json["description"],
//       visible: json["visible"],
//       tags: List<dynamic>.from(json["tags[]"].map((x) => x)),
//       content: List<FileModal>.from(
//           json["content"].map((x) => FileModal.fromJson(x))),
//     );
//   }
//   Map<String, dynamic> toJson() => {
//         "childs_id": childsId,
//         "date": date,
//         "description": description,
//         "visible": visible,
//         "tags[]": List<dynamic>.from(tags?.map((x) => x) ?? []),
//         "content": List<dynamic>.from(content?.map((x) => x.toJson()) ?? []),
//       };
// }

// class Tags {
//   String? tagsId;

//   Tags({required this.tagsId});

//   factory Tags.fromJson(var json) => Tags(tagsId: json["tags[]"]);

//   Map<String, dynamic> toJson() => {"tags[]": tagsId};
// }

// class FileModal {
//   FileModal({required this.item, required this.thumb, required this.duration});

//   dynamic? item;
//   dynamic? thumb;
//   String duration;

//   factory FileModal.fromJson(Map<String, dynamic> json) => FileModal(
//       item: json["item"], thumb: json["thumb"], duration: json["duration"]);

//   Map<String, dynamic> toJson() => {
//         "item": item,
//         "thumb": thumb,
//         "duration": duration,
//       };
// }



//  Card(
//                 shadowColor: Colors.blue,
//                 elevation: 1,
//                 margin: EdgeInsets.zero,
//                 child:
                //     Obx(() {
                //   return ListView.separated(
                //       physics: NeverScrollableScrollPhysics(),
                //       shrinkWrap: true,
                //       padding: const EdgeInsets.all(0),
                //       itemBuilder: (cnt, index) {
                //         return ListTile(
                //             // onTap: (() {
                //             // print(controller.userChildrens.value
                //             // .userChildrens?[index].childs_id
                //             // .toString());
                //             // Shared.get().then((sharedPreference) {
                //             // sharedPreference.setString("childName",
                //             // "${controller.userChildrens.value.userChildrens?[index].name.toString() ?? ""}");
                //             // sharedPreference.setString("childId",
                //             // "${controller.userChildrens.value.userChildrens?[index].childs_id.toString() ?? ""}");
                //             // }).then((value) {
                //             // print(
                //             // "id of child is : ${Shared.pref?.getString("childId")}");
                //             // Get.offAllNamed("/UserTimeline",
                //             // parameters: {
                //             // "getAlbumById":
                //             // "${Shared.pref?.getString("childId")}"
                //             // });
                //             // });
                //             // }),
                //             minVerticalPadding: 0,
                //             visualDensity: VisualDensity.comfortable,
                //             minLeadingWidth: 10,
                //             horizontalTitleGap: 15,
                //             leading: const Image(
                //                 image: AssetImage("assets/images/userPic.png")),
                //             trailing: Obx(() {
                //               return Checkbox(
                //                   materialTapTargetSize:
                //                       MaterialTapTargetSize.shrinkWrap,
                //                   activeColor: Color(0xFF6790D3),
                //                   value: myController
                //                       .isCheckeded.value.isChecked[index],
                //                   onChanged: (checked) {
                //                     print(myController
                //                         .isCheckeded.value.isChecked.length
                //                         .toString());
                //                     if (checked == true) {
                //                       // log(list[index].toString());
                //                       print("Plese cheked $checked $index");
                //                       print(
                //                           "child id ${myController.userChildrens.value.userChildrens?[index].childs_id}");
                //                       myController.updateIsChecked(
                //                           checked, index);
                //                       childId.add(myController
                //                           .userChildrens
                //                           .value
                //                           .userChildrens?[index]
                //                           .childs_id);
                //                       // _dialogue(width, list[index], checked, index);
                //                     } else {
                //                       myController.updateIsChecked(
                //                           checked, index);
                //                       // for (var i = 0; i < details.length; i++) {
                //                       // if (details[i].first.accountNumber.toString() ==
                //                       // list[index].accountNumber.toString()) {
                //                       // details.remove(details[i]);
                //                       // }

                //                     }
                //                   });
                //             }),
                //             title: Text(
                //               myController.userChildrens.value
                //                       .userChildrens?[index].name
                //                       .toString() ??
                //                   ".....",
                //               maxLines: 1,
                //               style: const TextStyle(
                //                 color: Color(0xFF818181),
                //                 fontFamily: "Montserrat",
                //                 fontWeight: FontWeight.w600,
                //               ),
                //             ),
                //             subtitle: Text(
                //               "${myController.userChildrens.value.userChildrens?[index].old_birth_date.toString()}",
                //             ));
                //       },
                //       separatorBuilder: (cnt, index) {
                //         return const Divider(
                //           color: Color(0xFFDCDCDC),
                //           height: 0.5,
                //           thickness: 0.9,
                //         );
                //       },
                //       itemCount: myController
                //               .userChildrens.value.userChildrens?.length ??
                //           0);
                // })
                
             
//                 ),
           
           