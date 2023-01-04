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

class RequestForChilds extends StatelessWidget {
  RequestForChilds({Key? key}) : super(key: key);
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  OverlayEntry? loader;
  MyController controller = Get.put(MyController());
  List childId = [];

  void followBack(var modal, var loader) {
    ApiRepository().followBack(modal).then((value) {
      Loader.hideLoader(loader);
      if (value != null) {
        log("child respoonse  : -${value.toString()}");
        var jsonData = jsonDecode(value.body);
        log("child jsonData  : -${jsonData.toString()}");
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            Future.delayed(Duration(milliseconds: 1000))
                .then((value) => Get.toNamed("/HomePage"));
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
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
            Expanded(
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
                            ?.userRequest[int.parse(
                                Get.parameters['RequestuserIndex'].toString())]
                            .childRequest?[index]
                            .icon),
                      ),
                      title: Text(
                        controller
                                .followerRequest
                                .value
                                .followerRequest
                                ?.userRequest[int.parse(Get
                                    .parameters['RequestuserIndex']
                                    .toString())]
                                .childRequest?[index]
                                .childName ??
                            "",
                        style: TextStyle(
                          color: Color(0xFF6790D3),
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        controller
                                .followerRequest
                                .value
                                .followerRequest
                                ?.userRequest[int.parse(Get
                                    .parameters['RequestuserIndex']
                                    .toString())]
                                .childRequest?[index]
                                .oldBirthDate ??
                            "",
                        style: const TextStyle(
                          //color: Color(0xFF818181),
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      trailing: Container(
                        width: 150,
                        //  color: Colors.blue,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            OutlinedButton(
                              style: ButtonStyle(
                                  visualDensity: VisualDensity.comfortable,
                                  shape: MaterialStateProperty.all(
                                      StadiumBorder()),
                                  side: MaterialStateProperty.all(BorderSide(
                                    color: Colors.green,
                                  ))),
                              onPressed: () {
                                childId.clear();
                                // controller
                                //     .followerRequest
                                //     .value
                                //     .followerRequest
                                //     ?.userRequest[int.parse(Get
                                //         .parameters['RequestuserIndex']
                                //         .toString())]
                                //     .childRequest!
                                //     .forEach((child) {
                                childId.add(controller
                                    .followerRequest
                                    .value
                                    .followerRequest
                                    ?.userRequest[int.parse(Get
                                        .parameters['RequestuserIndex']
                                        .toString())]
                                    .childRequest?[index]
                                    .childId);
                                Overlay.of(context)!.insert(loader!);
                                followBack({
                                  "request_id": controller
                                      .followerRequest
                                      .value
                                      .followerRequest
                                      ?.userRequest[int.parse(Get
                                          .parameters['RequestuserIndex']
                                          .toString())]
                                      .id,
                                  "user_id": controller
                                      .followerRequest
                                      .value
                                      .followerRequest
                                      ?.userRequest[int.parse(Get
                                          .parameters['RequestuserIndex']
                                          .toString())]
                                      .userId,
                                  "type": "accept",
                                  "child_id": childId.toList()
                                }, loader);
                              },
                              child: FittedBox(
                                child: Text(
                                  "Accept",
                                  style: const TextStyle(
                                    color: Colors.green,
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            OutlinedButton(
                              style: ButtonStyle(
                                  visualDensity: VisualDensity.comfortable,
                                  shape: MaterialStateProperty.all(
                                      StadiumBorder()),
                                  side: MaterialStateProperty.all(BorderSide(
                                    color: Colors.red,
                                  ))),
                              onPressed: () {
                                childId.clear();
                                // controller
                                //     .followerRequest
                                //     .value
                                //     .followerRequest
                                //     ?.userRequest[int.parse(Get
                                //         .parameters['RequestuserIndex']
                                //         .toString())]
                                //     .childRequest!
                                //     .forEach((child) {
                                childId.add(controller
                                    .followerRequest
                                    .value
                                    .followerRequest
                                    ?.userRequest[int.parse(Get
                                        .parameters['RequestuserIndex']
                                        .toString())]
                                    .childRequest?[index]
                                    .childId);
                                // });
                                Overlay.of(context)!.insert(loader!);
                                followBack({
                                  "request_id": controller
                                      .followerRequest
                                      .value
                                      .followerRequest
                                      ?.userRequest[int.parse(Get
                                          .parameters['RequestuserIndex']
                                          .toString())]
                                      .id,
                                  "user_id": controller
                                      .followerRequest
                                      .value
                                      .followerRequest
                                      ?.userRequest[int.parse(Get
                                          .parameters['RequestuserIndex']
                                          .toString())]
                                      .userId,
                                  "type": "decline",
                                  "child_id": childId.toList()
                                }, loader);
                              },
                              child: FittedBox(
                                child: Text(
                                  "Reject",
                                  style: const TextStyle(
                                    color: Colors.red,
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // trailing: OutlinedButton(
                      //   style: ButtonStyle(
                      //       side: MaterialStateProperty.all(BorderSide(
                      //     color: Color(0xFF6790D3),
                      //   ))),
                      //   onPressed: () {},
                      //   child: Text(
                      //     "Follow Back",
                      //     style: const TextStyle(
                      //       color: Color(0xFF6790D3),
                      //       fontFamily: "Montserrat",
                      //       fontWeight: FontWeight.w600,
                      //     ),
                      //   ),
                      // ),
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
                  itemCount: controller
                          .followerRequest
                          .value
                          .followerRequest
                          ?.userRequest[int.parse(
                              Get.parameters['RequestuserIndex'].toString())]
                          .childRequest
                          ?.length ??
                      0),
            )

            // SizedBox(
            //   height: 10,
            // )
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
        title: const Text("Follow Back",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF6790D3),
              fontFamily: "Montserrat",
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            )),
      ),
      resizeToAvoidBottomInset: false,
      body: body(),
      // bottomSheet: BottomSheet(
      //     onClosing: () {},
      //     builder: (cnt) {
      //       return Container(
      //         decoration: BoxDecoration(
      //           color: Colors.white,
      //           boxShadow: [
      //             BoxShadow(
      //                 blurRadius: 0,
      //                 color: Colors.grey.shade300,
      //                 blurStyle: BlurStyle.outer,
      //                 spreadRadius: 0)
      //           ],
      //         ),
      //         height: height * 0.07,
      //         width: width,
      //         child: Row(
      //           mainAxisAlignment: MainAxisAlignment.end,
      //           children: [
      //             Padding(
      //               padding: const EdgeInsets.symmetric(horizontal: 5),
      //               child: OutlinedButton(
      //                 style: ButtonStyle(
      //                     visualDensity: VisualDensity.comfortable,
      //                     shape: MaterialStateProperty.all(StadiumBorder()),
      //                     side: MaterialStateProperty.all(BorderSide(
      //                       color: Colors.green,
      //                     ))),
      //                 onPressed: () {
      //                   childId.clear();
      //                   controller
      //                       .followerRequest
      //                       .value
      //                       .followerRequest
      //                       ?.userRequest[int.parse(
      //                           Get.parameters['RequestuserIndex'].toString())]
      //                       .childRequest!
      //                       .forEach((child) {
      //                     childId.add(child.childId);
      //                   });
      //                   Overlay.of(context)!.insert(loader!);
      //                   followBack({
      //                     "request_id": controller
      //                         .followerRequest
      //                         .value
      //                         .followerRequest
      //                         ?.userRequest[int.parse(Get
      //                             .parameters['RequestuserIndex']
      //                             .toString())]
      //                         .id,
      //                     "user_id": controller
      //                         .followerRequest
      //                         .value
      //                         .followerRequest
      //                         ?.userRequest[int.parse(Get
      //                             .parameters['RequestuserIndex']
      //                             .toString())]
      //                         .userId,
      //                     "type": "accept",
      //                     "child_id": childId.toList()
      //                   }, loader);
      //                 },
      //                 child: Text(
      //                   "Accept",
      //                   style: const TextStyle(
      //                     color: Colors.green,
      //                     fontFamily: "Montserrat",
      //                     fontWeight: FontWeight.w600,
      //                   ),
      //                 ),
      //               ),
      //             ),
      //             Padding(
      //               padding: const EdgeInsets.symmetric(horizontal: 5),
      //               child: OutlinedButton(
      //                 style: ButtonStyle(
      //                     visualDensity: VisualDensity.comfortable,
      //                     shape: MaterialStateProperty.all(StadiumBorder()),
      //                     side: MaterialStateProperty.all(BorderSide(
      //                       color: Colors.red,
      //                     ))),
      //                 onPressed: () {
      //                   childId.clear();
      //                   controller
      //                       .followerRequest
      //                       .value
      //                       .followerRequest
      //                       ?.userRequest[int.parse(
      //                           Get.parameters['RequestuserIndex'].toString())]
      //                       .childRequest!
      //                       .forEach((child) {
      //                     childId.add(child.childId);
      //                   });
      //                   Overlay.of(context)!.insert(loader!);
      //                   followBack({
      //                     "request_id": controller
      //                         .followerRequest
      //                         .value
      //                         .followerRequest
      //                         ?.userRequest[int.parse(Get
      //                             .parameters['RequestuserIndex']
      //                             .toString())]
      //                         .id,
      //                     "user_id": controller
      //                         .followerRequest
      //                         .value
      //                         .followerRequest
      //                         ?.userRequest[int.parse(Get
      //                             .parameters['RequestuserIndex']
      //                             .toString())]
      //                         .userId,
      //                     "type": "decline",
      //                     "child_id": childId.toList()
      //                   }, loader);
      //                 },
      //                 child: Text(
      //                   "Reject",
      //                   style: const TextStyle(
      //                     color: Colors.red,
      //                     fontFamily: "Montserrat",
      //                     fontWeight: FontWeight.w600,
      //                   ),
      //                 ),
      //               ),
      //             ),
      //           ],
      //         ),
      //       );
      //     }),
    );
  }
}
