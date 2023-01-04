// import 'dart:convert';
// import 'dart:developer';

// import 'package:chip_list/chip_list.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_video_info/flutter_video_info.dart';
// import 'package:get/get.dart';
// import 'package:ipfs_family_album/Constant/ConstantDetail.dart';
// import 'package:ipfs_family_album/StateManagement/MyController.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:video_thumbnail/video_thumbnail.dart';

// import '../../../Api_Repository/ApiRepository.dart';
// import '../../../Constant/LoaderClass.dart';
// import '../UserChildrens/UserChildrens.dart';
// import '../UsersChildAlbums/UserChildAlbum.dart';
// import '../uploadAlbum/AccessVisiblity.dart';

// class UploadJournalWithMultiChilds extends StatefulWidget {
//   const UploadJournalWithMultiChilds({Key? key}) : super(key: key);

//   @override
//   State<UploadJournalWithMultiChilds> createState() =>
//       _UploadJournalWithMultiChildsState();
// }

// class _UploadJournalWithMultiChildsState
//     extends State<UploadJournalWithMultiChilds> {
//   List childId = [];
//   List contentWithDescription = [];
//   MyController controller = Get.put(MyController());
//   OverlayEntry? loader;
//   var selected = "parents";
//   var selectedChilds = 0;
//   int counting = 0;
//   void uploadAlbum(Object modal, var loader, var context) async {
//     ApiRepository().postJournal(modal).then((value) async {
//       Loader.hideLoader(loader);
//       if (value != null) {
//         var jsonData = jsonDecode(value.toString());
//         if (jsonData['message'].toString() == "Unauthenticated.") {
//           Get.offAllNamed("/Login");
//         } else {
//           if (jsonData['status'] == 200 && jsonData['success'] == true) {
//             Constant.showSnackbar(msg: jsonData['message']);

//             Shared.pref?.setString(
//                 "childId", "${jsonData['data']['child_id'].toString()}");
//             Shared.pref?.setString(
//                 "childName", "${jsonData['data']['child_name'].toString()}");
//             Future.delayed(const Duration(milliseconds: 1000))
//                 .then((value) => Get.offAllNamed("/UserTimeline"));
//           } else {
//             Constant.showSnackbar(msg: jsonData['message']);
//           }
//         }
//       } else {
//         Constant.showSnackbar(msg: "No Internet connection");
//       }
//     });
//   }

//   void getChildrens() {
//     controller.userChildrens.value.userChildrens?.clear();
//     ApiRepository().getUserChilds().then((value) {
//       if (value != null) {
//         var jsonData = jsonDecode(value);
//         log(jsonData.toString());
//         if (jsonData['message'].toString() == "Unauthenticated.") {
//           Get.offAllNamed("/Login");
//         } else {
//           if (jsonData['status'] == 200 && jsonData['success'] == true) {
//             UserChildrens userchildrens = UserChildrens.fromJson(jsonData);

//             controller.updateuserChildrens(userchildrens.data);
//             controller.updatelengthChecked(userchildrens.data.length);
//           } else {}
//         }
//       } else {}
//     });
//   }

//   Future getDuration(videoFile) async {
//     final videoInfo = FlutterVideoInfo();

//     var info = videoInfo.getVideoInfo(videoFile.toString());

//     var information = await info;
//     var duration =
//         "${(((double.parse(information!.duration.toString()) / 1000)))}";
//     return duration.toString();
//   }

//   Future getThumb(videoFile) async {
//     final fileName = await VideoThumbnail.thumbnailFile(
//       video: "${videoFile.toString()}",
//       thumbnailPath: (await getTemporaryDirectory()).path,
//       imageFormat: ImageFormat.PNG,
//       // maxHeight:
//       //     64, // specify the height of the thumbnail, let the width auto-scaled to keep the source aspect ratio
//       quality: 100,
//     );
//     return fileName.toString();
//   }

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     getChildrens();
//     contentWithDescription = Get.arguments;
//   }

//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     loader = Loader.overlayEntry(context);

//     Widget body() {
//       return SingleChildScrollView(
//         child: Container(
//           height: height * 0.8,
//           width: width,
//           child: SingleChildScrollView(
//             child: Column(
//               children: [
//                 Container(
//                   //   color: Colors.red,
//                   child: Column(
//                     children: [
//                       Container(
//                         alignment: Alignment.centerLeft,
//                         padding: EdgeInsets.symmetric(horizontal: 20),
//                         child: Text("Upload to",
//                             style: TextStyle(
//                                 color: Colors.black,
//                                 fontFamily: "Montserrat",
//                                 fontWeight: FontWeight.w700,
//                                 letterSpacing: 0.1,
//                                 fontSize: 16)),
//                       ),
//                       Obx(() {
//                         return Visibility(
//                           visible: int.parse(controller.userChildrens.value
//                                           .userChildrens?.length
//                                           .toString() ??
//                                       "") >
//                                   0
//                               ? false
//                               : true,
//                           child: SizedBox(
//                             height: 20,
//                           ),
//                         );
//                       }),
//                       Obx(() {
//                         return ListView.separated(
//                             physics: NeverScrollableScrollPhysics(),
//                             shrinkWrap: true,
//                             padding: const EdgeInsets.all(0),
//                             itemBuilder: (cnt, index) {
//                               return ListTile(
//                                   // onTap: (() {
//                                   //   print(controller.userChildrens.value
//                                   //       .userChildrens?[index].childs_id
//                                   //       .toString());
//                                   //   Shared.get().then((sharedPreference) {
//                                   //     sharedPreference.setString("childName",
//                                   //         "${controller.userChildrens.value.userChildrens?[index].name.toString() ?? ""}");
//                                   //     sharedPreference.setString("childId",
//                                   //         "${controller.userChildrens.value.userChildrens?[index].childs_id.toString() ?? ""}");
//                                   //   }).then((value) {
//                                   //     print(
//                                   //         "id of child is : ${Shared.pref?.getString("childId")}");
//                                   //     Get.offAllNamed("/UserTimeline",
//                                   //         parameters: {
//                                   //           "getAlbumById":
//                                   //               "${Shared.pref?.getString("childId")}"
//                                   //         });
//                                   //   });
//                                   // }),
//                                   minVerticalPadding: 0,
//                                   visualDensity: VisualDensity.comfortable,
//                                   minLeadingWidth: 10,
//                                   horizontalTitleGap: 15,
//                                   leading: const Image(
//                                       image: AssetImage(
//                                           "assets/images/userPic.png")),
//                                   // trailing: Obx(() {
//                                   //   return Checkbox(
//                                   //       materialTapTargetSize:
//                                   //           MaterialTapTargetSize.shrinkWrap,
//                                   //       activeColor: Color(0xFF6790D3),
//                                   //       value: controller
//                                   //           .isCheckeded.value.isChecked[index],
//                                   //       onChanged: (checked) {
//                                   //         print(controller.isCheckeded.value
//                                   //             .isChecked.length
//                                   //             .toString());
//                                   //         if (checked == true) {
//                                   //           // log(list[index].toString());
//                                   //           print(
//                                   //               "Plese cheked $checked $index");
//                                   //           print(
//                                   //               "child id ${controller.userChildrens.value.userChildrens?[index].childs_id}");
//                                   //           controller.updateIsChecked(
//                                   //               checked, index);
//                                   //           childId.add(controller
//                                   //               .userChildrens
//                                   //               .value
//                                   //               .userChildrens?[index]
//                                   //               .childs_id);
//                                   //           // _dialogue(width, list[index], checked, index);
//                                   //         } else {
//                                   //           controller.updateIsChecked(
//                                   //               checked, index);
//                                   //           // for (var i = 0; i < details.length; i++) {
//                                   //           //   if (details[i].first.accountNumber.toString() ==
//                                   //           //       list[index].accountNumber.toString()) {
//                                   //           //     details.remove(details[i]);
//                                   //           //   }

//                                   //         }
//                                   //       });
//                                   // }),

//                                   trailing: Radio(
//                                       value: controller.userChildrens.value
//                                               .userChildrens?[index].childs_id
//                                               .toString() ??
//                                           "",
//                                       groupValue: selectedChilds.toString(),
//                                       onChanged: (v) {
//                                         setState(() {
//                                           selectedChilds =
//                                               int.parse(v.toString());
//                                         });
//                                       }),
//                                   title: Text(
//                                     controller.userChildrens.value
//                                             .userChildrens?[index].name
//                                             .toString() ??
//                                         ".....",
//                                     maxLines: 1,
//                                     style: const TextStyle(
//                                       color: Color(0xFF818181),
//                                       fontFamily: "Montserrat",
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                                   subtitle: Text(
//                                     "${controller.userChildrens.value.userChildrens?[index].old_birth_date.toString()}",
//                                   ));
//                             },
//                             separatorBuilder: (cnt, index) {
//                               return const Divider(
//                                 color: Color(0xFFDCDCDC),
//                                 height: 0.5,
//                                 thickness: 0.9,
//                               );
//                             },
//                             itemCount: controller.userChildrens.value
//                                     .userChildrens?.length ??
//                                 0);
//                       })
//                     ],
//                   ),
//                 ),
//                 Container(
//                   alignment: Alignment.centerLeft,
//                   padding: EdgeInsets.symmetric(horizontal: 20),
//                   child: Text("Privacy Settings",
//                       style: TextStyle(
//                           color: Colors.black,
//                           fontFamily: "Montserrat",
//                           fontWeight: FontWeight.w700,
//                           letterSpacing: 0.1,
//                           fontSize: 16)),
//                 ),
//                 Container(
//                   //color: Colors.blue,
//                   child: ListView.builder(
//                       physics: NeverScrollableScrollPhysics(),
//                       shrinkWrap: true,
//                       itemCount: visiblityAccess.length,
//                       itemBuilder: (cnt, index) {
//                         return RadioListTile(
//                           contentPadding: EdgeInsets.zero,
//                           isThreeLine: false,
//                           visualDensity: VisualDensity.comfortable,
//                           groupValue: selected.toString(),
//                           subtitle: Text(
//                               visiblityAccess[index].description.toString(),
//                               style: TextStyle(
//                                 color: Color(0xFF818181),
//                                 fontFamily: "Montserrat",
//                                 fontWeight: FontWeight.w600,
//                                 letterSpacing: 1,
//                               )),
//                           title: Text(
//                               visiblityAccess[index].title.toString(), //818181
//                               style: TextStyle(
//                                 color: Color(0xFF6790D3),
//                                 fontFamily: "Montserrat",
//                                 fontWeight: FontWeight.w600,
//                                 letterSpacing: 1,
//                               )),
//                           value: visiblityAccess[index].value.toString(),
//                           activeColor: Colors.blue,
//                           onChanged: (value) {
//                             setState(() {
//                               selected = value.toString();
//                             });
//                             print(value.toString().toString());
//                             // setState(() {
//                             //   groupValue[index][index] =
//                             //       value.toString();
//                             //   selectAnswers?[index] =
//                             //       value.toString();
//                             // });

//                             //print(selectAnswers.toString());
//                           },
//                         );
//                       }),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     }

//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         centerTitle: true,
//         iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
//         title: const Text("Setting",
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               color: Color(0xFF6790D3),
//               fontFamily: "Montserrat",
//               fontWeight: FontWeight.w600,
//               letterSpacing: 1,
//             )),
//       ),
//       resizeToAvoidBottomInset: false,
//       backgroundColor: Colors.white,
//       body: body(),
//       bottomSheet: BottomSheet(
//           onClosing: () {},
//           builder: (cnt) {
//             return Container(
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 boxShadow: [
//                   BoxShadow(
//                       blurRadius: 0,
//                       color: Colors.grey.shade300,
//                       blurStyle: BlurStyle.outer,
//                       spreadRadius: 0)
//                 ],
//                 // borderRadius: const BorderRadius.only(
//                 //     topLeft: Radius.circular(0),
//                 //     topRight: Radius.circular(0))
//               ),

//               //Only visible to parents
//               height: height * 0.07,
//               width: width,
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   // IconButton(
//                   //     onPressed: () {
//                   //       Get.bottomSheet(BottomSheet(
//                   //           enableDrag: false,
//                   //           onClosing: () {},
//                   //           builder: (cnt) {
//                   //             return Container(
//                   //                 color: Colors.white,
//                   //                 width: width,
//                   //                 height: height * 0.4,
//                   //                 child: ListView.builder(
//                   //                     shrinkWrap: true,
//                   //                     itemCount: visiblityAccess.length,
//                   //                     itemBuilder: (cnt, index) {
//                   //                       return RadioListTile(
//                   //                         contentPadding: EdgeInsets.zero,
//                   //                         isThreeLine: false,
//                   //                         visualDensity:
//                   //                             VisualDensity.comfortable,
//                   //                         groupValue: selected.toString(),
//                   //                         subtitle: Text(
//                   //                             visiblityAccess[index]
//                   //                                 .description
//                   //                                 .toString(),
//                   //                             style: TextStyle(
//                   //                               color: Color(0xFF818181),
//                   //                               fontFamily: "Montserrat",
//                   //                               fontWeight: FontWeight.w600,
//                   //                               letterSpacing: 1,
//                   //                             )),
//                   //                         title: Text(
//                   //                             visiblityAccess[index]
//                   //                                 .title
//                   //                                 .toString(), //818181
//                   //                             style: TextStyle(
//                   //                               color: Color(0xFF6790D3),
//                   //                               fontFamily: "Montserrat",
//                   //                               fontWeight: FontWeight.w600,
//                   //                               letterSpacing: 1,
//                   //                             )),
//                   //                         value: visiblityAccess[index]
//                   //                             .value
//                   //                             .toString(),
//                   //                         activeColor: Colors.blue,
//                   //                         onChanged: (value) {
//                   //                           Get.back();
//                   //                           setState(() {
//                   //                             selected = value.toString();
//                   //                           });
//                   //                           print(value.toString().toString());
//                   //                           // setState(() {
//                   //                           //   groupValue[index][index] =
//                   //                           //       value.toString();
//                   //                           //   selectAnswers?[index] =
//                   //                           //       value.toString();
//                   //                           // });

//                   //                           //print(selectAnswers.toString());
//                   //                         },
//                   //                       );
//                   //                     }));
//                   //           }));
//                   //     },
//                   //     icon: Icon(Icons.visibility)),
//                   // Text(
//                   //     "${selected.toString() == "family_other" ? "visible to family and other" : "Only visible to ${selected.capitalizeFirst.toString()}"}",
//                   //     style: TextStyle(
//                   //       color: Color(0xFF818181),
//                   //       fontFamily: "Montserrat",
//                   //       fontWeight: FontWeight.w600,
//                   //       letterSpacing: 1,
//                   //     )),

//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 8),
//                     child: ElevatedButton(
//                       style: ButtonStyle(
//                           backgroundColor:
//                               MaterialStateProperty.all(Colors.green.shade600),
//                           shape: MaterialStateProperty.all(StadiumBorder())),
//                       onPressed: () async {
//                         List files = ["xyz.textfile"];
//                         List description = [];
//                         List filesWithDescription = [];
//                         files.clear();
//                         description.clear();
//                         filesWithDescription.clear();
//                         files.add("xyz.textfile");
//                         print(contentWithDescription.first.text.toString());
//                         if (selectedChilds == 0) {
//                           Constant.showSnackbar(msg: "Please Select Child");
//                         } else {
//                           contentWithDescription.forEach((element) {
//                             if (element.runtimeType == TextEditingController) {
//                               print(element.text.toString());
//                               description.add(element.text.toString());
//                             } else {
//                               files.add(element);
//                             }
//                           });
//                           for (var i = 0; i < files.length; i++) {
//                             print("files.length : ${files.length}");
//                             if (files[i].toString().endsWith("textfile")) {
//                               filesWithDescription.add({
//                                 "date":
//                                     Get.parameters['contentDate'].toString(),
//                                 "childs_id": selectedChilds.toString(),
//                                 "visible": selected.toString(),
//                                 "content": "",
//                                 "thumb": "",
//                                 "duration": "",
//                                 "description": description[i].toString()
//                               });
//                             } else if (files[i]
//                                 .path
//                                 .toString()
//                                 .endsWith("mp4")) {
//                               filesWithDescription.add({
//                                 "date":
//                                     Get.parameters['contentDate'].toString(),
//                                 "childs_id": selectedChilds.toString(),
//                                 "visible": selected.toString(),
//                                 "content": files[i],
//                                 "thumb": files[i],
//                                 "duration": files[i],
//                                 "description": description[i].toString()
//                               });
//                             } else if (files[i]
//                                 .path
//                                 .toString()
//                                 .endsWith("m4a")) {
//                               // print(files[i].path);
//                               filesWithDescription.add({
//                                 "date":
//                                     Get.parameters['contentDate'].toString(),
//                                 "childs_id": selectedChilds.toString(),
//                                 "visible": selected.toString(),
//                                 "content": files[i],
//                                 "thumb": "",
//                                 "duration": "",
//                                 "description": description[i].toString()
//                               });
//                             } else {
//                               filesWithDescription.add({
//                                 "date":
//                                     Get.parameters['contentDate'].toString(),
//                                 "childs_id": selectedChilds.toString(),
//                                 "visible": selected.toString(),
//                                 "content": files[i],
//                                 "thumb": "".toString(),
//                                 "duration": "".toString(),
//                                 "description": description[i].toString()
//                               });
//                             }
//                           }
//                           print(filesWithDescription.toList().toString());
//                           Overlay.of(context)!.insert(loader!);
//                           uploadAlbum(filesWithDescription, loader, context);
//                         }
//                       },
//                       child: Text("Upload",
//                           style: TextStyle(
//                             fontWeight: FontWeight.w600,
//                             letterSpacing: 1,
//                           )),
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }),
//     );
//   }
// }
// // To parse this JSON data, do
// //
// //     final signUp = signUpFromJson(jsonString);
