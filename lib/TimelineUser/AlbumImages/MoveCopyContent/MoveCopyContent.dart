import 'dart:convert';
import 'dart:developer';

import 'package:chip_list/chip_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/Constant/ConstantDetail.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';

import '../../../Api_Repository/ApiRepository.dart';
import '../../../Constant/LoaderClass.dart';
import '../../UserChildrens/UserChildrens.dart';
import '../../UsersChildAlbums/UserChildAlbum.dart';
import '../../uploadAlbum/AccessVisiblity.dart';

class MoveCopyContent extends StatefulWidget {
  const MoveCopyContent({Key? key}) : super(key: key);

  @override
  State<MoveCopyContent> createState() => _MoveCopyContentState();
}

class _MoveCopyContentState extends State<MoveCopyContent> {
  TextEditingController addTag = TextEditingController();
  int _currentIndex = 0;
  List<String> options = [
    'add +',
    'family trip',
    'walking for the first time',
    'Birthday',
  ];
  List childId = [];
  MyController controller = Get.put(MyController());
  OverlayEntry? loader;
  var selected = "parents";
  int counting = 0;
  void uploadAlbum(var modal, var loader, var context) async {
    ApiRepository().moveAndCopyContentToChild(modal).then((value) {
      if (value != null) {
        log(value.toString());
        var jsonData = jsonDecode(value.body);

        // } else
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            Loader.hideLoader(loader!);
            Future.delayed(Duration(milliseconds: 1000)).then((value) {
              Get.offAllNamed("/UserTimeline");
            });
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
            Loader.hideLoader(loader!);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
        Loader.hideLoader(loader!);
      }
    });
  }

  void getChildrens() {
    controller.updateuserChildrensDelete();
    ApiRepository().getUserChilds().then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        log(jsonData.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            UserChildrens userchildrens = UserChildrens.fromJson(jsonData);

            controller.updateuserChildrens(userchildrens.data);
            controller.updatelengthChecked(userchildrens.data.length);
          } else {
            //  Constant.showSnackbar(msg: jsonData['message']);

          }
        }
      } else {
        // Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getChildrens();
    // Shared.pref?.setInt("length", Get.arguments.length);
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context);
    void validation(var loader, var context) {
      // //log(imageListdata.toString());
      // imageListdata.forEach((request) {
      //   Map details = {
      //     "childs_id": childId.toList(),
      //     "date": request['date'],
      //     "description": request['description'],
      //     "visible": selected,
      //     "content": request['content'],
      //     "tags": request['tags'],
      //   };
      //   print("details .... ${details.toString()}");
      //   print("___________________________");
      //  uploadAlbum(details, loader, context);
      // });
    }

    Widget body() {
      return SingleChildScrollView(
        child: Container(
          height: height * 0.8,
          width: width,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  //   color: Colors.red,
                  child: Column(
                    children: [
                      Container(
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Text("Move/Copy to",
                            style: TextStyle(
                                color: Colors.black,
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.1,
                                fontSize: 16)),
                      ),
                      Obx(() {
                        return Visibility(
                          visible: int.parse(controller.userChildrens.value
                                          .userChildrens?.length
                                          .toString() ??
                                      "") >
                                  0
                              ? false
                              : true,
                          child: SizedBox(
                            height: 20,
                          ),
                        );
                      }),
                      Obx(() {
                        return ListView.separated(
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            padding: const EdgeInsets.all(0),
                            itemBuilder: (cnt, index) {
                              return Get.parameters['childID'].toString() ==
                                      controller.userChildrens.value
                                          .userChildrens?[index].childs_id
                                          .toString()
                                  ? SizedBox(
                                      height: 0.1,
                                    )
                                  : ListTile(
                                      minVerticalPadding: 0,
                                      visualDensity: VisualDensity.comfortable,
                                      minLeadingWidth: 10,
                                      horizontalTitleGap: 15,
                                      leading: const Image(
                                          image: AssetImage(
                                              "assets/images/userPic.png")),
                                      trailing: Obx(() {
                                        return Checkbox(
                                            materialTapTargetSize:
                                                MaterialTapTargetSize
                                                    .shrinkWrap,
                                            activeColor: Color(0xFF6790D3),
                                            value: controller.isCheckeded.value
                                                .isChecked[index],
                                            onChanged: (checked) {
                                              print(controller.isCheckeded.value
                                                  .isChecked.length
                                                  .toString());
                                              if (checked == true) {
                                                // log(list[index].toString());
                                                print(
                                                    "Plese cheked $checked $index");
                                                print(
                                                    "child id ${controller.userChildrens.value.userChildrens?[index].childs_id.toString()}");
                                                controller.updateIsChecked(
                                                    checked, index);
                                                childId.add(controller
                                                    .userChildrens
                                                    .value
                                                    .userChildrens?[index]
                                                    .childs_id);
                                                // _dialogue(width, list[index], checked, index);
                                              } else {
                                                controller.updateIsChecked(
                                                    checked, index);
                                                // for (var i = 0; i < details.length; i++) {
                                                //   if (details[i].first.accountNumber.toString() ==
                                                //       list[index].accountNumber.toString()) {
                                                //     details.remove(details[i]);
                                                //   }

                                              }
                                            });
                                      }),
                                      title: Text(
                                        controller.userChildrens.value
                                                .userChildrens?[index].name
                                                .toString() ??
                                            ".....",
                                        maxLines: 1,
                                        style: const TextStyle(
                                          color: Color(0xFF818181),
                                          fontFamily: "Montserrat",
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      subtitle: Text(
                                        "${controller.userChildrens.value.userChildrens?[index].old_birth_date.toString()}",
                                      ));
                            },
                            separatorBuilder: (cnt, index) {
                              return const Divider(
                                color: Color(0xFFDCDCDC),
                                height: 0.5,
                                thickness: 0.9,
                              );
                            },
                            itemCount: controller.userChildrens.value
                                    .userChildrens?.length ??
                                0);
                      })
                    ],
                  ),
                ),
                // Container(
                //   alignment: Alignment.centerLeft,
                //   padding: EdgeInsets.symmetric(horizontal: 20),
                //   child: Text("Privacy Settings",
                //       style: TextStyle(
                //           color: Colors.black,
                //           fontFamily: "Montserrat",
                //           fontWeight: FontWeight.w700,
                //           letterSpacing: 0.1,
                //           fontSize: 16)),
                // ),
                // Container(
                //   //color: Colors.blue,
                //   child: ListView.builder(
                //       physics: NeverScrollableScrollPhysics(),
                //       shrinkWrap: true,
                //       itemCount: visiblityAccess.length,
                //       itemBuilder: (cnt, index) {
                //         return RadioListTile(
                //           contentPadding: EdgeInsets.zero,
                //           isThreeLine: false,
                //           visualDensity: VisualDensity.comfortable,
                //           groupValue: selected.toString(),
                //           subtitle: Text(
                //               visiblityAccess[index].description.toString(),
                //               style: TextStyle(
                //                 color: Color(0xFF818181),
                //                 fontFamily: "Montserrat",
                //                 fontWeight: FontWeight.w600,
                //                 letterSpacing: 1,
                //               )),
                //           title: Text(
                //               visiblityAccess[index].title.toString(), //818181
                //               style: TextStyle(
                //                 color: Color(0xFF6790D3),
                //                 fontFamily: "Montserrat",
                //                 fontWeight: FontWeight.w600,
                //                 letterSpacing: 1,
                //               )),
                //           value: visiblityAccess[index].value.toString(),
                //           activeColor: Colors.blue,
                //           onChanged: (value) {
                //             setState(() {
                //               selected = value.toString();
                //             });
                //             print(value.toString().toString());
                //             // setState(() {
                //             //   groupValue[index][index] =
                //             //       value.toString();
                //             //   selectAnswers?[index] =
                //             //       value.toString();
                //             // });

                //             //print(selectAnswers.toString());
                //           },
                //         );
                //       }),
                // ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
        title: const Text("",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF6790D3),
              fontFamily: "Montserrat",
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            )),
      ),
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: body(),
      bottomSheet: BottomSheet(
          onClosing: () {},
          builder: (cnt) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      blurRadius: 0,
                      color: Colors.grey.shade300,
                      blurStyle: BlurStyle.outer,
                      spreadRadius: 0)
                ],
                // borderRadius: const BorderRadius.only(
                //     topLeft: Radius.circular(0),
                //     topRight: Radius.circular(0))
              ),

              //Only visible to parents
              height: height * 0.07,
              width: width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // IconButton(
                  //     onPressed: () {
                  //       Get.bottomSheet(BottomSheet(
                  //           enableDrag: false,
                  //           onClosing: () {},
                  //           builder: (cnt) {
                  //             return Container(
                  //                 color: Colors.white,
                  //                 width: width,
                  //                 height: height * 0.4,
                  //                 child: ListView.builder(
                  //                     shrinkWrap: true,
                  //                     itemCount: visiblityAccess.length,
                  //                     itemBuilder: (cnt, index) {
                  //                       return RadioListTile(
                  //                         contentPadding: EdgeInsets.zero,
                  //                         isThreeLine: false,
                  //                         visualDensity:
                  //                             VisualDensity.comfortable,
                  //                         groupValue: selected.toString(),
                  //                         subtitle: Text(
                  //                             visiblityAccess[index]
                  //                                 .description
                  //                                 .toString(),
                  //                             style: TextStyle(
                  //                               color: Color(0xFF818181),
                  //                               fontFamily: "Montserrat",
                  //                               fontWeight: FontWeight.w600,
                  //                               letterSpacing: 1,
                  //                             )),
                  //                         title: Text(
                  //                             visiblityAccess[index]
                  //                                 .title
                  //                                 .toString(), //818181
                  //                             style: TextStyle(
                  //                               color: Color(0xFF6790D3),
                  //                               fontFamily: "Montserrat",
                  //                               fontWeight: FontWeight.w600,
                  //                               letterSpacing: 1,
                  //                             )),
                  //                         value: visiblityAccess[index]
                  //                             .value
                  //                             .toString(),
                  //                         activeColor: Colors.blue,
                  //                         onChanged: (value) {
                  //                           Get.back();
                  //                           setState(() {
                  //                             selected = value.toString();
                  //                           });
                  //                           print(value.toString().toString());
                  //                           // setState(() {
                  //                           //   groupValue[index][index] =
                  //                           //       value.toString();
                  //                           //   selectAnswers?[index] =
                  //                           //       value.toString();
                  //                           // });

                  //                           //print(selectAnswers.toString());
                  //                         },
                  //                       );
                  //                     }));
                  //           }));
                  //     },
                  //     icon: Icon(Icons.visibility)),
                  // Text(
                  //     "${selected.toString() == "family_other" ? "visible to family and other" : "Only visible to ${selected.capitalizeFirst.toString()}"}",
                  //     style: TextStyle(
                  //       color: Color(0xFF818181),
                  //       fontFamily: "Montserrat",
                  //       fontWeight: FontWeight.w600,
                  //       letterSpacing: 1,
                  //     )),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ElevatedButton(
                      style: ButtonStyle(
                          backgroundColor:
                              MaterialStateProperty.all(Colors.green.shade600),
                          shape: MaterialStateProperty.all(StadiumBorder())),
                      onPressed: () async {
                        if (childId.isEmpty) {
                          Constant.showSnackbar(msg: "Please Select Child");
                        } else {
                          Overlay.of(context)!.insert(loader!);
                          print(childId.toList().toString());

                          uploadAlbum({
                            "action": Get.parameters['action'],
                            "content_id": [
                              '${Get.parameters['content_id'].toString()}'
                            ],
                            "to_child_id": childId.toList(),
                            "album_id": Get.parameters['albumID']
                          }, loader, context);
                          //validation(loader, Get.arguments, context);
                        }

                        //validation(loader, context);
                      },
                      child: Text("Sync",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                          )),
                    ),
                  ),
                ],
              ),
            );
          }),
    );
  }
}
// To parse this JSON data, do
//
//     final signUp = signUpFromJson(jsonString);
