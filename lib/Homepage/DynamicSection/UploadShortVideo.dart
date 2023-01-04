import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:photo_gallery/photo_gallery.dart';
import 'package:transparent_image/transparent_image.dart';
import '../../Api_Repository/ApiRepository.dart';
import '../../Constant/ConstantDetail.dart';
import '../../Constant/LoaderClass.dart';
import '../../StateManagement/MyController.dart';
import '../../TimelineUser/UserTags/UsersTags.dart';

class UploadShortVideo extends StatefulWidget {
  UploadShortVideo({Key? key}) : super(key: key);

  @override
  State<UploadShortVideo> createState() => _UploadShortVideoState();
}

class _UploadShortVideoState extends State<UploadShortVideo> {
  List tagList = [];
  MyController controller = Get.put(MyController());
  List tagListId = [];
  TextEditingController albumDescription = TextEditingController();
  TextEditingController addTag = TextEditingController();
  OverlayEntry? loader;

  void getUserTags() {
    controller.addAlbumuploadTag.value.addAlbumuploadTag?.clear();
    controller.addAlbumuploadTagID.value.addAlbumuploadTagID?.clear();

    ApiRepository().getUserTags().then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        //log(jsonData.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            print(jsonData['data'].isEmpty);
            if (jsonData['data'].isNotEmpty) {
              UsersTags usersTags = UsersTags.fromJson(jsonData);
              for (var relations in usersTags.data ?? []) {
                controller.updateaddAlbumuploadTag(relations.name);
                controller.updateaddAlbumuploadTagID(relations.id);
              }
            }
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void addUserTags(var tag, var loader) {
    ApiRepository().addUserTags({"name": tag.toString().trim()}).then((value) {
      if (value != null) {
        log(value.toString());
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            getUserTags();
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

  @override
  void initState() {
    super.initState();
    getUserTags();
  }

  Widget body(var height, var width) {
    return Container(
      //   color: Colors.red,
      height: height * 0.8,
      width: width,
      // child: Text("${Get.arguments['shortVideoFileDuration'].toString()}"),
      child: ListView(
        children: [
          Card(
            elevation: 0,
            margin: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
              width: width,
              //color: Colors.orange,
              alignment: Alignment.centerLeft,
              child: Text(
                  //DateFormat("yyyy-dd-MM").format(DateTime.parse("2019-09-30"))
                  "${DateFormat.yMMMMd('en_US').format(DateTime.parse("${Get.parameters['shortVideoFilevideoCreationdate'].toString()}"))}",
                  style: TextStyle(
                      color: Colors.black,
                      fontFamily: "Montserrat",
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.5,
                      fontSize: 16)),
            ),
          ),
          Card(
            elevation: 2,
            margin: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
            child: Container(
              //height: height * 0.4,
              margin: EdgeInsets.symmetric(vertical: 0),
              padding: EdgeInsets.symmetric(vertical: 0, horizontal: 0),

              width: width,
              child: GestureDetector(
                onTap: () {
                  Get.toNamed("/PreviewAlbumImageAndVideo",
                      arguments: Get.arguments.path.toString(),
                      parameters: {
                        "shortVideoFileDuration":
                            Get.parameters['shortVideoFileDuration'].toString(),
                        "shortVideoFilevideoCreationdate": Get
                            .parameters['shortVideoFilevideoCreationdate']
                            .toString(),
                        "shortVideoFileThumbnail":
                            Get.parameters['shortVideoFileThumbnail'].toString()
                      });
                },
                child: Column(
                  children: [
                    Stack(alignment: Alignment.bottomRight, children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: Image.file(
                                File(Get.parameters['shortVideoFileThumbnail']
                                    .toString()),
                                alignment: Alignment.centerLeft,
                                width: width,
                                fit: BoxFit.cover),
                          ),
                          Icon(
                            Icons.play_circle_outline,
                            size: 50,
                            color: Colors.black38,
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 5),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                                decoration: BoxDecoration(
                                    color: Colors.black26,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10))),
                                padding: EdgeInsets.symmetric(horizontal: 5),
                                child: Text(
                                    "${Get.parameters['shortVideoFileDuration'].toString()}",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontFamily: "Montserrat",
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.5)))
                          ],
                        ),
                      ),
                    ]),
                  ],
                ),
              ),
            ),
          ),
          Container(
            // color: Colors.red,
            height: height * 0.15,
            width: width,
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    width: width * 0.95,
                    alignment: Alignment.bottomCenter,
                    // color: Colors.deepOrange,
                    child: TextField(
                      autofocus: false,
                      // focusNode:
                      //     FocusNode(canRequestFocus: false),
                      keyboardType: TextInputType.text,
                      // maxLength: 40,
                      inputFormatters: [
                        FilteringTextInputFormatter.deny(RegExp(
                            "[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]")),
                        // FilteringTextInputFormatter.allow(
                        //     RegExp("[a-zA-Z0-9 ]"))
                      ],
                      onTap: () {
                        //  FocusScope.of(context).requestFocus();
                      },
                      controller: albumDescription,
                      style: const TextStyle(fontSize: 18),
                      enableInteractiveSelection: true,
                      decoration: const InputDecoration(
                        hintText: "write down stories from this day",
                        hintStyle: TextStyle(
                          color: Color(0xFF818181),
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w600,
                        ),
                        isCollapsed: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 5),
                        counter: Offstage(),
                      ),
                    ),
                  ),
                ),
                Expanded(
                    child: Container(
                        width: width,
                        // color: Colors.amber,
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 5),
                              // color: Colors.red,
                              child: ElevatedButton(
                                  style: ButtonStyle(
                                      backgroundColor:
                                          MaterialStateProperty.all(
                                        Color(0xFF6790D3),
                                      ),
                                      shape: MaterialStateProperty.all(
                                          StadiumBorder())),
                                  onPressed: () {
                                    addTag.clear();

                                    Get.defaultDialog(
                                        title: "Create Tag/Select",
                                        titleStyle: const TextStyle(
                                          color: Color(0xFF6790D3),
                                          fontFamily: "Montserrat",
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 1,
                                        ),
                                        content: Container(
                                          height: height * 0.3,
                                          width: width,
                                          // color:
                                          //     Colors.yellowAccent,
                                          child: Column(
                                            children: [
                                              TextField(
                                                  autofocus: false,
                                                  keyboardType:
                                                      TextInputType.text,
                                                  inputFormatters: [
                                                    FilteringTextInputFormatter
                                                        .allow(RegExp(
                                                            "[a-zA-z ]")),
                                                    FilteringTextInputFormatter
                                                        .deny(RegExp(
                                                            "[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]")),
                                                  ],
                                                  maxLength: 20,
                                                  // obscureText: isPassword,
                                                  controller: addTag,
                                                  decoration:
                                                      const InputDecoration(
                                                          counter: Offstage(),
                                                          border:
                                                              InputBorder.none,
                                                          fillColor:
                                                              Color(0xfff3f3f4),
                                                          filled: true)),
                                              Expanded(child: Obx(() {
                                                return ListView.builder(
                                                    itemCount: controller
                                                            .addAlbumuploadTag
                                                            .value
                                                            .addAlbumuploadTag
                                                            ?.length ??
                                                        0,
                                                    shrinkWrap: true,
                                                    itemBuilder:
                                                        ((context, index) {
                                                      return ListTile(
                                                        onTap: () {
                                                          tagList.add(controller
                                                              .addAlbumuploadTag
                                                              .value
                                                              .addAlbumuploadTag?[index]);
                                                          tagListId.add(controller
                                                              .addAlbumuploadTagID
                                                              .value
                                                              .addAlbumuploadTagID?[index]);
                                                          print(controller
                                                              .addAlbumuploadTagID
                                                              .value
                                                              .addAlbumuploadTagID
                                                              .toString());
                                                          Get.back();
                                                          setState(() {});
                                                        },
                                                        title: Text(
                                                          "${controller.addAlbumuploadTag.value.addAlbumuploadTag?[index]}",
                                                          style: TextStyle(
                                                            color: Color(
                                                                0xFF818181),
                                                            fontFamily:
                                                                "Montserrat",
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            letterSpacing: 1,
                                                          ),
                                                        ),
                                                      );
                                                    }));
                                              }))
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
                                                            color: Color(
                                                                0xFF818181)),
                                                      )),
                                                ),
                                                Expanded(
                                                  child: TextButton(
                                                      onPressed: () {
                                                        if (addTag
                                                            .text.isEmpty) {
                                                          Constant.showSnackbar(
                                                              msg:
                                                                  "Please Enter Valid Tag");
                                                        } else {
                                                          // controller
                                                          //     .updaterelationoptions(
                                                          //         addTag
                                                          //             .text
                                                          //             .toString());
                                                          // relationoptions
                                                          //     .add(addTag
                                                          //         .text
                                                          //         .toString());
                                                          Get.back();
                                                          Overlay.of(context)!
                                                              .insert(loader!);
                                                          addUserTags(
                                                              addTag.text
                                                                  .toString(),
                                                              loader);
                                                          // setState(() {});
                                                        }
                                                      },
                                                      child: const Text(
                                                        "Create",
                                                        style: TextStyle(
                                                            color: Color(
                                                                0xFF818181)),
                                                      )),
                                                )
                                              ],
                                            ),
                                          )
                                        ]);
                                  },
                                  child: Text("+ Tags",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontFamily: "Montserrat",
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.5,
                                      ))),
                            ),
                            Expanded(
                                child: Visibility(
                              visible:
                                  tagList.isNotEmpty == true ? true : false,
                              child: Container(
                                //color: Colors.yellow,
                                child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: tagList.length,
                                    shrinkWrap: true,
                                    itemBuilder: ((context, dataindex) {
                                      return Padding(
                                        padding: const EdgeInsets.all(2.0),
                                        child: Chip(
                                          label: Text(
                                            "${tagList[dataindex]}",
                                            style: TextStyle(
                                              color: Color(0xFF818181),
                                              fontFamily: "Montserrat",
                                              fontWeight: FontWeight.w600,
                                              letterSpacing: 1,
                                            ),
                                          ),
                                        ),
                                      );
                                      // return ListTile(
                                      //   onTap: () {
                                      //     tagList?[index].add(controller
                                      //             .addAlbumuploadTag
                                      //             .value
                                      //             .addAlbumuploadTag?[
                                      //         dataindex]);
                                      //     Get.back();
                                      //   },
                                      //   title: Text(
                                      //     "${controller.addAlbumuploadTag.value.addAlbumuploadTag?[dataindex]}",
                                      //     style: TextStyle(
                                      //       color:
                                      //           Color(0xFF818181),
                                      //       fontFamily:
                                      //           "Montserrat",
                                      //       fontWeight:
                                      //           FontWeight.w600,
                                      //       letterSpacing: 1,
                                      //     ),
                                      //   ),
                                      // );
                                    })),
                              ),
                            ))
                          ],
                        ))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    loader = Loader.overlayEntry(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
        title: Text("Upload Short Video",
            style: TextStyle(
              color: Color(0xFF6790D3),
              fontFamily: "Montserrat",
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            )),
      ),
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: body(height, width),
      bottomSheet: BottomSheet(
          onClosing: () {},
          builder: (cnt) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      blurRadius: 1,
                      color: Colors.grey.shade300,
                      blurStyle: BlurStyle.outer,
                      spreadRadius: 0)
                ],
              ),

              //Only visible to parents
              height: height * 0.07,
              width: width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ElevatedButton(
                      style: ButtonStyle(
                          backgroundColor:
                              MaterialStateProperty.all(Colors.green.shade600),
                          shape: MaterialStateProperty.all(StadiumBorder())),
                      onPressed: () async {
                        // uploadAlbumList.forEach((element) {
                        //   print(element.toString());
                        //   print("____");
                        // });
                        // });
                        Map shortVideoDetail = {
                          "shortVideoFileDuration": Get
                              .parameters['shortVideoFileDuration']
                              .toString(),
                          "shortVideoFilevideoCreationdate": Get
                              .parameters['shortVideoFilevideoCreationdate']
                              .toString(),
                          "shortVideoFileThumbnail": Get
                              .parameters['shortVideoFileThumbnail']
                              .toString(),
                          "shortVideoFilePath": Get.arguments.path.toString(),
                          "description": albumDescription.text.toString(),
                          "tags": tagListId.toList()
                        };
                        Get.toNamed("/ShortVideoUpload",
                            arguments: shortVideoDetail,
                            parameters: {
                              "shortVideoFileDuration": Get
                                  .parameters['shortVideoFileDuration']
                                  .toString(),
                              "shortVideoFilevideoCreationdate": Get
                                  .parameters['shortVideoFilevideoCreationdate']
                                  .toString(),
                              "shortVideoFileThumbnail": Get
                                  .parameters['shortVideoFileThumbnail']
                                  .toString()
                            });
                        print(shortVideoDetail.toString());
                      },
                      child: Text("next",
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
