import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sim_country_code/flutter_sim_country_code.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/Api_Repository/ApiRepository.dart';
import 'package:ipfs_family_album/UserProfile/ProfileMenu/Menu.dart';
import 'package:network_to_file_image/network_to_file_image.dart';

import '../../Constant/ConstantDetail.dart';
import '../../Constant/LoaderClass.dart';
import '../../StateManagement/MyController.dart';
import '../AddAlbum/UserChildsWithPet.dart';
import '../UserTimeline.dart';
import '../uploadAlbum/AccessVisiblity.dart';
import 'ChildProfileDetail.dart';
import 'package:path/path.dart' as path;

class ChildAndPetsProfile extends StatelessWidget {
  ChildAndPetsProfile({Key? key}) : super(key: key);
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  TextEditingController addOther = TextEditingController();
  MyController controller = Get.put(MyController());
  OverlayEntry? loader;

  void addOthers(var name, var loader, childId, childType, id) {
    ApiRepository().addOthers({"name": name.toString().trim()}).then((value) {
      if (value != null) {
        log(value.toString());
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);

            ApiRepository().getChildProfile(id, childType).then((value) {
              controller.updateuserchildProfileDetail(null);
              Loader.hideLoader(loader);
              if (value != null) {
                var jsonData = jsonDecode(value);
                log(jsonData.toString());
                if (jsonData['message'].toString() == "Unauthenticated.") {
                  Get.offAllNamed("/Login");
                } else {
                  if (jsonData['status'] == 200 &&
                      jsonData['success'] == true) {
                    ChildProfileDetail childProfileDetail =
                        ChildProfileDetail.fromJson(jsonData);
                    controller.updateuserchildProfileDetail(childProfileDetail);
                  } else {
                    Constant.showSnackbar(msg: jsonData['message']);
                  }
                }
              } else {
                Constant.showSnackbar(msg: "No Internet connection");
              }
            });

            Loader.hideLoader(loader);
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void getChildProfile(var childId, var childType, loader) {
    controller.updateuserchildProfileDetail(null);

    ApiRepository().getChildProfile(childId, childType).then((value) {
      if (value != null) {
        Loader.hideLoader(loader);
        var jsonData = jsonDecode(value);
        print("modal is $childId ");
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            ChildProfileDetail childProfileDetail =
                ChildProfileDetail.fromJson(jsonData);
            controller.updateuserchildProfileDetail(childProfileDetail);
            log(jsonData.toString());
            // childProfileDetail.childProfile.m
            Shared.pref?.setBool(
                "permission", childProfileDetail.childProfile.editOption);
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void changePermission(var modal, var loader) {
    ApiRepository().changePermission(modal).then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);

            getChildProfile(Shared.pref?.getString("id"),
                Shared.pref?.getString("type"), loader);
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
            Loader.hideLoader(loader);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
        Loader.hideLoader(loader);
      }
    });
  }

  File fileFromDocsDir(String filename) {
    //log("filename $filename  and appDocsDir!.path ${appDocsDir!.path}");
    String pathName = path.join(
        appDocsDir!.path, filename.toString().split("/").last.toString());
    return File(pathName);
  }

  NetworkToFileImage getImages(var url) {
    print(url);
    // if (url.toString().endsWith("mp4")) {
    //   return getVideo(url.toString());
    // } else
    //   // log(url.toString());
    return NetworkToFileImage(
      url: "${url}",
      file: fileFromDocsDir("${url.toString()}"),
      debug: true,
    );
  }

  void childRemove(childID, childType) {
    ApiRepository().childRemove(childID, childType).then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        log(value.toString());
        Loader.hideLoader(loader!);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            Shared.pref?.remove("id");
            Future.delayed(Duration(seconds: 1))
                .then((value) => Get.offAllNamed("/UserTimeline"));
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

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context);
    Widget body() {
      return Container(
        //  color: Colors.red,
        margin: EdgeInsets.all(2),
        height: height * 0.8,
        width: width,
        child: Column(
          children: [
            Container(
                height: height * 0.1,
                // color: Colors.blue,
                alignment: Alignment.center,
                child: Obx(() {
                  return ListTile(
                    minVerticalPadding: 0,
                    visualDensity: VisualDensity.comfortable,
                    minLeadingWidth: 10,
                    horizontalTitleGap: 20,

                    leading: GestureDetector(
                      onTap: () {
                        Get.toNamed("/ChildProfileView");
                      },
                      child: Stack(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.transparent,
                            foregroundImage: getImages(controller
                                .userchildProfileDetail
                                .value
                                .childProfileDetail
                                ?.childProfile
                                .icon),
                          ),
                          Positioned(
                            bottom: 0.5,
                            left: 21,
                            child: Visibility(
                              visible: controller
                                      .userchildProfileDetail
                                      .value
                                      .childProfileDetail
                                      ?.childProfile
                                      .isPremium !=
                                  'free',
                              child: Image(
                                image: AssetImage("assets/images/premium.png"),
                                height: 15,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    title: Text(
                      controller.userchildProfileDetail.value.childProfileDetail
                              ?.childProfile.name.capitalizeFirst
                              .toString()
                              .toString() ??
                          "",
                      maxLines: 1,
                      style: const TextStyle(
                        color: Color(0xFF33568F),
                        fontFamily: "Montserrat",
                        letterSpacing: 0.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ), //
                    trailing: Visibility(
                      visible: controller
                                  .userchildProfileDetail
                                  .value
                                  .childProfileDetail
                                  ?.childProfile
                                  .editOption ==
                              true
                          ? true
                          : false,
                      child: controller.userchildProfileDetail.value
                                  .childProfileDetail?.childProfile.isExpire
                                  .toString() ==
                              "expire"
                          ? Text(
                              "Plan Expired",
                              maxLines: 1,
                              style: const TextStyle(
                                color: Colors.red,
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Get.toNamed("/ChildProfileEdit");
                                  },
                                  child: Text(
                                    "Edit",
                                    //"${(Shared.pref?.getString("firstName") == "null") ? "Unamed" : "${Shared.pref?.getString("firstName")}"} ${Shared.pref?.getString("lastName") == "null" ? " " : "${Shared.pref?.getString("lastName")}"}",
                                    style: const TextStyle(
                                      color: Color(0xFF33568F),
                                      fontFamily: "Montserrat",
                                      letterSpacing: 0.5,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Get.defaultDialog(
                                        barrierDismissible: false,
                                        radius: 10,
                                        contentPadding: EdgeInsets.all(0),
                                        actions: [
                                          Container(
                                            margin: EdgeInsets.all(5),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                FlatButton(
                                                    onPressed: () {
                                                      Get.back();
                                                      Overlay.of(context)!
                                                          .insert(loader!);
                                                      childRemove(
                                                          controller
                                                              .userchildProfileDetail
                                                              .value
                                                              .childProfileDetail
                                                              ?.childProfile
                                                              .childsId,
                                                          controller
                                                              .userchildProfileDetail
                                                              .value
                                                              .childProfileDetail
                                                              ?.childProfile
                                                              .type);
                                                    },
                                                    child: Text(
                                                      "YES",
                                                      style: TextStyle(
                                                          color:
                                                              Color(0xFF818181),
                                                          fontFamily:
                                                              "Montserrat",
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          letterSpacing: 1,
                                                          fontSize: 18),
                                                    )),
                                                FlatButton(
                                                    onPressed: () {
                                                      Get.back();
                                                    },
                                                    child: Text(
                                                      "NO",
                                                      style: TextStyle(
                                                          color:
                                                              Color(0xFF818181),
                                                          fontFamily:
                                                              "Montserrat",
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          letterSpacing: 1,
                                                          fontSize: 18),
                                                    ))
                                              ],
                                            ),
                                          )
                                        ],
                                        titlePadding: EdgeInsets.all(0),
                                        title: "",
                                        content: Container(
                                          //color: Colors.yellow,
                                          // height: constraints
                                          //         .maxHeight *
                                          //     0.15,
                                          // width: constraints
                                          //         .maxWidth *
                                          //     0.9,
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Container(
                                                // color:
                                                // Colors.pink,
                                                // width: constraints
                                                //         .maxWidth *
                                                //     0.7,
                                                padding: EdgeInsets.all(5),
                                                child: Text(
                                                  "You will be unable to manage or access this album. If all admins delete this album, this album will no longer be able to update and add followers.",
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                      color: Color(0xFF6790D3),
                                                      fontFamily: "Montserrat",
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      letterSpacing: 1,
                                                      fontSize: 14),
                                                ),
                                              )
                                            ],
                                          ),
                                        ));
                                  },
                                  child: Text(
                                    "Remove",
                                    //"${(Shared.pref?.getString("firstName") == "null") ? "Unamed" : "${Shared.pref?.getString("firstName")}"} ${Shared.pref?.getString("lastName") == "null" ? " " : "${Shared.pref?.getString("lastName")}"}",
                                    style: const TextStyle(
                                      color: Color(0xFF33568F),
                                      fontFamily: "Montserrat",
                                      letterSpacing: 0.5,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                    ),
                    subtitle: Text(
                      controller.userchildProfileDetail.value.childProfileDetail
                              ?.childProfile.oldBirthDate.capitalizeFirst
                              .toString()
                              .toString() ??
                          ".....",
                      style: const TextStyle(
                        color: Color(0xFF818181),
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                })),
            Card(
                child: ListTile(
                    onTap: (() {}),
                    minVerticalPadding: 0,
                    visualDensity: VisualDensity.comfortable,
                    minLeadingWidth: 10,
                    horizontalTitleGap: 20,
                    title: Text(
                      "Visit History",
                      maxLines: 1,
                      style: const TextStyle(
                        color: Color(0xFF33568F),
                        fontFamily: "Montserrat",
                        letterSpacing: 0.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ), //
                    trailing: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Color(0xFF818181),
                      size: 18,
                    ))),
            Expanded(
              child: Container(
                // color: Colors.amber,
                child: ListView(
                  children: [
                    Container(
                        alignment: Alignment.centerLeft,
                        child: Obx(() {
                          return ExpansionTile(
                            initiallyExpanded: true,
                            childrenPadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 0),
                            onExpansionChanged: (v) {},
                            tilePadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 0),
                            // leading: SizedBox(
                            //   width: 5,
                            //   child: VerticalDivider(
                            //     color: Colors.orange,
                            //     thickness: 2.5,
                            //     endIndent: 10,
                            //     indent: 10,
                            //   ),
                            // ),
                            title: Text("Family",
                                textAlign: TextAlign.left,
                                style: const TextStyle(
                                  color: Color(0xFF818181),
                                  fontFamily: "Montserrat",
                                  fontWeight: FontWeight.w600,
                                )),
                            children:
                                controller
                                        .userchildProfileDetail
                                        .value
                                        .childProfileDetail
                                        ?.childProfile
                                        .members
                                        .map(
                                          (member) => Visibility(
                                            visible: member.group.toString() ==
                                                    "family"
                                                ? true
                                                : false,
                                            child: ListTile(
                                              onTap: () {
                                                print(member.toJson());
                                                print(int.parse(Shared.pref
                                                        ?.getString("userId") ??
                                                    ""));

                                                if (((int.parse(Shared.pref
                                                            ?.getString(
                                                                "userId")
                                                            .toString() ??
                                                        "") ==
                                                    member.memberId))) {
                                                } else {
                                                  if (((int.parse(Shared.pref
                                                                  ?.getString(
                                                                      "userId")
                                                                  .toString() ??
                                                              "") !=
                                                          member.memberId &&
                                                      controller
                                                              .userchildProfileDetail
                                                              .value
                                                              .childProfileDetail
                                                              ?.childProfile
                                                              .permission
                                                              .toString() ==
                                                          "admin"))) {
                                                    controller
                                                        .updateuserChildAlbumvisiblitySelected(
                                                            member.permission
                                                                .toString());
                                                    Get.bottomSheet(BottomSheet(
                                                        enableDrag: false,
                                                        onClosing: () {},
                                                        builder: (cnt) {
                                                          return Container(
                                                              color:
                                                                  Colors.white,
                                                              width: width,
                                                              height:
                                                                  height * 0.3,
                                                              child: Column(
                                                                children: [
                                                                  ListTile(
                                                                    title: Text(
                                                                      "Change Permission",
                                                                      maxLines:
                                                                          1,
                                                                      style:
                                                                          const TextStyle(
                                                                        color: Color(
                                                                            0xFF6790D3),
                                                                        fontFamily:
                                                                            "Montserrat",
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Expanded(
                                                                    child: ListView.builder(
                                                                        shrinkWrap: true,
                                                                        itemCount: permissionVisiblityAccess.length,
                                                                        itemBuilder: (cnt, visiblityindex) {
                                                                          return Obx(
                                                                              () {
                                                                            return RadioListTile(
                                                                              contentPadding: EdgeInsets.zero,
                                                                              isThreeLine: false,
                                                                              visualDensity: VisualDensity.comfortable,
                                                                              groupValue: controller.visiblitySelected.value.visiblitySelected.toString(),
                                                                              title: Text(permissionVisiblityAccess[visiblityindex].title.toString(), //818181
                                                                                  style: TextStyle(
                                                                                    color: Color(0xFF6790D3),
                                                                                    fontFamily: "Montserrat",
                                                                                    fontWeight: FontWeight.w600,
                                                                                    letterSpacing: 1,
                                                                                  )),
                                                                              value: permissionVisiblityAccess[visiblityindex].value.toString(),
                                                                              activeColor: Colors.blue,
                                                                              onChanged: (value) {
                                                                                print(value.toString());
                                                                                controller.updateuserChildAlbumvisiblitySelected(value);
                                                                                Get.back();
                                                                                // print(controller.albumDetail.value.albumDetail?[index].id);
                                                                                Overlay.of(context)!.insert(loader!);
                                                                                changePermission({
                                                                                  "childs_id": controller.userchildProfileDetail.value.childProfileDetail?.childProfile.childsId.toString(),
                                                                                  "member_id": member.memberId.toString(),
                                                                                  "group": member.group.toString(),
                                                                                  "permission": value.toString(),
                                                                                  "relation_id": ""
                                                                                }, loader);

                                                                                //print(selectAnswers.toString());
                                                                              },
                                                                            );
                                                                            ;
                                                                          });
                                                                        }),
                                                                  ),
                                                                ],
                                                              ));
                                                        })).then((value) {});
                                                  }
                                                }
                                              },
                                              contentPadding: EdgeInsets.zero,
                                              minVerticalPadding: 0,

                                              visualDensity:
                                                  VisualDensity.comfortable,

                                              horizontalTitleGap: 5,
                                              trailing: Text(
                                                (member.relation != null)
                                                    ? member.relation.toString()
                                                    : "",
                                                style: const TextStyle(
                                                  color: Color(0xFF818181),
                                                  fontFamily: "Montserrat",
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              // leading: const Image(
                                              //     image: AssetImage("assets/images/userPic.png")),
                                              title: Text(
                                                member.name.toString() == " "
                                                    ? "Unamed"
                                                    : member
                                                        .name.capitalizeFirst
                                                        .toString(),
                                                maxLines: 1,
                                                style: const TextStyle(
                                                  color: Color(0xFF6790D3),
                                                  fontFamily: "Montserrat",
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ), //

                                              subtitle: Text(
                                                (member.permission
                                                            .capitalizeFirst
                                                            .toString() ==
                                                        "Read_only")
                                                    ? "Read Only "
                                                    : member.permission
                                                        .capitalizeFirst
                                                        .toString(),
                                                style: const TextStyle(
                                                  color: Color(0xFF818181),
                                                  fontFamily: "Montserrat",
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ),
                                        )
                                        .toList() ??
                                    [],
                          );
                        })),
                    Container(
                        alignment: Alignment.centerLeft,
                        child: Obx(() {
                          return ExpansionTile(
                            initiallyExpanded: true,
                            childrenPadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 0),
                            onExpansionChanged: (v) {},
                            tilePadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 0),
                            // leading: SizedBox(
                            //   width: 5,
                            //   child: VerticalDivider(
                            //     color: Colors.orange,
                            //     thickness: 2.5,
                            //     endIndent: 10,
                            //     indent: 10,
                            //   ),
                            // ),
                            title: Text("Followers",
                                textAlign: TextAlign.left,
                                style: const TextStyle(
                                  color: Color(0xFF818181),
                                  fontFamily: "Montserrat",
                                  fontWeight: FontWeight.w600,
                                )),
                            children:
                                controller
                                        .userchildProfileDetail
                                        .value
                                        .childProfileDetail
                                        ?.childProfile
                                        .members
                                        .map(
                                          (member) => Visibility(
                                            visible: member.group.toString() ==
                                                    "followers"
                                                ? true
                                                : false,
                                            child: ListTile(
                                              onTap: () {
                                                if (((int.parse(Shared.pref
                                                            ?.getString(
                                                                "userId")
                                                            .toString() ??
                                                        "") ==
                                                    member.memberId))) {
                                                } else {
                                                  if (((int.parse(Shared.pref
                                                                  ?.getString(
                                                                      "userId")
                                                                  .toString() ??
                                                              "") !=
                                                          member.memberId &&
                                                      controller
                                                              .userchildProfileDetail
                                                              .value
                                                              .childProfileDetail
                                                              ?.childProfile
                                                              .permission
                                                              .toString() ==
                                                          "admin"))) {
                                                    controller
                                                        .updateuserChildAlbumvisiblitySelected(
                                                            member.permission
                                                                .toString());
                                                    Get.bottomSheet(BottomSheet(
                                                        enableDrag: false,
                                                        onClosing: () {},
                                                        builder: (cnt) {
                                                          return Container(
                                                              color:
                                                                  Colors.white,
                                                              width: width,
                                                              height:
                                                                  height * 0.3,
                                                              child: Column(
                                                                children: [
                                                                  ListTile(
                                                                    title: Text(
                                                                      "Change Permission",
                                                                      maxLines:
                                                                          1,
                                                                      style:
                                                                          const TextStyle(
                                                                        color: Color(
                                                                            0xFF6790D3),
                                                                        fontFamily:
                                                                            "Montserrat",
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Expanded(
                                                                    child: ListView.builder(
                                                                        shrinkWrap: true,
                                                                        itemCount: permissionVisiblityAccess.length,
                                                                        itemBuilder: (cnt, visiblityindex) {
                                                                          return Obx(
                                                                              () {
                                                                            return RadioListTile(
                                                                              contentPadding: EdgeInsets.zero,
                                                                              isThreeLine: false,
                                                                              visualDensity: VisualDensity.comfortable,
                                                                              groupValue: controller.visiblitySelected.value.visiblitySelected.toString(),
                                                                              title: Text(permissionVisiblityAccess[visiblityindex].title.toString(), //818181
                                                                                  style: TextStyle(
                                                                                    color: Color(0xFF6790D3),
                                                                                    fontFamily: "Montserrat",
                                                                                    fontWeight: FontWeight.w600,
                                                                                    letterSpacing: 1,
                                                                                  )),
                                                                              value: permissionVisiblityAccess[visiblityindex].value.toString(),
                                                                              activeColor: Colors.blue,
                                                                              onChanged: (value) {
                                                                                print(value.toString());
                                                                                controller.updateuserChildAlbumvisiblitySelected(value);
                                                                                Get.back();
                                                                                // print(controller.albumDetail.value.albumDetail?[index].id);
                                                                                Overlay.of(context)!.insert(loader!);
                                                                                changePermission({
                                                                                  "childs_id": controller.userchildProfileDetail.value.childProfileDetail?.childProfile.childsId.toString(),
                                                                                  "member_id": member.memberId.toString(),
                                                                                  "group": member.group.toString(),
                                                                                  "permission": value.toString(),
                                                                                  "relation_id": ""
                                                                                }, loader);

                                                                                //print(selectAnswers.toString());
                                                                              },
                                                                            );
                                                                            ;
                                                                          });
                                                                        }),
                                                                  ),
                                                                ],
                                                              ));
                                                        })).then((value) {});
                                                  }
                                                }
                                              },
                                              contentPadding: EdgeInsets.zero,
                                              minVerticalPadding: 0,

                                              visualDensity:
                                                  VisualDensity.comfortable,

                                              horizontalTitleGap: 5,
                                              trailing: Text(
                                                (member.relation != null)
                                                    ? member.relation.toString()
                                                    : "",
                                                style: const TextStyle(
                                                  color: Color(0xFF818181),
                                                  fontFamily: "Montserrat",
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              // leading: const Image(
                                              //     image: AssetImage("assets/images/userPic.png")),
                                              title: Text(
                                                member.name.toString() == " "
                                                    ? "Unamed"
                                                    : member
                                                        .name.capitalizeFirst
                                                        .toString(),
                                                maxLines: 1,
                                                style: const TextStyle(
                                                  color: Color(0xFF6790D3),
                                                  fontFamily: "Montserrat",
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ), //

                                              subtitle: Text(
                                                (member.permission
                                                            .capitalizeFirst
                                                            .toString() ==
                                                        "Read_only")
                                                    ? "Read Only "
                                                    : member.permission
                                                        .capitalizeFirst
                                                        .toString(),
                                                style: const TextStyle(
                                                  color: Color(0xFF818181),
                                                  fontFamily: "Montserrat",
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ),
                                        )
                                        .toList() ??
                                    [],
                          );
                        })),
                    Container(
                      width: width,
                      height: height * 0.3,
                      // color: Colors.blue,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ListTile(
                            // leading: SizedBox(
                            //   width: 5,
                            //   child: VerticalDivider(
                            //     color: Colors.orange,
                            //     thickness: 2.5,
                            //     endIndent: 10,
                            //     indent: 10,
                            //   ),
                            // ),
                            title: Text("Invite",
                                textAlign: TextAlign.left,
                                style: const TextStyle(
                                  color: Color(0xFF6790D3),
                                  fontFamily: "Montserrat",
                                  fontWeight: FontWeight.w600,
                                )),

                            // children: controller.userchildProfileDetail.value
                            //         .childProfileDetail?.childProfile.members
                            //         .map(
                            //           (member) => ListTile(
                            //             contentPadding: EdgeInsets.zero,
                            //             minVerticalPadding: 0,

                            //             visualDensity:
                            //                 VisualDensity.comfortable,

                            //             horizontalTitleGap: 5,
                            //             trailing: Text(
                            //               member.relation.capitalizeFirst
                            //                   .toString(),
                            //               style: const TextStyle(
                            //                 color: Color(0xFF818181),
                            //                 fontFamily: "Montserrat",
                            //                 fontWeight: FontWeight.w600,
                            //               ),
                            //             ),
                            //             // leading: const Image(
                            //             //     image: AssetImage("assets/images/userPic.png")),
                            //             title: Text(
                            //               member.name.toString() == " "
                            //                   ? "Unamed"
                            //                   : member.name.toString(),
                            //               maxLines: 1,
                            //               style: const TextStyle(
                            //                 color: Color(0xFF6790D3),
                            //                 fontFamily: "Montserrat",
                            //                 fontWeight: FontWeight.w600,
                            //               ),
                            //             ), //

                            //             subtitle: Text(
                            //               member.permission.capitalizeFirst
                            //                   .toString(),
                            //               style: const TextStyle(
                            //                 color: Color(0xFF818181),
                            //                 fontFamily: "Montserrat",
                            //                 fontWeight: FontWeight.w600,
                            //               ),
                            //             ),
                            //           ),
                            //         )
                            //         .toList() ??
                            //     [],
                          ),
                          Obx(() {
                            return Expanded(
                              child: GridView.builder(
                                  itemCount: controller
                                          .userchildProfileDetail
                                          .value
                                          .childProfileDetail
                                          ?.childProfile
                                          .relations
                                          .length ??
                                      0,
                                  scrollDirection: Axis.horizontal,
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 1,
                                          crossAxisSpacing: 0,
                                          mainAxisSpacing: 0),
                                  itemBuilder: (cnt, index) {
                                    return GestureDetector(
                                      onTap: () {
                                        print(controller
                                            .userchildProfileDetail
                                            .value
                                            .childProfileDetail!
                                            .childProfile
                                            .childsId
                                            .toString());
                                        print(controller
                                            .userchildProfileDetail
                                            .value
                                            .childProfileDetail!
                                            .childProfile
                                            .relations[index]
                                            .id
                                            .toString());
                                        Get.toNamed(
                                            "/SelectChildAndGivePermision",
                                            parameters: {
                                              "childId": controller
                                                  .userchildProfileDetail
                                                  .value
                                                  .childProfileDetail!
                                                  .childProfile
                                                  .childsId
                                                  .toString(),
                                              "relationId": controller
                                                  .userchildProfileDetail
                                                  .value
                                                  .childProfileDetail!
                                                  .childProfile
                                                  .relations[index]
                                                  .id
                                                  .toString()
                                            });
                                      },
                                      child: Card(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.add,
                                              color: Color(0xFF6790D3),
                                            ),
                                            SizedBox(
                                              height: 5,
                                            ),
                                            Text(
                                                controller
                                                        .userchildProfileDetail
                                                        .value
                                                        .childProfileDetail
                                                        ?.childProfile
                                                        .relations[index]
                                                        .name ??
                                                    "",
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                  color: Color(0xFF6790D3),
                                                  fontFamily: "Montserrat",
                                                  fontWeight: FontWeight.w600,
                                                )),
                                          ],
                                        ),
                                      ),
                                    );
                                  }),
                            );
                          }),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                addOther.clear();
                                Get.defaultDialog(
                                    barrierDismissible: false,
                                    title: "Add Other",
                                    titleStyle: const TextStyle(
                                      color: Color(0xFF6790D3),
                                      fontFamily: "Montserrat",
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 1,
                                    ),
                                    content: Container(
                                      height: height * 0.1,
                                      width: width,
                                      // color:
                                      //     Colors.yellowAccent,
                                      child: Column(
                                        children: [
                                          TextField(
                                              autofocus: false,
                                              keyboardType: TextInputType.text,
                                              inputFormatters: [
                                                FilteringTextInputFormatter
                                                    .allow(RegExp("[a-zA-z ]")),
                                                FilteringTextInputFormatter
                                                    .deny(RegExp(
                                                        "[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]")),
                                              ],
                                              maxLength: 20,
                                              // obscureText: isPassword,
                                              controller: addOther,
                                              decoration: const InputDecoration(
                                                  counter: Offstage(),
                                                  border: InputBorder.none,
                                                  fillColor: Color(0xfff3f3f4),
                                                  filled: true)),
                                          // Expanded(
                                          //     child: Obx(() {
                                          //   return ListView
                                          //       .builder(
                                          //           itemCount: controller
                                          //                   .addAlbumuploadTag
                                          //                   .value
                                          //                   .addAlbumuploadTag
                                          //                   ?.length ??
                                          //               0,
                                          //           shrinkWrap:
                                          //               true,
                                          //           itemBuilder:
                                          //               ((context,
                                          //                   dataindex) {
                                          //             return

                                          //             ListTile(
                                          //               onTap:
                                          //                   () {
                                          //                 tagList?[index].add(controller.addAlbumuploadTag.value.addAlbumuploadTag?[dataindex]);
                                          //                 tagListId?[index].add(controller.addAlbumuploadTagID.value.addAlbumuploadTagID?[dataindex]);
                                          //                 print(controller.addAlbumuploadTagID.value.addAlbumuploadTagID?[0].toString());
                                          //                 Get.back();
                                          //                 setState(() {});
                                          //               },
                                          //               title:
                                          //                   Text(
                                          //                 "${controller.addAlbumuploadTag.value.addAlbumuploadTag?[dataindex]}",
                                          //                 style:
                                          //                     TextStyle(
                                          //                   color: Color(0xFF818181),
                                          //                   fontFamily: "Montserrat",
                                          //                   fontWeight: FontWeight.w600,
                                          //                   letterSpacing: 1,
                                          //                 ),
                                          //               ),
                                          //             );
                                          //           }));
                                          // }))
                                        ],
                                      ),
                                    ),
                                    actions: [
                                      Container(
                                        width: width,
                                        // color: Colors.red,
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: TextButton(
                                                  onPressed: () {
                                                    Get.back();
                                                  },
                                                  child: const Text(
                                                    "Cancel",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xFF818181)),
                                                  )),
                                            ),
                                            Expanded(
                                              child: TextButton(
                                                  onPressed: () {
                                                    if (addOther.text.isEmpty) {
                                                      Constant.showSnackbar(
                                                          msg:
                                                              "You didn't enter anything");
                                                    } else {
                                                      // controller
                                                      //     .updaterelationoptions(
                                                      //         addOther
                                                      //             .text
                                                      //             .toString());
                                                      // relationoptions
                                                      //     .add(addOther
                                                      //         .text
                                                      //         .toString());
                                                      Get.back();
                                                      // Overlay.of(context)!.insert(loader!);
                                                      addOthers(
                                                        addOther.text
                                                            .toString(),
                                                        loader,
                                                        controller
                                                            .userchildProfileDetail
                                                            .value
                                                            .childProfileDetail
                                                            ?.childProfile
                                                            .childsId,
                                                        Get.parameters[
                                                                'childType']
                                                            .toString(),
                                                        controller
                                                            .userchildProfileDetail
                                                            .value
                                                            .childProfileDetail
                                                            ?.childProfile
                                                            .id,
                                                      );
                                                      // setState(() {});
                                                    }
                                                  },
                                                  child: const Text(
                                                    "Create",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xFF818181)),
                                                  )),
                                            )
                                          ],
                                        ),
                                      )
                                    ]);
                              },
                              child: Card(
                                //  color: Colors.red,
                                margin: EdgeInsets.symmetric(
                                    horizontal: 5, vertical: 2),
                                child: SizedBox(
                                  width: 65,
                                  height: 80,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.add,
                                        color: Color(0xFF6790D3),
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Text("Other",
                                          style: const TextStyle(
                                            color: Color(0xFF6790D3),
                                            fontFamily: "Montserrat",
                                            fontWeight: FontWeight.w600,
                                          )),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                        alignment: Alignment.centerLeft,

                        // color: Colors.red,
                        child: Obx(() {
                          return Visibility(
                            visible: controller
                                        .userchildProfileDetail
                                        .value
                                        .childProfileDetail
                                        ?.childProfile
                                        .permission ==
                                    "read_only"
                                ? false
                                : true,
                            child: ElevatedButton(
                                onPressed: () {
                                  Get.toNamed("/CreateCustomGroup");
                                },
                                child: Text("Create Custom Group",
                                    style: TextStyle(
                                      //color: Color(0xFF818181),
                                      fontFamily: "Montserrat",
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 1,
                                    ))),
                          );
                        })),
                    Container(
                        alignment: Alignment.centerLeft,
                        child: Obx(() {
                          return Visibility(
                            visible: controller
                                        .userchildProfileDetail
                                        .value
                                        .childProfileDetail
                                        ?.childProfile
                                        .permission ==
                                    "read_only"
                                ? false
                                : true,
                            child: ExpansionTile(
                              initiallyExpanded: true,
                              childrenPadding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 0),
                              onExpansionChanged: (v) {},
                              tilePadding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 0),
                              // leading: SizedBox(
                              //   width: 5,
                              //   child: VerticalDivider(
                              //     color: Colors.orange,
                              //     thickness: 2.5,
                              //     endIndent: 10,
                              //     indent: 10,
                              //   ),
                              // ),
                              title: Text("Custom Group's",
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                    color: Color(0xFF818181),
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.w600,
                                  )),
                              children: controller
                                      .userchildProfileDetail
                                      .value
                                      .childProfileDetail
                                      ?.childProfile
                                      .customeGroup
                                      ?.map(
                                        (customeGroup) => ExpansionTile(
                                            tilePadding: EdgeInsets.symmetric(
                                                horizontal: 0),
                                            title: Text(
                                                "${customeGroup.name.toString().capitalizeFirst}",
                                                style: const TextStyle(
                                                  color: Color(0xFF818181),
                                                  fontFamily: "Montserrat",
                                                  fontWeight: FontWeight.w600,
                                                )),
                                            children: customeGroup.groupMember
                                                .map(
                                                  (groupMember) => ListTile(
                                                    contentPadding:
                                                        EdgeInsets.zero,
                                                    minVerticalPadding: 0,

                                                    visualDensity: VisualDensity
                                                        .comfortable,

                                                    horizontalTitleGap: 5,
                                                    trailing: Text(
                                                      (groupMember.relation !=
                                                              null)
                                                          ? groupMember.relation
                                                              .toString()
                                                          : "",
                                                      style: const TextStyle(
                                                        color:
                                                            Color(0xFF818181),
                                                        fontFamily:
                                                            "Montserrat",
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                    // leading: const Image(
                                                    //     image: AssetImage("assets/images/userPic.png")),
                                                    title: Text(
                                                      (groupMember.relation ==
                                                              null)
                                                          ? groupMember.name
                                                                      .toString() ==
                                                                  " "
                                                              ? "Unamed"
                                                              : groupMember.name
                                                                  .toString()
                                                          : groupMember.name
                                                                      .toString() ==
                                                                  " "
                                                              ? "Unamed"
                                                              : groupMember.name
                                                                  .toString(),
                                                      maxLines: 1,
                                                      style: const TextStyle(
                                                        color:
                                                            Color(0xFF6790D3),
                                                        fontFamily:
                                                            "Montserrat",
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ), //

                                                    subtitle: Text(
                                                      (groupMember.permission
                                                                  .capitalizeFirst
                                                                  .toString() ==
                                                              "Read_only")
                                                          ? "Read Only "
                                                          : groupMember
                                                              .permission
                                                              .capitalizeFirst
                                                              .toString(),
                                                      style: const TextStyle(
                                                        color:
                                                            Color(0xFF818181),
                                                        fontFamily:
                                                            "Montserrat",
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ),
                                                )
                                                .toList()),
                                      )
                                      .toList() ??
                                  [],
                            ),
                          );
                        })),
                  ],
                ),
              ),
            )
          ],
        ),
      );
    }

    return Scaffold(
        key: _key,
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          toolbarHeight: 40,
          bottomOpacity: 0,
          elevation: 0,
          automaticallyImplyLeading: true,
          centerTitle: true,
          iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
          title: const Text("Profile",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF6790D3),
                fontFamily: "Montserrat",
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              )),
          actions: [
            IconButton(
                splashRadius: 22,
                constraints: const BoxConstraints(maxWidth: 40),
                onPressed: () {
                  Get.toNamed("/USerChildProfileSetting");
                },
                alignment: Alignment.centerLeft,
                visualDensity: VisualDensity.comfortable,
                icon: Icon(
                  Icons.more_vert_rounded,
                  color: Color(0xFF6790D3),
                )),
          ],
        ),
        resizeToAvoidBottomInset: false,
        body: body(),
        bottomNavigationBar: bottomAppBar(2));
  }
}
