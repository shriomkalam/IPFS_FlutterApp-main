import 'dart:convert';
import 'dart:developer';

import 'package:chip_list/chip_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/Constant/ConstantDetail.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:share_plus/share_plus.dart';

import '../../../Api_Repository/ApiRepository.dart';
import '../../../Constant/LoaderClass.dart';

import '../UserChildrens/UserChildrens.dart';

class SelectChildAndGivePermision extends StatefulWidget {
  const SelectChildAndGivePermision({Key? key}) : super(key: key);

  @override
  State<SelectChildAndGivePermision> createState() =>
      _SelectChildAndGivePermisionState();
}

class _SelectChildAndGivePermisionState
    extends State<SelectChildAndGivePermision> {
  TextEditingController addTag = TextEditingController();
  int _currentIndex = 0;
  List<String> permissionOptions = [
    'Admin',
    'Read Only',
  ];

  List<String> groupOptions = [
    'Family',
    'Followers',
  ];
  List childId = [];
  MyController controller = Get.put(MyController());
  OverlayEntry? loader;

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
    Future.delayed(Duration(milliseconds: 50)).then((value) => getChildrens());
  }

  void getInvitationLink(var modal, var loader) {
    ApiRepository().getInvitationLing(modal).then((value) {
      Loader.hideLoader(loader);
      if (value != null) {
        log(value.body.toString());
        var jsonData = jsonDecode(value.body);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Share.share(jsonData['data']);
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context);
    void validation(var loader, var context) {
      print(childId.toList());
      print(controller.gendercurrentIndex.value.gendercurrentIndex);
      print(controller.relationcurrentIndex.value.relationcurrentIndex);
      String group = "", permission = "";
      if (controller.gendercurrentIndex.value.gendercurrentIndex == 0) {
        group = "family";
      } else if (controller.gendercurrentIndex.value.gendercurrentIndex == 1) {
        group = "followers";
      }

      if (controller.relationcurrentIndex.value.relationcurrentIndex == 0) {
        permission = "admin";
      } else if (controller.relationcurrentIndex.value.relationcurrentIndex ==
          1) {
        permission = "read_only";
      }

      print(group.toString());
      print(permission.toString());
      getInvitationLink({
        "childs_id": childId.toList(),
        "relation_id": Get.parameters['relationId'],
        "permission": permission.toString(), //admin,  read_only
        "group": group.toString() //family, followers
      }, loader);
    }
    /*
      "date" : "2022-08-08",//required
        "childs_id" : [1,9],//required
        "visible" : "",//required

        "content" : "image",//
        "thumb" : "image",//
        "duration" : "200",//
        "description" : "jsdfhjsgfs sdjkfhsd jksdfhsd jksdfh sdfkhsfd"//
    */

    Widget body() {
      var visiblityAccess;
      return SingleChildScrollView(
        child: Container(
          height: height * 0.8,
          width: width,
          //color: Colors.green,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  // color: Colors.red,
                  child: Column(
                    children: [
                      Container(
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Text("Select Child's",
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
                              if (Get.parameters['childId'].toString() ==
                                  controller.userChildrens.value
                                      .userChildrens?[index].childs_id
                                      .toString()) {
                                print("controller.updateIsChecked $index");
                                // if (controller.userChildrens.value
                                //         .userChildrens?[index].isExpire !=
                                //     "expire") {
                                controller.updateIsChecked(true, index);
                                childId.add(controller.userChildrens.value
                                    .userChildrens?[index].childs_id);
                                // }
                              }
                              return ListTile(
                                  minVerticalPadding: 0,
                                  visualDensity: VisualDensity.comfortable,
                                  minLeadingWidth: 10,
                                  horizontalTitleGap: 15,
                                  leading: const Image(
                                      image: AssetImage(
                                          "assets/images/userPic.png")),
                                  trailing: Obx(() {
                                    return

                                        // controller.userChildrens.value
                                        //             .userChildrens?[index].isExpire
                                        //             .toString() ==
                                        //         "expire"
                                        //     ? Text(
                                        //         "Plan Expired",
                                        //         maxLines: 1,
                                        //         style: const TextStyle(
                                        //           color: Colors.red,
                                        //           fontFamily: "Montserrat",
                                        //           fontWeight: FontWeight.w600,
                                        //         ),
                                        //       )
                                        //     :

                                        Checkbox(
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
                                                    "child id ${controller.userChildrens.value.userChildrens?[index].childs_id}");
                                                controller.updateIsChecked(
                                                    checked, index);
                                                childId.add(controller
                                                    .userChildrens
                                                    .value
                                                    .userChildrens?[index]
                                                    .childs_id);
                                                // _dialogue(width, list[index], checked, index);
                                              } else {
                                                childId.remove(controller
                                                    .userChildrens
                                                    .value
                                                    .userChildrens?[index]
                                                    .childs_id);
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
                                  subtitle: Obx(() {
                                    return Text(
                                      "${controller.userChildrens.value.userChildrens?[index].old_birth_date.toString()}  ${controller.userChildrens.value.userChildrens?[index].isExpire.toString() == "expire" ? '(Plan Expired)' : ''}",
                                    );
                                  }));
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
                Container(
                  margin: EdgeInsets.symmetric(vertical: 20),
                  // color: Colors.orange,
                  child: Column(children: [
                    Container(
                      alignment: Alignment.centerLeft,
                      width: width,
                      //  color: Colors.limeAccent,
                      child: const Text(
                        "Group",
                        style: TextStyle(
                            color: Color(0xFF818181),
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                            fontSize: 18),
                      ),
                    ),
                    SizedBox(
                        width: width,
                        // color: Colors.deepPurple,
                        child: Obx((() {
                          return ChipList(
                            spacing: 10,

                            axis: Axis.horizontal,
                            style: TextStyle(
                              color: Color(0xFF818181),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1,
                            ),
                            // shouldWrap: true,
                            listOfChipNames: groupOptions,
                            activeBgColorList: const [Color(0xFFFFADAD)],
                            inactiveBgColorList: [Colors.grey.shade50],
                            // activeTextColorList: [],
                            inactiveTextColorList: const [Color(0xFFA1A1A1)],
                            // activeBorderColorList: [],
                            inactiveBorderColorList: [Colors.grey.shade200],
                            listOfChipIndicesCurrentlySeclected: [
                              controller
                                  .gendercurrentIndex.value.gendercurrentIndex!
                            ], ////read_only admin'
                            //family',
                            // 'followers',
                            extraOnToggle: (val) {
                              print(val.toString());
                              controller.updategendercurrentIndex(val);
                            },
                          );
                        })))
                  ]),
                ),
                Container(
                  // color: Colors.orange,
                  child: Column(children: [
                    Container(
                      alignment: Alignment.centerLeft,
                      width: width,
                      // color: Colors.red,
                      child: const Text(
                        "Permission",
                        style: TextStyle(
                            color: Color(0xFF818181),
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                            fontSize: 18),
                      ),
                    ),
                    SizedBox(
                        width: width,
                        // color: Colors.deepPurple,
                        child: Obx(() {
                          return ChipList(
                              spacing: 10,
                              style: TextStyle(
                                color: Color(0xFF818181),
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1,
                              ),
                              axis: Axis.horizontal,
                              listOfChipNames: permissionOptions,
                              activeBgColorList: const [Color(0xFFFFADAD)],
                              inactiveBgColorList: [Colors.grey.shade50],
                              // activeTextColorList: [],
                              inactiveTextColorList: const [Color(0xFFA1A1A1)],
                              // activeBorderColorList: [],
                              inactiveBorderColorList: [Colors.grey.shade200],
                              listOfChipIndicesCurrentlySeclected: [
                                controller.relationcurrentIndex.value
                                    .relationcurrentIndex!
                              ],
                              extraOnToggle: (val) {
                                controller.updaterelationcurrentIndex(val);
                              });
                        }))
                  ]),
                ),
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
        title: const Text("Setting",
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
                        // Get.to(UploadWithMultiChilds());
                        // uploadAlbumList.clear();
                        // List files = [];

                        // var groupByDate = groupBy(data!, (obj) {
                        //   Map d = obj as Map;
                        //   return d['date'].toString();
                        // });

                        // groupByDate.forEach((key, value) {

                        //   files.add(value);
                        // });

                        // for (var i = 0; i < files.length; i++) {
                        //  Map details = {
                        //     "childs_id": Shared.pref?.getString("childid"),
                        //     "date": "${files[i].first['date'].toString()}",
                        //     "description":
                        //         "${albumDescriptionControllers?[i].text.toString() ?? " "}",
                        //     "visible": "$selected",
                        //     "content": files[i],
                        //     "tags": tagListId?[i]
                        //   };
                        //   uploadAlbumList.add(details);
                        // }
                        if (childId.isEmpty) {
                          Constant.showSnackbar(msg: "Please Select Child");
                        } else {
                          //  print(Get.arguments.toString());

                          validation(loader, context);
                        }

                        // validation(loader, uploadAlbumList, context);
                      },
                      child: Text("Invite",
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
