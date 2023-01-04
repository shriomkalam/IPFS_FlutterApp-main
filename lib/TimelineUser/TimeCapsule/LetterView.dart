import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_video_info/flutter_video_info.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:network_to_file_image/network_to_file_image.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:path/path.dart' as path;
import '../../Api_Repository/ApiRepository.dart';
import '../../Constant/ConstantDetail.dart';
import '../../Constant/LoaderClass.dart';
import '../../VoiceMessanger/Voice_message.dart';
import '../Journal/AudioRecorder/AudioRecorder.dart';
import '../UserTimeline.dart';

class ViewSentLetter extends StatefulWidget {
  const ViewSentLetter({Key? key}) : super(key: key);

  @override
  State<ViewSentLetter> createState() => _ViewSentLetterState();
}

class _ViewSentLetterState extends State<ViewSentLetter> {
  TextEditingController selectDate = TextEditingController();
  TextEditingController story = TextEditingController();
  List contentWithDescription = [];
  List contentAndDescription = [];
  List contentFiles = [];
  List childId = [];
  OverlayEntry? loader;
  MyController myController = Get.put(MyController());
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    selectDate.text = "Not Set";
    contentWithDescription.clear();
    contentFiles.clear();
    contentWithDescription.add(
      TextField(
        keyboardType: TextInputType.multiline,
        maxLines: null,
        autofocus: false,
        //  focusNode: FocusNode(canRequestFocus: false),
        inputFormatters: [
          FilteringTextInputFormatter.deny(
              RegExp("[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]")),
          // FilteringTextInputFormatter.allow(RegExp("[a-zA-Z0-9 ]"))
        ],
        textInputAction: TextInputAction.done,
        controller: story,
        style: const TextStyle(
          fontSize: 16,
          color: Color(0xFF818181),
        ),
        enableInteractiveSelection: true,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: "Write album name stories from these days..",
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
    );
  }

  getDuration(videoFile) async {
    final videoInfo = FlutterVideoInfo();

    var info = videoInfo.getVideoInfo(videoFile.toString());

    var information = await info;
    var duration =
        "${(((double.parse(information!.duration.toString()) / 1000) / 60)).toStringAsFixed(2)}";
    return duration.toString();
  }

  getThumb(videoFile) async {
    final fileName = await VideoThumbnail.thumbnailFile(
      video: "${videoFile.toString()}",
      thumbnailPath: (await getTemporaryDirectory()).path,
      imageFormat: ImageFormat.PNG,
      // maxHeight:
      //     64, // specify the height of the thumbnail, let the width auto-scaled to keep the source aspect ratio
      quality: 100,
    );
    return fileName.toString();
  }

  void letterSend(Object modal, var loader, var context) async {
    ApiRepository().sendLetter(modal).then((value) async {
      Loader.hideLoader(loader);
      if (value != null) {
        var jsonData = jsonDecode(value.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            if (Shared.pref?.getString("childId") != null &&
                Shared.pref?.getString("childName") != null) {
              Shared.pref?.setString(
                  "childId", "${Shared.pref?.getString("childId").toString()}");
              Shared.pref?.setString("childName",
                  "${Shared.pref?.getString("childName").toString()}");
            }

            Future.delayed(const Duration(milliseconds: 1000))
                .then((value) => Get.offAllNamed("/UserTimeline"));
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void letterSaveToDraft(Object modal, var loader, var context) async {
    ApiRepository().saveLetterToDraft(modal).then((value) async {
      Loader.hideLoader(loader);
      if (value != null) {
        var jsonData = jsonDecode(value.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            if (Shared.pref?.getString("childId") != null &&
                Shared.pref?.getString("childName") != null) {
              Shared.pref?.setString(
                  "childId", "${Shared.pref?.getString("childId").toString()}");
              Shared.pref?.setString("childName",
                  "${Shared.pref?.getString("childName").toString()}");
            }

            Future.delayed(const Duration(milliseconds: 1000))
                .then((value) => Get.offAllNamed("/UserTimeline"));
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
    // log("filename $filename  and appDocsDir!.path ${appDocsDir!.path}");
    String pathName = path.join(
        appDocsDir!.path, filename.toString().split("/").last.toString());
    return File(pathName);
  }

  Widget getImages(var url) {
    return Image(
        fit: BoxFit.cover,
        image: NetworkToFileImage(
          url: "${url}",
          file: fileFromDocsDir("${url.toString()}"),
          debug: true,
        ));
  }

  void letterDelete(letterID) {
    ApiRepository().letterDelete(letterID).then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        log(value.toString());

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

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context);
    Widget body() {
      return GestureDetector(
        onTap: () {
          print(myController.particularChildLetter.value.particularChildLetter
              ?.toJson());
        },
        child: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Container(
            height: height,
            width: width,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                    visualDensity: VisualDensity.comfortable,
                    minLeadingWidth: 10,
                    contentPadding: EdgeInsets.symmetric(horizontal: 5),
                    horizontalTitleGap: 10,
                    leading: const Image(
                        image: AssetImage("assets/images/userPic.png")),
                    title: Obx(() {
                      return Text(
                        "To ${(myController.particularChildLetter.value.particularChildLetter?.childName.capitalizeFirst.toString() ?? "")}",
                        style: TextStyle(
                          color: Color(0xFF6790D3),
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    })),
                Container(
                  width: width * 0.8,
                  // color: Colors.red,
                  margin: EdgeInsets.symmetric(horizontal: 5),
                  child: Row(
                    children: [
                      Container(
                        width: width * 0.35,
                        //color: Colors.blue,
                        alignment: Alignment.centerLeft,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image(
                              image: AssetImage("assets/images/calendar.png"),
                            ),
                            Text(
                              "Delivery Date :",
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5),
                            )
                          ],
                        ),
                      ),
                      Container(
                          width: width * 0.3,
                          // color: Colors.red,
                          alignment: Alignment.centerLeft,
                          child: Obx(() {
                            return FittedBox(
                              child: Text(
                                "${myController.particularChildLetter.value.particularChildLetter?.deliveryDate.toString()}",
                                style: const TextStyle(
                                    color: Color(0xFF818181),
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.5),
                              ),
                            );
                          })
                          // TextField(
                          //   readOnly: true,
                          //   autofocus: false,
                          //   controller: selectDate,
                          //   textAlign: TextAlign.left,
                          //   style: const TextStyle(fontSize: 16, letterSpacing: 0.5),
                          //   enableInteractiveSelection: true,
                          //   decoration: InputDecoration(
                          //     suffixIconConstraints: const BoxConstraints(
                          //       minHeight: 10,
                          //       minWidth: 10,
                          //     ),
                          //     suffixIcon: GestureDetector(
                          //         onTap: () async {
                          //           // selectDate.clear();
                          //           print("object");
                          //           DateTime? date = await showDatePicker(
                          //               context: context,
                          //               initialDate: DateTime.now(),
                          //               firstDate: DateTime.now(),
                          //               currentDate: DateTime.now(),
                          //               lastDate: DateTime(2050));

                          //           date != null
                          //               ? selectDate.text =
                          //                   "${date.year}-${date.month}-${date.day}"
                          //               : selectDate.text =
                          //                   "${DateTime.now().toString().substring(0, 10)}";
                          //         },
                          //         child: Icon(
                          //           Icons.arrow_drop_down_sharp,
                          //         )),
                          //     hintText: "",
                          //     hintStyle: const TextStyle(
                          //       color: Color(0xFF818181),
                          //       fontFamily: "Montserrat",
                          //       fontWeight: FontWeight.w600,
                          //     ),
                          //     isCollapsed: true,
                          //     border: InputBorder.none,
                          //     contentPadding: const EdgeInsets.only(top: 8),
                          //     counter: const Offstage(),
                          //   ),
                          // ),

                          ),
                    ],
                  ),
                ),

                Expanded(
                  child: Obx(() {
                    return ListView.builder(
                        itemCount: myController.particularChildLetter.value
                                .particularChildLetter?.contents.length ??
                            0,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        physics: ScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemBuilder: (cnt, index) {
                          return Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),

                            alignment: Alignment.centerLeft,

                            child: Stack(
                              alignment: Alignment.topRight,
                              children: [
                                (myController
                                            .particularChildLetter
                                            .value
                                            .particularChildLetter
                                            ?.contents[index]
                                            .ipfsUrl ==
                                        null)
                                    ? Text(
                                        myController
                                                    .particularChildLetter
                                                    .value
                                                    .particularChildLetter
                                                    ?.contents[index]
                                                    .description ==
                                                null
                                            ? ''
                                            : "${myController.particularChildLetter.value.particularChildLetter?.contents[index].description.toString()}",
                                        style: const TextStyle(
                                          color: Color(0xFF818181),
                                          fontFamily: "Montserrat",
                                          fontWeight: FontWeight.w600,
                                        ),
                                      )
                                    : (myController
                                            .particularChildLetter
                                            .value
                                            .particularChildLetter!
                                            .contents[index]
                                            .url
                                            .toString()
                                            .endsWith("mp4"))
                                        ? Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              GestureDetector(
                                                onTap: () {
                                                  Get.toNamed(
                                                      "/JournalPreviewAlbumImageAndVideo",
                                                      arguments: myController
                                                          .particularChildLetter
                                                          .value
                                                          .particularChildLetter!
                                                          .contents[index]
                                                          .url
                                                          .toString());
                                                },
                                                child: SizedBox(
                                                  height: 200,
                                                  width: 200,
                                                  child: Stack(
                                                    fit: StackFit.expand,
                                                    children: [
                                                      getImages(myController
                                                          .particularChildLetter
                                                          .value
                                                          .particularChildLetter!
                                                          .contents[index]
                                                          .thumbUrl),
                                                      Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .end,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .end,
                                                        children: [
                                                          Container(
                                                            decoration: BoxDecoration(
                                                                color: Colors
                                                                    .black26,
                                                                borderRadius: BorderRadius
                                                                    .all(Radius
                                                                        .circular(
                                                                            10))),
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        5),
                                                            child: Text(
                                                                "${(double.parse(myController.particularChildLetter.value.particularChildLetter!.contents[index].duration.toString()) / 60).toStringAsFixed(2)}",
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .white,
                                                                    fontFamily:
                                                                        "Montserrat",
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    letterSpacing:
                                                                        0.5)),
                                                          )
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              SizedBox(
                                                height: 5,
                                              ),
                                              Visibility(
                                                visible: myController
                                                        .particularChildLetter
                                                        .value
                                                        .particularChildLetter
                                                        ?.contents[index]
                                                        .description !=
                                                    null,
                                                child: Text(
                                                  myController
                                                          .particularChildLetter
                                                          .value
                                                          .particularChildLetter
                                                          ?.contents[index]
                                                          .description
                                                          .toString() ??
                                                      "",
                                                  style: const TextStyle(
                                                    color: Color(0xFF818181),
                                                    fontFamily: "Montserrat",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              )
                                            ],
                                          )
                                        : (myController
                                                .particularChildLetter
                                                .value
                                                .particularChildLetter!
                                                .contents[index]
                                                .url
                                                .toString()
                                                .endsWith("m4a"))
                                            ? Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  VoiceMessage(
                                                    meBgColor: Colors.blue,
                                                    audioSrc:
                                                        '${myController.particularChildLetter.value.particularChildLetter!.contents[index].url.toString()}',
                                                    played:
                                                        false, // To show played badge or not.
                                                    me: true, // Set message side.
                                                    onPlay:
                                                        () {}, // Do something when voice played.
                                                    player: AudioPlayer(),
                                                  ),
                                                  SizedBox(
                                                    height: 5,
                                                  ),
                                                  Visibility(
                                                    visible: myController
                                                            .particularChildLetter
                                                            .value
                                                            .particularChildLetter
                                                            ?.contents[index]
                                                            .description !=
                                                        null,
                                                    child: Text(
                                                      myController
                                                              .particularChildLetter
                                                              .value
                                                              .particularChildLetter
                                                              ?.contents[index]
                                                              .description
                                                              .toString() ??
                                                          "",
                                                      style: const TextStyle(
                                                        color:
                                                            Color(0xFF818181),
                                                        fontFamily:
                                                            "Montserrat",
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              )
                                            : Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(50)),
                                                    height: 200,
                                                    width: 200,
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          Get.toNamed(
                                                              "/JournalPreviewAlbumImageAndVideo",
                                                              arguments: myController
                                                                  .particularChildLetter
                                                                  .value
                                                                  .particularChildLetter!
                                                                  .contents[
                                                                      index]
                                                                  .url
                                                                  .toString());
                                                        },
                                                        child: getImages(myController
                                                            .particularChildLetter
                                                            .value
                                                            .particularChildLetter!
                                                            .contents[index]
                                                            .url),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 5,
                                                  ),
                                                  Visibility(
                                                    visible: myController
                                                            .particularChildLetter
                                                            .value
                                                            .particularChildLetter
                                                            ?.contents[index]
                                                            .description !=
                                                        null,
                                                    child: Text(
                                                      myController
                                                              .particularChildLetter
                                                              .value
                                                              .particularChildLetter
                                                              ?.contents[index]
                                                              .description
                                                              .toString() ??
                                                          "",
                                                      style: const TextStyle(
                                                        color:
                                                            Color(0xFF818181),
                                                        fontFamily:
                                                            "Montserrat",
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                // Visibility(
                                //   visible: (contentFiles[index].runtimeType !=
                                //       TextEditingController),
                                //   child: IconButton(
                                //       splashRadius: 20,
                                //       padding: EdgeInsets.only(
                                //           left: 15, top: 2, bottom: 40),
                                //       onPressed: () {
                                //         contentFiles.remove(contentFiles[index]);
                                //         setState(() {});
                                //       },
                                //       icon: Icon(
                                //         Icons.cancel,
                                //         color: Colors.red,
                                //       )),
                                // )
                              ],
                            ),
                            //  color: Colors.red,
                          );
                        });
                  }),
                ),

                SizedBox(
                  height: 80,
                )
                // Expanded(
                //   child: Column(
                //     children: [
                //       Container(
                //         width: width * 0.9,
                //         margin: EdgeInsets.symmetric(horizontal: 10),
                //         color: Colors.green,
                //         alignment: Alignment.topLeft,
                //         child: TextField(
                //           keyboardType: TextInputType.multiline,
                //           maxLines: null,

                //           autofocus: false,
                //           //  focusNode: FocusNode(canRequestFocus: false),
                //           inputFormatters: [
                //             FilteringTextInputFormatter.deny(RegExp(
                //                 "[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]")),
                //             FilteringTextInputFormatter.allow(
                //                 RegExp("[a-zA-Z0-9 ]"))
                //           ],
                //           controller: story,
                //           style: const TextStyle(
                //             fontSize: 16,
                //             color: Color(0xFF818181),
                //           ),
                //           enableInteractiveSelection: true,
                //           decoration: InputDecoration(
                //             border: InputBorder.none,
                //             hintText: "Write album name stories from these days..",
                //             hintStyle: TextStyle(
                //               color: Color(0xFF818181),
                //               fontFamily: "Montserrat",
                //               fontWeight: FontWeight.w600,
                //             ),
                //             isCollapsed: true,
                //             contentPadding: EdgeInsets.symmetric(vertical: 5),
                //             counter: Offstage(),
                //           ),
                //         ),
                //       ),
                //       Container(
                //         width: width * 0.9,
                //         margin: EdgeInsets.symmetric(horizontal: 10),
                //         color: Colors.blue,
                //       )
                //     ],
                //   ),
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
        actions: [
          //   TextButton(
          //       onPressed: () {
          //         List files = ["xyz.textfile"];
          //         List description = [];
          //         List filesWithDescription = [];
          //         contentAndDescription.clear();
          //         files.clear();
          //         description.clear();
          //         filesWithDescription.clear();
          //         files.add("xyz.textfile");
          //         if (childId.isEmpty) {
          //           Constant.showSnackbar(msg: "Please Select Child");
          //         } else if (selectDate.text.toString() == "Not Set") {
          //           Constant.showSnackbar(msg: "Please Set Date");
          //         } else {
          //           if (contentFiles.isNotEmpty) {
          //             print("widh");
          //             contentAndDescription = contentFiles;
          //             print("$contentAndDescription");

          //             if (contentAndDescription.isNotEmpty) {
          //               contentAndDescription.forEach((element) {
          //                 if (element.runtimeType == TextEditingController) {
          //                   print(element.text.toString());
          //                   description.add(element.text.toString());
          //                 } else {
          //                   files.add(element);
          //                 }
          //               });
          //               for (var i = 0; i < files.length; i++) {
          //                 if (files[i].toString().endsWith("textfile")) {
          //                   filesWithDescription.add({
          //                     "date": selectDate.text.toString(),
          //                     "childs_id": childId.toList(),
          //                     "content": "",
          //                     "thumb": "",
          //                     "duration": "",
          //                     "description": description[i].toString()
          //                   });
          //                 } else if (files[i].path.toString().endsWith("mp4")) {
          //                   filesWithDescription.add({
          //                     "date": selectDate.text.toString(),
          //                     "childs_id": childId.toList(),
          //                     "content": files[i],
          //                     "thumb": files[i],
          //                     "duration": files[i],
          //                     "description": description[i].toString()
          //                   });
          //                 } else if (files[i].path.toString().endsWith("m4a")) {
          //                   // print(files[i].path);
          //                   filesWithDescription.add({
          //                     "date": selectDate.text.toString(),
          //                     "childs_id": childId.toList(),
          //                     "content": files[i],
          //                     "thumb": "",
          //                     "duration": "",
          //                     "description": description[i].toString()
          //                   });
          //                 } else {
          //                   filesWithDescription.add({
          //                     "date": selectDate.text.toString(),
          //                     "childs_id": childId.toList(),
          //                     "content": files[i],
          //                     "thumb": "".toString(),
          //                     "duration": "".toString(),
          //                     "description": description[i].toString()
          //                   });
          //                 }
          //               }
          //               print(filesWithDescription.toList().toString());
          //             }
          //             Overlay.of(context)!.insert(loader!);
          //             letterSaveToDraft(filesWithDescription, loader, context);
          //           } else if (contentWithDescription
          //               .first.controller.text.isNotEmpty) {
          //             print("without");
          //             contentAndDescription
          //                 .add(contentWithDescription.first.controller);

          //             if (contentAndDescription.isNotEmpty) {
          //               contentAndDescription.forEach((element) {
          //                 if (element.runtimeType == TextEditingController) {
          //                   print(element.text.toString());
          //                   description.add(element.text.toString());
          //                 } else {
          //                   files.add(element);
          //                 }
          //               });
          //               for (var i = 0; i < files.length; i++) {
          //                 if (files[i].toString().endsWith("textfile")) {
          //                   filesWithDescription.add({
          //                     "date": selectDate.text.toString(),
          //                     "childs_id": childId.toList(),
          //                     "content": "",
          //                     "thumb": "",
          //                     "duration": "",
          //                     "description": description[i].toString()
          //                   });
          //                 } else if (files[i].path.toString().endsWith("mp4")) {
          //                   filesWithDescription.add({
          //                     "date": selectDate.text.toString(),
          //                     "childs_id": childId.toList(),
          //                     "content": files[i],
          //                     "thumb": files[i],
          //                     "duration": files[i],
          //                     "description": description[i].toString()
          //                   });
          //                 } else if (files[i].path.toString().endsWith("m4a")) {
          //                   // print(files[i].path);
          //                   filesWithDescription.add({
          //                     "date": selectDate.text.toString(),
          //                     "childs_id": childId.toList(),
          //                     "content": files[i],
          //                     "thumb": "",
          //                     "duration": "",
          //                     "description": description[i].toString()
          //                   });
          //                 } else {
          //                   filesWithDescription.add({
          //                     "date": selectDate.text.toString(),
          //                     "childs_id": childId.toList(),
          //                     "content": files[i],
          //                     "thumb": "".toString(),
          //                     "duration": "".toString(),
          //                     "description": description[i].toString()
          //                   });
          //                 }
          //               }
          //               Overlay.of(context)!.insert(loader!);
          //               letterSaveToDraft(
          //                   filesWithDescription, loader, context);
          //               print(filesWithDescription.toList().toString());
          //             }
          //           } else {
          //             Constant.showSnackbar(msg: "You haven't input anything");
          //           }
          //         }
          //       },
          //       child: Text("Save Draft",
          //           style: TextStyle(
          //             color: Color(0xFF818181),
          //             fontFamily: "Montserrat",
          //             fontWeight: FontWeight.w600,
          //             letterSpacing: 0.5,
          //           ))),
          TextButton(
              onPressed: () {
                Get.defaultDialog(
                    barrierDismissible: false,
                    radius: 10,
                    contentPadding: EdgeInsets.all(0),
                    actions: [
                      Container(
                        margin: EdgeInsets.all(5),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            FlatButton(
                                onPressed: () {
                                  Get.back();
                                  Overlay.of(context)!.insert(loader!);
                                  letterDelete(myController
                                      .particularChildLetter
                                      .value
                                      .particularChildLetter
                                      ?.id);
                                  print(myController.particularChildLetter.value
                                      .particularChildLetter?.id
                                      .toString());
                                },
                                child: Text(
                                  "YES",
                                  style: TextStyle(
                                      color: Color(0xFF818181),
                                      fontFamily: "Montserrat",
                                      fontWeight: FontWeight.w600,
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
                                      color: Color(0xFF818181),
                                      fontFamily: "Montserrat",
                                      fontWeight: FontWeight.w600,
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
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            // color:
                            // Colors.pink,
                            // width: constraints
                            //         .maxWidth *
                            //     0.7,
                            child: FittedBox(
                              child: Text(
                                "Are you sure want to delete?",
                                style: TextStyle(
                                    color: Color(0xFF6790D3),
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1,
                                    fontSize: 18),
                              ),
                            ),
                          )
                        ],
                      ),
                    ));
              },
              child: Text("Delete",
                  style: TextStyle(
                    color: Color(0xFF818181),
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  )))
        ],
        // title: const Text("Letter",
        //     textAlign: TextAlign.center,
        //     style: TextStyle(
        //       color: Color(0xFF6790D3),
        //       fontFamily: "Montserrat",
        //       fontWeight: FontWeight.w600,
        //       letterSpacing: 1,
        //     )),
      ),
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: body(),
    );
  }
}
// To parse this JSON data, do
//
//     final signUp = signUpFromJson(jsonString);
