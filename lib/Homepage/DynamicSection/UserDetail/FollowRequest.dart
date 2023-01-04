import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sim_country_code/flutter_sim_country_code.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/Api_Repository/ApiRepository.dart';
import 'package:ipfs_family_album/Constant/ConstantDetail.dart';
import 'package:ipfs_family_album/UserProfile/ProfileMenu/Menu.dart';
import 'package:network_to_file_image/network_to_file_image.dart';
import 'package:path/path.dart' as path;
import '../../../Constant/LoaderClass.dart';

import 'package:ipfs_family_album/StateManagement/MyController.dart';
import '../../../TimelineUser/UserTimeline.dart';

class FollowToUser extends StatefulWidget {
  FollowToUser({Key? key}) : super(key: key);

  @override
  State<FollowToUser> createState() => _FollowToUserState();
}

class _FollowToUserState extends State<FollowToUser> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  MyController controller = Get.put(MyController());

  OverlayEntry? loader;
  List childId = [];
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

  // void getAllChildrens(var loader) {
  @override
  void initState() {
    super.initState();
    controller.updatelengthChecked(
        controller.searchUser.value.searchUser?.searchUser.child?.length);
  }

  void sendFollowRequest(var modal, var loader) {
    ApiRepository().sendFollowRequest(modal).then((value) {
      Loader.hideLoader(loader);
      if (value != null) {
        var jsonData = jsonDecode(value.body);
        log(jsonData.toString());

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Constant.showSnackbar(msg: jsonData['message'].toString());
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message'].toString());
            Future.delayed(Duration(milliseconds: 1000))
                .then((value) => Get.close(1));
          } else {
            Constant.showSnackbar(msg: jsonData['message'].toString());
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet Connection");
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
        height: height,
        width: width,
        margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
        child: Column(
          children: [
            Obx(() {
              return ListTile(
                onTap: (() {}),
                minVerticalPadding: 0,
                visualDensity: VisualDensity.comfortable,
                minLeadingWidth: 10,
                horizontalTitleGap: 10,
                leading: CircleAvatar(
                  backgroundColor: Colors.transparent,
                  foregroundImage: getImages(controller
                      .searchUser.value.searchUser?.searchUser.profilePic),
                ),
                title: Text(
                  "${controller.searchUser.value.searchUser?.searchUser.firstName} ${controller.searchUser.value.searchUser?.searchUser.lastName}",
                  style: TextStyle(
                    color: Color(0xFF6790D3),
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  controller.searchUser.value.searchUser?.searchUser.email
                              .toString()
                              .isEmpty ==
                          true
                      ? "Email Not Available"
                      : controller.searchUser.value.searchUser?.searchUser.email
                              .toString() ??
                          "Email Not Available",
                  style: const TextStyle(
                    //color: Color(0xFF818181),
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: Text(
                  "${controller.searchUser.value.searchUser?.searchUser.childCount.toString()} Child's",
                  style: const TextStyle(
                    color: Color(0xFF818181),
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            }),
            Expanded(
              child: Container(
                //  color: Colors.yellow,
                padding: const EdgeInsets.only(bottom: 30),
                child: Obx(() {
                  return (controller.searchUser.value.searchUser?.searchUser
                              .child?.length !=
                          0)
                      ? ListView.separated(
                          padding: const EdgeInsets.all(0),
                          itemBuilder: (cnt, index) {
                            return ListTile(
                                minVerticalPadding: 0,
                                visualDensity: VisualDensity.comfortable,
                                minLeadingWidth: 10,
                                horizontalTitleGap: 15,
                                leading: Stack(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: Colors.transparent,
                                      foregroundImage: getImages(controller
                                          .searchUser
                                          .value
                                          .searchUser
                                          ?.searchUser
                                          .child?[index]
                                          .icon),
                                    ),
                                    Positioned(
                                      bottom: 0.5,
                                      left: 19,
                                      child: Visibility(
                                        visible: controller
                                                .searchUser
                                                .value
                                                .searchUser
                                                ?.searchUser
                                                .child?[index]
                                                .isPremium !=
                                            'free',
                                        child: Image(
                                          image: AssetImage(
                                              "assets/images/premium.png"),
                                          height: 20,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                // leading: CircleAvatar(
                                //   backgroundColor: Colors.transparent,
                                //   foregroundImage: getImages(controller
                                //       .searchUser
                                //       .value
                                //       .searchUser
                                //       ?.searchUser
                                //       .child?[index]
                                //       .icon),
                                // ),
                                trailing: Obx(() {
                                  return controller
                                              .searchUser
                                              .value
                                              .searchUser
                                              ?.searchUser
                                              .child?[index]
                                              .isAdded ==
                                          true
                                      ? Text(
                                          "Following",
                                          style: const TextStyle(
                                            color: Color(0xFF818181),
                                            fontFamily: "Montserrat",
                                            fontWeight: FontWeight.w600,
                                          ),
                                        )
                                      : controller
                                                  .searchUser
                                                  .value
                                                  .searchUser
                                                  ?.searchUser
                                                  .child?[index]
                                                  .isSend ==
                                              true
                                          ? Text(
                                              "Request Sent",
                                              style: const TextStyle(
                                                color: Color(0xFF818181),
                                                fontFamily: "Montserrat",
                                                fontWeight: FontWeight.w600,
                                              ),
                                            )
                                          :
                                          // controller
                                          //             .searchUser
                                          //             .value
                                          //             .searchUser
                                          //             ?.searchUser
                                          //             .child?[index]
                                          //             .isExpire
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
                                              value: controller.isCheckeded
                                                  .value.isChecked[index],
                                              onChanged: (checked) {
                                                if (checked == true) {
                                                  controller.updateIsChecked(
                                                      checked, index);
                                                  childId.add(controller
                                                      .searchUser
                                                      .value
                                                      .searchUser
                                                      ?.searchUser
                                                      .child?[index]
                                                      .childsId);
                                                } else {
                                                  childId.remove(controller
                                                      .searchUser
                                                      .value
                                                      .searchUser
                                                      ?.searchUser
                                                      .child?[index]
                                                      .childsId);
                                                  controller.updateIsChecked(
                                                      checked, index);
                                                }
                                              });
                                }),
                                title: Text(
                                  controller.searchUser.value.searchUser
                                          ?.searchUser.child?[index].name
                                          .toString() ??
                                      ".....",
                                  style: const TextStyle(
                                    color: Color(0xFF818181),
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                subtitle: Obx(() {
                                  return Text(
                                    "${controller.searchUser.value.searchUser?.searchUser.child?[index].oldBirthDate.toString()} ${(controller.searchUser.value.searchUser?.searchUser.child?[index].type.toString().capitalizeFirst)} ${controller.searchUser.value.searchUser?.searchUser.child?[index].isExpire.toString() == "expire" ? '(Plan Expired)' : ''}",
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
                          itemCount: controller.searchUser.value.searchUser
                                  ?.searchUser.child?.length ??
                              0)
                      : Center(
                          child: Text(
                            "Child Not Available",
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Color(0xFF818181),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        );
                }),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
        key: _key,
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0.2,
          backgroundColor: Colors.white,
          toolbarHeight: 40,
          bottomOpacity: 0,
          automaticallyImplyLeading: true,
          centerTitle: true,
          iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
          title: const Text("Follow",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF6790D3),
                fontFamily: "Montserrat",
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              )),
        ),
        resizeToAvoidBottomInset: false,
        body: body(), //
        bottomSheet: Obx(() {
          return Visibility(
            visible: controller
                    .searchUser.value.searchUser?.searchUser.child?.length !=
                0,
            child: BottomSheet(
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
                    ),
                    height: height * 0.07,
                    width: width,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: ElevatedButton(
                            style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all(
                                  Color(0xFF6790D3),
                                ),
                                shape:
                                    MaterialStateProperty.all(StadiumBorder())),
                            onPressed: () async {
                              if (childId.isEmpty) {
                                bool check = true;
                                for (var i = 0;
                                    i <
                                        int.parse(controller
                                                .searchUser
                                                .value
                                                .searchUser
                                                ?.searchUser
                                                .child
                                                ?.length
                                                .toString() ??
                                            "");
                                    i++) {
                                  if (controller.searchUser.value.searchUser
                                          ?.searchUser.child?[i].isSend ==
                                      false) {
                                    check = controller
                                            .searchUser
                                            .value
                                            .searchUser
                                            ?.searchUser
                                            .child?[i]
                                            .isSend ??
                                        false;
                                  }
                                }

                                if (check == false) {
                                  Constant.showSnackbar(
                                      msg: "Please Select Child");
                                } else {
                                  Constant.showSnackbar(
                                      msg:
                                          "Request Alread Send for All Child of this user");
                                }
                              } else {
                                print("follow");
                                Overlay.of(context)!.insert(loader!);
                                sendFollowRequest({
                                  "user_id": controller.searchUser.value
                                      .searchUser?.searchUser.id,
                                  "child_id": childId.toList()
                                }, loader);
                              }
                            },
                            child: Text("Follow",
                                style: TextStyle(
                                  fontFamily: "Montserrat",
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
        }));
  }
}
