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
import 'package:path/path.dart' as path;
import '../../Constant/ConstantDetail.dart';
import '../../Constant/LoaderClass.dart';
import '../../StateManagement/MyController.dart';
import '../../TimelineUser/UserTimeline.dart';

//
class Followers extends StatelessWidget {
  Followers({Key? key}) : super(key: key);
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  OverlayEntry? loader;
  MyController controller = Get.put(MyController());
  // void getChildProfile(var childId, var childType, var loader) {
  //   controller.updateuserchildProfileDetail(null);

  //   ApiRepository().getChildProfile(childId, childType).then((value) {
  //     Loader.hideLoader(loader);
  //     if (value != null) {
  //       var jsonData = jsonDecode(value);
  //       log(jsonData.toString());
  //       if (jsonData['message'].toString() == "Unauthenticated.") {
  //         Get.offAllNamed("/Login");
  //       } else {
  //         if (jsonData['status'] == 200 && jsonData['success'] == true) {
  //           ChildProfileDetail childProfileDetail =
  //               ChildProfileDetail.fromJson(jsonData);
  //           controller.updateuserchildProfileDetail(childProfileDetail);
  //           Get.toNamed("/ChildAndPetsProfile",
  //               parameters: {"childType": childType});
  //         } else {
  //           Constant.showSnackbar(msg: jsonData['message']);
  //         }
  //       }
  //     } else {
  //       Constant.showSnackbar(msg: "No Internet connection");
  //     }
  //   });
  //   // .then((value) {
  //   //   ApiRepository().getuserPetsBaby().then((value) {
  //   //     Loader.hideLoader(loader);
  //   //     if (value != null) {
  //   //       var jsonData = jsonDecode(value);
  //   //       log(jsonData.toString());
  //   //       if (jsonData['message'].toString() == "Unauthenticated.") {
  //   //         Get.offAllNamed("/Login");
  //   //       } else {
  //   //         if (jsonData['status'] == 200 && jsonData['success'] == true) {
  //   //           UserChildrens userchildrens = UserChildrens.fromJson(jsonData);

  //   //           controller.updateuserPetsBaby(userchildrens.data);
  //   //           Get.toNamed("/Followers");
  //   //         } else {
  //   //           // Constant.showSnackbar(msg: jsonData['message']);

  //   //         }
  //   //       }
  //   //     } else {
  //   //       Constant.showSnackbar(msg: "No Internet connection");
  //   //     }
  //   //   });
  //   // });
  // }

  File fileFromDocsDir(String filename) {
    //log("filename $filename  and appDocsDir!.path ${appDocsDir!.path}");
    String pathName = path.join(appDocsDir!.path,  filename.toString().split("/").last.toString());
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

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context);
    Widget body() {
      return Container(
        // color: Colors.red,
        height: height,
        width: width,
        child: Column(
          children: [
            ListTile(
              onTap: (() {}),
              minVerticalPadding: 0,
              visualDensity: VisualDensity.comfortable,
              minLeadingWidth: 10,
              horizontalTitleGap: 10,
              title: const Text(
                "Follow Request",
                style: TextStyle(
                  color: Color(0xFF6790D3),
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Obx(() {
              return Visibility(
                visible: controller.followerRequest.value.followerRequest
                            ?.userRequest.length ==
                        0
                    ? false
                    : true,
                child: Expanded(
                  child: ListView.separated(
                      padding: const EdgeInsets.all(0),
                      itemBuilder: (cnt, index) {
                        return ListTile(
                          minVerticalPadding: 0,
                          visualDensity: VisualDensity.comfortable,
                          minLeadingWidth: 10,
                          horizontalTitleGap: 10,
                          leading: CircleAvatar(
                            backgroundColor: Colors.transparent,
                            foregroundImage: getImages(controller
                                .followerRequest
                                .value
                                .followerRequest
                                ?.userRequest[index]
                                .userProfilePic),
                          ),
                          title: Text(
                            controller.followerRequest.value.followerRequest
                                        ?.userRequest[index].userName
                                        .trim()
                                        .isEmpty ==
                                    true
                                ? 'Unamed'
                                : controller
                                        .followerRequest
                                        .value
                                        .followerRequest
                                        ?.userRequest[index]
                                        .userName ??
                                    "",
                            style: TextStyle(
                              color: Color(0xFF6790D3),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          // subtitle: Text(
                          //   controller.followerRequest.value.followerRequest
                          //           ?.userRequest[index].requestType ??
                          //       "",
                          //   style: const TextStyle(
                          //     //color: Color(0xFF818181),
                          //     fontFamily: "Montserrat",
                          //     fontWeight: FontWeight.w600,
                          //   ),
                          // ),
                          trailing: OutlinedButton(
                            style: ButtonStyle(
                                side: MaterialStateProperty.all(BorderSide(
                              color: Color(0xFF6790D3),
                            ))),
                            onPressed: () {
                              Get.toNamed("/RequestForChilds", parameters: {
                                "RequestuserIndex": index.toString()
                              });
                            },
                            child: Text(
                              "Follow Back",
                              style: const TextStyle(
                                color: Color(0xFF6790D3),
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        );
                        ;
                      },
                      separatorBuilder: (cnt, index) {
                        return const Divider(
                          color: Color(0xFFDCDCDC),
                          height: 5, //1507009
                          thickness: 0.5,
                        );
                      },
                      itemCount: controller.followerRequest.value
                              .followerRequest?.userRequest.length ??
                          0),
                ),
              );
            }),
            // SizedBox(
            //   height: 10,
            // )
            Obx(() {
              return Visibility(
                  visible: controller.followerRequest.value.followerRequest
                              ?.userRequest.length ==
                          0
                      ? true
                      : false,
                  child: Expanded(
                      child: Container(
                    //color: Colors.red,
                    alignment: Alignment.center,
                    child: Text(
                      "You Don't have follower Request",
                      style: const TextStyle(
                        color: Color(0xFF818181),
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  )));
            })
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
          automaticallyImplyLeading: true,
          centerTitle: true,
          iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
          title: const Text("Followers",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF6790D3),
                fontFamily: "Montserrat",
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              )),
        ),
        resizeToAvoidBottomInset: false,
        body: body());
  }
}
