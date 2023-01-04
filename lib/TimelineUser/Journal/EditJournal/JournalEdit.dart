import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:audioplayers/audioplayers.dart';
import 'package:intl/intl.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_video_info/flutter_video_info.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:ipfs_family_album/TimelineUser/AlbumImages/UserChildAlbumContent.dart';
import 'package:ipfs_family_album/TimelineUser/UsersChildAlbums/UserChildAlbum.dart';
import 'package:jiffy/jiffy.dart';
import 'package:network_to_file_image/network_to_file_image.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:path/path.dart' as path;
import '../../../Api_Repository/ApiRepository.dart';
import '../../../Constant/ConstantDetail.dart';
import '../../../Constant/LoaderClass.dart';
import '../../../Constant/flutter_datetime_picker/flutter_datetime_picker.dart';
import '../../../Constant/flutter_datetime_picker/src/i18n_model.dart';
import '../../../VoiceMessanger/Voice_message.dart';
import '../../Journal/AudioRecorder/AudioRecorder.dart';
import '../../TimeCapsule/ChildLetters.dart';
import '../../UserTimeline.dart';
import '../../uploadAlbum/AccessVisiblity.dart';

class EditJournal extends StatefulWidget {
  const EditJournal({Key? key}) : super(key: key);

  @override
  State<EditJournal> createState() => _EditJournalState();
}

class _EditJournalState extends State<EditJournal> {
  TextEditingController selectDate = TextEditingController();
  TextEditingController story = TextEditingController();
  List contentWithDescription = [];

  List contentAndDescription = [];
  List editcontentAndDescription = [];

  List childId = [];
  OverlayEntry? loader;
  MyController myController = Get.put(MyController());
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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    myController.updatedateSelected(false);
    myController.updateeditJournalVisiblity(myController
        .userChildAlbumContent.value.userChildAlbumContent?.data.first.visible);
    // myController.isCheckeded.value.isChecked.forEach((element) {
    //   myController.updateIsChecked(
    //       false, myController.isCheckeded.value.isChecked.indexOf(element));
    // });

    selectDate.text = myController
            .userChildAlbumContent.value.userChildAlbumContent?.data.first.date
            .toString() ??
        "";
    contentWithDescription.clear();
    myController.contentFiles.value.contentFiles
        ?.clear(); //   TextEditingController controllerData =
    // TextEditingController();
    myController.editContentWithDescription.value.editContentWithDescription
        ?.clear();
    // editContentWithDescription.addAll(myController
    //         .particularChildLetter.value.particularChildLetter?.contents ??
    //     []);

    log(myController.userChildAlbumContent.value.userChildAlbumContent?.data
            .toList()
            .toString() ??
        "");

    for (var i = 0;
        i <
            int.parse(myController.userChildAlbumContent.value
                    .userChildAlbumContent?.data.length
                    .toString() ??
                "0");
        i++) {
      print(myController
          .userChildAlbumContent.value.userChildAlbumContent?.data[i].url
          .toString());
      print(myController
          .userChildAlbumContent.value.userChildAlbumContent?.data[i]
          .toString());
      TextEditingController controllerData = TextEditingController();
      controllerData.text = myController.userChildAlbumContent.value
                  .userChildAlbumContent?.data[i].description ==
              null
          ? ""
          : myController.userChildAlbumContent.value.userChildAlbumContent
              ?.data[i].description;
      myController.updateeditContentWithDescription({
        "controllerData": controllerData,
        "id": myController
            .userChildAlbumContent.value.userChildAlbumContent?.data[i].id
      });

      myController.updateeditContentWithDescription(myController
          .userChildAlbumContent.value.userChildAlbumContent?.data[i]);
    }
    myController.editContentWithDescription.value.editContentWithDescription!
        .forEach((element) {
      // print(element.runtimeType.toString()==       "_InternalLinkedHashMap<String, Object?>");
      if ((element.runtimeType.toString() ==
          "_InternalLinkedHashMap<String, Object?>")) {
      } else {
        print(element.url);
      }
    });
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
          hintText: "",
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

  void journalPost(var modal, var loader, var context) async {
    ApiRepository().updatePostJournal(modal).then((value) async {
      Loader.hideLoader(loader);
      log(value.toString());
      if (value != null) {
        log(value.toString());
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
            } else {
              Shared.pref
                  ?.setString("childId", "${jsonData['data']['child_id']}");
              Shared.pref
                  ?.setString("childName", "${jsonData['data']['child_name']}");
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

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context);
    Widget body() {
      return SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Container(
          height: height,
          width: width,
          // color: Colors.green,
          margin: const EdgeInsets.symmetric(vertical: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ListTile(
              //     visualDensity: VisualDensity.comfortable,
              //     minLeadingWidth: 10,
              //     contentPadding: EdgeInsets.symmetric(horizontal: 5),
              //     horizontalTitleGap: 10,
              //     leading: const Image(
              //         image: AssetImage("assets/images/userPic.png")),
              //     title: Obx(() {
              //       return Text(
              //         "To ${(myController.particularChildLetter.value.particularChildLetter?.childName.capitalizeFirst.toString() ?? "")}",
              //         style: TextStyle(
              //           color: Color(0xFF6790D3),
              //           fontFamily: "Montserrat",
              //           fontWeight: FontWeight.w600,
              //         ),
              //       );
              //     })),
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

                      child: TextField(
                        readOnly: true,
                        autofocus: false,
                        controller: selectDate,
                        textAlign: TextAlign.left,
                        style:
                            const TextStyle(fontSize: 16, letterSpacing: 0.5),
                        enableInteractiveSelection: true,
                        decoration: InputDecoration(
                          suffixIconConstraints: const BoxConstraints(
                            minHeight: 10,
                            minWidth: 10,
                          ),
                          suffixIcon: GestureDetector(
                              onTap: () async {
                                myController.updatedateSelected(false);
                                // selectDate.clear();
                                print("object");
                                String year = "", month = "", day = "";

                                myController.updateisChildOldest("");
                                DatePicker.showDatePicker(context,
                                    showTitleActions: true,
                                    minTime: DateTime.now(),
                                    maxTime: DateTime(2050, 1, 1),
                                    onChanged: (date) {
                                  final birthDaydate = Jiffy(
                                          "${date.year}-${date.month}-${date.day}")
                                      .fromNow();

                                  if (birthDaydate.contains("year") ||
                                      birthDaydate.contains("years")) {
                                    if (birthDaydate.split("").first == "in") {
                                      year = "1";
                                    } else {
                                      year =
                                          "${birthDaydate.split("")[0]}${birthDaydate.split("")[1]}";
                                    }
                                  } else if (birthDaydate.contains("month") ||
                                      birthDaydate.contains("months")) {
                                    if (birthDaydate.split("").first == "in") {
                                      month = "1";
                                    } else {
                                      month =
                                          "${birthDaydate.split("")[0]}${birthDaydate.split("")[1]}";
                                    }
                                  } else if (birthDaydate.contains("day") ||
                                      birthDaydate.contains("days")) {
                                    if (birthDaydate.split("").first == "in") {
                                      day = "1";
                                    } else {
                                      day =
                                          "${birthDaydate.split("")[0]}${birthDaydate.split("")[1]}";
                                    }
                                  } else {
                                    year = "";
                                    month = "";
                                    day = "";
                                  }

                                  // myController.updateisChildOldest(
                                  //     "${year.toString().isNotEmpty ? '${year.toString()}Y' : ''} ${(DateTime.now().month - date.month).isNegative ? "" : (DateTime.now().month - date.month) == 0 ? '' : '${(DateTime.now().month - date.month)}M'} ${(DateTime.now().day - date.day).isNegative ? "" : (DateTime.now().day - date.day) == 0 ? '' : '${(DateTime.now().day - date.day)}Ds'} ");

                                  print(myController
                                      .isChildOldest.value.isChildOldest
                                      ?.trim()
                                      .isEmpty);
                                }, onConfirm: (date) {
                                  selectDate.text =
                                      "${date.year}-${date.month}-${date.day}";
                                  myController.updatedateSelected(true);
                                }, onCancel: () {
                                  selectDate.text =
                                      "${myController.userChildAlbumContent.value.userChildAlbumContent?.data.first.date}";
                                  myController.updatedateSelected(false);
                                },
                                    currentTime: DateTime.now(),
                                    locale: LocaleType.en);
                              },
                              child: Icon(
                                Icons.arrow_drop_down_sharp,
                              )),
                          hintText: "",
                          hintStyle: const TextStyle(
                            color: Color(0xFF818181),
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                          ),
                          isCollapsed: true,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.only(top: 8),
                          counter: const Offstage(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ExpansionTile(
                onExpansionChanged: (v) {
                  print(v);
                },
                tilePadding: EdgeInsets.symmetric(horizontal: 5),
                title: Text(
                  "Privacy Settings",
                  maxLines: 1,
                  style: const TextStyle(
                    color: Color(0xFF818181),
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.w600,
                  ),
                ),
                children: [
                  Container(
                    height: height * 0.5,
                    width: width,
                    child: ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: visiblityAccess.length,
                        itemBuilder: (cnt, index) {
                          return Obx(() {
                            return RadioListTile(
                              contentPadding: EdgeInsets.zero,
                              isThreeLine: false,
                              visualDensity: VisualDensity.comfortable,
                              groupValue: myController.editJournalVisiblity
                                  .value.editJournalVisiblity,
                              subtitle: Text(
                                  visiblityAccess[index].description.toString(),
                                  style: TextStyle(
                                    color: Color(0xFF818181),
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1,
                                  )),
                              title: Text(
                                  visiblityAccess[index]
                                      .title
                                      .toString(), //818181
                                  style: TextStyle(
                                    color: Color(0xFF6790D3),
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1,
                                  )),
                              value: visiblityAccess[index].value.toString(),
                              activeColor: Colors.blue,
                              onChanged: (value) {
                                myController.updateeditJournalVisiblity(value);
                                // setState(() {
                                //   groupValue[index][index] =
                                //       value.toString();
                                //   selectAnswers?[index] =
                                //       value.toString();
                                // });

                                //print(selectAnswers.toString());
                              },
                            );
                          });
                        }),
                  ),
                ],
              ),

              Expanded(
                child: Container(
                  //  color: Colors.red,
                  child: ListView(
                    children: [
                      Obx(() {
                        return ListView.builder(
                            itemCount: myController.editContentWithDescription
                                    .value.editContentWithDescription?.length ??
                                0,
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            physics: NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.zero,
                            itemBuilder: (cnt, index) {
                              return Container(
                                margin: EdgeInsets.symmetric(horizontal: 10),

                                alignment: Alignment.centerLeft,

                                child: Stack(
                                  alignment: Alignment.topRight,
                                  children: [
                                    (myController
                                                .editContentWithDescription
                                                .value
                                                .editContentWithDescription?[
                                                    index]
                                                .runtimeType
                                                .toString() ==
                                            "_InternalLinkedHashMap<String, Object?>")
                                        ? TextField(
                                            keyboardType:
                                                TextInputType.multiline,
                                            maxLines: null,
                                            autofocus: false,
                                            textInputAction:
                                                TextInputAction.send,
                                            inputFormatters: [
                                              FilteringTextInputFormatter.deny(
                                                  RegExp(
                                                      "[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]")),
                                              // FilteringTextInputFormatter.allow(
                                              //     RegExp("[a-zA-Z0-9 ]"))
                                            ],
                                            controller: myController
                                                    .editContentWithDescription
                                                    .value
                                                    .editContentWithDescription?[
                                                index]['controllerData'],
                                            style: const TextStyle(
                                              fontSize: 16,
                                              color: Color(0xFF818181),
                                            ),
                                            decoration: InputDecoration(
                                              border: InputBorder.none,
                                              hintText: "",
                                              hintStyle: TextStyle(
                                                color: Color(0xFF818181),
                                                fontFamily: "Montserrat",
                                                fontWeight: FontWeight.w600,
                                              ),
                                              isCollapsed: true,
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      vertical: 5),
                                              counter: Offstage(),
                                            ),
                                          )
                                        : (myController
                                                .editContentWithDescription
                                                .value
                                                .editContentWithDescription![
                                                    index]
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
                                                              .editContentWithDescription
                                                              .value
                                                              .editContentWithDescription![
                                                                  index]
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
                                                              .editContentWithDescription
                                                              .value
                                                              .editContentWithDescription![
                                                                  index]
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
                                                                    borderRadius:
                                                                        BorderRadius.all(
                                                                            Radius.circular(10))),
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                        horizontal:
                                                                            5),
                                                                child: Text(
                                                                    "${(double.parse(myController.editContentWithDescription.value.editContentWithDescription![index].duration.toString()) / 60).toStringAsFixed(2)}",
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

                                                  // Visibility(
                                                  //   visible:
                                                  //       editContentWithDescription[
                                                  //                   index]
                                                  //               .description !=
                                                  //           null,
                                                  //   child: Text(
                                                  //     editContentWithDescription[
                                                  //             index]
                                                  //         .description
                                                  //         .toString(),
                                                  //     maxLines: 1,
                                                  //     style: const TextStyle(
                                                  //       color: Color(0xFF818181),
                                                  //       fontFamily: "Montserrat",
                                                  //       fontWeight:
                                                  //           FontWeight.w600,
                                                  //     ),
                                                  //   ),
                                                  // )
                                                ],
                                              )
                                            : (myController
                                                    .editContentWithDescription
                                                    .value
                                                    .editContentWithDescription![
                                                        index]
                                                    .url
                                                    .toString()
                                                    .endsWith("m4a"))
                                                ? Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      VoiceMessage(
                                                        meBgColor: Colors.blue,
                                                        audioSrc:
                                                            '${myController.editContentWithDescription.value.editContentWithDescription![index].url.toString()}',
                                                        played:
                                                            false, // To show played badge or not.
                                                        me: true, // Set message side.
                                                        onPlay:
                                                            () {}, // Do something when voice played.
                                                        player: AudioPlayer(),
                                                      ),

                                                      // Visibility(
                                                      //   visible:
                                                      //       editContentWithDescription[
                                                      //                   index]
                                                      //               .description !=
                                                      //           null,
                                                      //   child: Text(
                                                      //     editContentWithDescription[
                                                      //             index]
                                                      //         .description
                                                      //         .toString(),
                                                      //     maxLines: 1,
                                                      //     style: const TextStyle(
                                                      //       color:
                                                      //           Color(0xFF818181),
                                                      //       fontFamily:
                                                      //           "Montserrat",
                                                      //       fontWeight:
                                                      //           FontWeight.w600,
                                                      //     ),
                                                      //   ),
                                                      // )
                                                    ],
                                                  )
                                                : Visibility(
                                                    visible: myController
                                                                .editContentWithDescription
                                                                .value
                                                                .editContentWithDescription![
                                                                    index]
                                                                .url !=
                                                            null
                                                        ? true
                                                        : false,
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          decoration: BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          50)),
                                                          height: 200,
                                                          width: 200,
                                                          child: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                            child:
                                                                GestureDetector(
                                                              onTap: () {
                                                                Get.toNamed(
                                                                    "/JournalPreviewAlbumImageAndVideo",
                                                                    arguments: myController
                                                                        .editContentWithDescription
                                                                        .value
                                                                        .editContentWithDescription![
                                                                            index]
                                                                        .url
                                                                        .toString());
                                                              },
                                                              child: getImages(
                                                                  myController
                                                                      .editContentWithDescription
                                                                      .value
                                                                      .editContentWithDescription![
                                                                          index]
                                                                      .url),
                                                            ),
                                                          ),
                                                        ),

                                                        // Visibility(
                                                        //   visible:
                                                        //       editContentWithDescription[
                                                        //                   index]
                                                        //               .description !=
                                                        //           null,
                                                        //   child: Text(
                                                        //     editContentWithDescription[
                                                        //             index]
                                                        //         .description
                                                        //         .toString(),
                                                        //     maxLines: 1,
                                                        //     style: const TextStyle(
                                                        //       color:
                                                        //           Color(0xFF818181),
                                                        //       fontFamily:
                                                        //           "Montserrat",
                                                        //       fontWeight:
                                                        //           FontWeight.w600,
                                                        //     ),
                                                        //   ),
                                                        // )
                                                      ],
                                                    ),
                                                  ),
                                    Visibility(
                                      visible: (myController
                                                      .editContentWithDescription
                                                      .value
                                                      .editContentWithDescription?[
                                                          index]
                                                      .runtimeType
                                                      .toString() !=
                                                  "_InternalLinkedHashMap<String, Object?>" &&
                                              myController
                                                      .editContentWithDescription
                                                      .value
                                                      .editContentWithDescription![
                                                          index]
                                                      .url !=
                                                  null)
                                          ? true
                                          : false,
                                      child: IconButton(
                                          splashRadius: 20,
                                          padding: EdgeInsets.only(
                                              left: 15, top: 2, bottom: 40),
                                          onPressed: () {
                                            print(myController
                                                    .editContentWithDescription
                                                    .value
                                                    .editContentWithDescription![
                                                        index]
                                                    .url ==
                                                null);

                                            myController
                                                .updateeditContentWithDescriptionremove(
                                                    myController
                                                        .editContentWithDescription
                                                        .value
                                                        .editContentWithDescription![index]);
                                          },
                                          icon: Icon(
                                            Icons.cancel,
                                            color: Colors.red,
                                          )),
                                    )
                                  ],
                                ),
                                //  color: Colors.red,
                              );
                            });
                      }),
                      Obx(() {
                        return Visibility(
                          visible: myController
                                  .contentFiles.value.contentFiles!.isNotEmpty
                              ? true
                              : false,
                          child: ListView.builder(
                              itemCount: myController
                                  .contentFiles.value.contentFiles?.length,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              physics: NeverScrollableScrollPhysics(),
                              padding: EdgeInsets.zero,
                              itemBuilder: (cnt, index) {
                                print(
                                    "controller check ${myController.contentFiles.value.contentFiles?[index].runtimeType == TextEditingController}");
                                return Container(
                                  margin: EdgeInsets.symmetric(horizontal: 10),
                                  // margin: EdgeInsets.symmetric(vertical: 2),
                                  alignment: Alignment.centerLeft,
                                  child: Stack(
                                    alignment: Alignment.topRight,
                                    children: [
                                      (myController
                                                  .contentFiles
                                                  .value
                                                  .contentFiles?[index]
                                                  .runtimeType ==
                                              TextEditingController)
                                          ? TextField(
                                              keyboardType:
                                                  TextInputType.multiline,
                                              maxLines: null,
                                              autofocus: false,
                                              textInputAction:
                                                  TextInputAction.send,
                                              inputFormatters: [
                                                FilteringTextInputFormatter
                                                    .deny(RegExp(
                                                        "[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]")),
                                                FilteringTextInputFormatter
                                                    .allow(
                                                        RegExp("[a-zA-Z0-9 ]"))
                                              ],
                                              controller: myController
                                                  .contentFiles
                                                  .value
                                                  .contentFiles?[index],
                                              style: const TextStyle(
                                                fontSize: 16,
                                                color: Color(0xFF818181),
                                              ),
                                              decoration: InputDecoration(
                                                border: InputBorder.none,
                                                hintText: "",
                                                hintStyle: TextStyle(
                                                  color: Color(0xFF818181),
                                                  fontFamily: "Montserrat",
                                                  fontWeight: FontWeight.w600,
                                                ),
                                                isCollapsed: true,
                                                contentPadding:
                                                    EdgeInsets.symmetric(
                                                        vertical: 5),
                                                counter: Offstage(),
                                              ),
                                            )
                                          : (myController.contentFiles.value
                                                  .contentFiles![index].path
                                                  .toString()
                                                  .endsWith("mp4"))
                                              ? Container(
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              50)),
                                                  height: 200,
                                                  width: 200,
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      print("object");
                                                      Get.toNamed(
                                                          "/PreviewAlbumImageAndVideo",
                                                          arguments: myController
                                                              .contentFiles
                                                              .value
                                                              .contentFiles![
                                                                  index]
                                                              .path
                                                              .toString());
                                                    },
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                      child: Stack(
                                                          fit: StackFit.expand,
                                                          children: [
                                                            FutureBuilder(
                                                                future: getThumb(myController
                                                                    .contentFiles
                                                                    .value
                                                                    .contentFiles![
                                                                        index]
                                                                    .path
                                                                    .toString()),
                                                                builder: (cnt,
                                                                    data) {
                                                                  return (data.connectionState ==
                                                                          ConnectionState
                                                                              .done)
                                                                      ? Container(
                                                                          // child: Text(data
                                                                          //     .data
                                                                          //     .toString()),
                                                                          //color: Colors.grey[300],

                                                                          child: Image.file(
                                                                              File(data.data.toString()),
                                                                              alignment: Alignment.centerLeft,
                                                                              fit: BoxFit.cover),
                                                                        )
                                                                      : Center(
                                                                          child:
                                                                              CircularProgressIndicator(),
                                                                        );
                                                                }),
                                                            Container(
                                                              decoration: BoxDecoration(
                                                                  color: Colors
                                                                      .black12,
                                                                  borderRadius:
                                                                      BorderRadius.all(
                                                                          Radius.circular(
                                                                              10))),
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                      horizontal:
                                                                          5),
                                                              // child: Text(data
                                                              //     .data
                                                              //     .toString()),
                                                              //color: Colors.grey[300],
                                                              alignment: Alignment
                                                                  .bottomRight,
                                                              child:
                                                                  FutureBuilder(
                                                                      future: getDuration(myController
                                                                          .contentFiles
                                                                          .value
                                                                          .contentFiles![
                                                                              index]
                                                                          .path
                                                                          .toString()),
                                                                      builder: (cnt,
                                                                          data) {
                                                                        return (data.connectionState ==
                                                                                ConnectionState.done)
                                                                            ? Container(
                                                                                // child: Text(data
                                                                                //     .data
                                                                                //     .toString()),
                                                                                //color: Colors.grey[300],

                                                                                child: Text(data.data.toString().replaceAll(".", ":"), style: TextStyle(color: Colors.white, fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 0.5)),
                                                                              )
                                                                            : Text("");
                                                                      }),
                                                            )
                                                          ]),
                                                    ),
                                                  ),
                                                )
                                              : (myController.contentFiles.value
                                                      .contentFiles![index].path
                                                      .toString()
                                                      .endsWith("m4a"))
                                                  ? VoiceMessage(
                                                      meBgColor: Colors.blue,
                                                      audioSrc:
                                                          '${myController.contentFiles.value.contentFiles![index].path.toString()}',
                                                      played:
                                                          false, // To show played badge or not.
                                                      me: true, // Set message side.
                                                      onPlay:
                                                          () {}, // Do something when voice played.
                                                      player: AudioPlayer(),
                                                    )
                                                  : Container(
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      50)),
                                                      height: 200,
                                                      width: 200,
                                                      child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                        child: GestureDetector(
                                                          onTap: () {
                                                            Get.toNamed(
                                                                "/PreviewAlbumImageAndVideo",
                                                                arguments: myController
                                                                    .contentFiles
                                                                    .value
                                                                    .contentFiles![
                                                                        index]
                                                                    .path
                                                                    .toString());
                                                          },
                                                          child: Image.file(
                                                              File(myController
                                                                  .contentFiles
                                                                  .value
                                                                  .contentFiles![
                                                                      index]
                                                                  .path
                                                                  .toString()),
                                                              alignment: Alignment
                                                                  .centerLeft,
                                                              fit:
                                                                  BoxFit.cover),
                                                        ),
                                                      ),
                                                    ),
                                      Visibility(
                                        visible: (myController
                                                .contentFiles
                                                .value
                                                .contentFiles![index]
                                                .runtimeType !=
                                            TextEditingController),
                                        child: IconButton(
                                            splashRadius: 20,
                                            padding: EdgeInsets.only(
                                                left: 15, top: 2, bottom: 40),
                                            onPressed: () {
                                              myController.contentFiles.value
                                                  .contentFiles!
                                                  .remove(myController
                                                      .contentFiles
                                                      .value
                                                      .contentFiles![index]);
                                              setState(() {});
                                            },
                                            icon: Icon(
                                              Icons.cancel,
                                              color: Colors.red,
                                            )),
                                      )
                                    ],
                                  ),
                                  //  color: Colors.red,
                                );
                              }),
                        );
                      }),
                      Obx(() {
                        return Visibility(
                          visible: myController
                                  .contentFiles.value.contentFiles!.isNotEmpty
                              ? false
                              : true,
                          child: ListView.builder(
                              itemCount: contentWithDescription.length,
                              shrinkWrap: true,
                              itemBuilder: (cnt, index) {
                                return Container(
                                  child: contentWithDescription[index],
                                  alignment: Alignment.centerLeft,
                                  margin: EdgeInsets.symmetric(horizontal: 10),
                                );
                              }),
                        );
                      }),
                      SizedBox(
                        height: 350,
                      )
                    ],
                  ),
                ),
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
              ,
              SizedBox(
                height: 80,
              )
            ],
          ),
        ),
      );
    }

    return WillPopScope(
      onWillPop: () async {
        return await Get.defaultDialog(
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
                          Get.back(result: true);
                        },
                        child: Text(
                          "Confirm",
                          style: TextStyle(
                              color: Color(0xFF818181),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1,
                              fontSize: 18),
                        )),
                    FlatButton(
                        onPressed: () {
                          Get.back(result: false);
                        },
                        child: Text(
                          "Cancellation",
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
                    child: Text(
                      "If you exit the page now, you will lose any updates",
                      style: TextStyle(
                          color: Color(0xFF6790D3),
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1,
                          fontSize: 18),
                      textAlign: TextAlign.center,
                    ),
                  )
                ],
              ),
            )).then((value) {
          print("value $value");
          return value;
        });
      },
      child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
            actions: [
              TextButton(
                  onPressed: () {
                    print(
                        "visiblity ${myController.editJournalVisiblity.value.editJournalVisiblity}");
                    List files = ["xyz.textfile"];
                    List editfiles = [];
                    List description = [];
                    List addNewdescription = [];
                    List filesWithDescription = [];
                    List editContentandNewContent = [];
                    contentAndDescription.clear();
                    editContentandNewContent.clear();
                    addNewdescription.clear();
                    files.clear();
                    editfiles.clear();
                    description.clear();
                    files.add("xyz.textfile");

                    print("Date Selected ${selectDate.text.toString()}");
                    print(
                        "Date Selected ${selectDate.text.toString().replaceAll(" ", ",").split(",")}");

                    // for (var i = 0;
                    //     i <
                    //         selectDate.text
                    //             .toString()
                    //             .replaceAll(" ", ",")
                    //             .split(",")
                    //             .length;
                    //     i++) {

                    //     }
                    print(myController.dateSelected.value.dateSelected);
                    if (myController.dateSelected.value.dateSelected == false) {
                      print(
                          "date :${selectDate.text.toString().replaceAll(" ", ",").split(",")[1].trim()}");
                      String? year, month, day;
                      //['jan','feb','mar','april','may','jun','july','aug','sep','oct','nov','dec']
                      switch (selectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")[1]
                          .trim()) {
                        case "Jan":
                          day = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")[0];
                          month = "1";
                          year = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")
                              .last;
                          break;
                        case "Feb":
                          day = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")[0];
                          month = "2";
                          year = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")
                              .last;
                          break;
                        case "Mar":
                          day = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")[0];
                          month = "3";
                          year = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")
                              .last;
                          break;
                        case "Apr":
                          day = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")[0];
                          month = "4";
                          year = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")
                              .last;
                          break;
                        case "May":
                          day = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")[0];
                          month = "5";
                          year = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")
                              .last;
                          break;
                        case "Jun":
                          day = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")[0];
                          month = "6";
                          year = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")
                              .last;
                          break;
                        case "July":
                          day = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")[0];
                          month = "7";
                          year = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")
                              .last;
                          break;
                        case "Aug":
                          day = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")[0];
                          month = "8";
                          year = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")
                              .last;

                          break;
                        case "Sep":
                          day = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")[0];
                          month = "9";
                          year = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")
                              .last;
                          break;
                        case "Oct":
                          day = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")[0];
                          month = "10";
                          year = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")
                              .last;
                          break;
                        case "Nov":
                          day = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")[0];
                          month = "11";
                          year = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")
                              .last;
                          break;
                        case "Dec":
                          day = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")[0];
                          month = "12";
                          year = selectDate.text
                              .toString()
                              .replaceAll(" ", ",")
                              .split(",")
                              .last;
                          break;

                        default:
                      }
                      print(" date ${day}-${month}-${year}");
                      selectDate.text = "${year}-${month}-${day}";
                    }

                    if (selectDate.text.toString() == "Not Set") {
                      Constant.showSnackbar(msg: "Please Set Date");
                    } else {
                      if (myController.editContentWithDescription.value
                          .editContentWithDescription!.isNotEmpty) {
                        editcontentAndDescription = myController
                            .editContentWithDescription
                            .value
                            .editContentWithDescription!;

                        if (editcontentAndDescription.isNotEmpty) {
                          editcontentAndDescription.forEach((element) {
                            if (element.runtimeType.toString() ==
                                "_InternalLinkedHashMap<String, Object?>") {
                              description.add(element);
                            } else {
                              editfiles.add(element);
                            }
                          });
                          // print("description : ${description}");
                          // print("editfiles : ${editfiles}");
                          for (var i = 0; i < editfiles.length; i++) {
                            if (editfiles[i].url == null) {
                              filesWithDescription.add({
                                "journalId": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .albumId,
                                "contentId": description[i]['id'],
                                "date": selectDate.text.toString(),
                                "childs_id": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .childId,
                                "visible": myController.editJournalVisiblity
                                    .value.editJournalVisiblity,
                                "content": "",
                                "thumb": "",
                                "duration": "",
                                "description": description[i]['controllerData']
                                    .text
                                    .toString()
                              });
                            } else if (editfiles[i]
                                .url
                                .toString()
                                .endsWith("mp4")) {
                              filesWithDescription.add({
                                "journalId": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .albumId,
                                "contentId": description[i]['id'],
                                "date": selectDate.text.toString(),
                                "childs_id": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .childId,
                                "visible": myController.editJournalVisiblity
                                    .value.editJournalVisiblity,
                                "content": editfiles[i].url,
                                "thumb": editfiles[i].thumbUrl,
                                "duration": editfiles[i].duration,
                                "description": description[i]['controllerData']
                                    .text
                                    .toString()
                              });
                            } else if (editfiles[i]
                                .url
                                .toString()
                                .endsWith("m4a")) {
                              // print(files[i].path);
                              filesWithDescription.add({
                                "journalId": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .albumId,
                                "contentId": description[i]['id'],
                                "date": selectDate.text.toString(),
                                "childs_id": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .childId,
                                "visible": myController.editJournalVisiblity
                                    .value.editJournalVisiblity,
                                "content": editfiles[i].url,
                                "thumb": "",
                                "duration": editfiles[i].duration,
                                "description": description[i]['controllerData']
                                    .text
                                    .toString()
                              });
                            } else {
                              filesWithDescription.add({
                                "journalId": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .albumId,
                                "contentId": description[i]['id'],
                                "date": selectDate.text.toString(),
                                "childs_id": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .childId,
                                "visible": myController.editJournalVisiblity
                                    .value.editJournalVisiblity,
                                "content": editfiles[i].url,
                                "thumb": "",
                                "duration": "",
                                "description": description[i]['controllerData']
                                    .text
                                    .toString()
                              });
                            }
                          }

                          log(filesWithDescription.toList().toString());
                        }
                        // Overlay.of(context)!.insert(loader!);
                        // letterSend(filesWithDescription, loader, context);
                      }

                      if (myController
                          .contentFiles.value.contentFiles!.isNotEmpty) {
                        contentAndDescription =
                            myController.contentFiles.value.contentFiles!;
                        log("$contentAndDescription");

                        if (contentAndDescription.isNotEmpty) {
                          contentAndDescription.forEach((element) {
                            if (element.runtimeType == TextEditingController) {
                              print(element.text.toString());
                              addNewdescription.add(element.text.toString());
                            } else {
                              files.add(element);
                            }
                          });
                          for (var i = 0; i < files.length; i++) {
                            if (files[i].toString().endsWith("textfile")) {
                              filesWithDescription.add({
                                "journalId": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .albumId,
                                "contentId": "",
                                "date": selectDate.text.toString(),
                                "childs_id": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .childId,
                                "visible": myController.editJournalVisiblity
                                    .value.editJournalVisiblity,
                                "content": "",
                                "thumb": "",
                                "duration": "",
                                "description": addNewdescription[i].toString()
                              });
                            } else if (files[i]
                                .path
                                .toString()
                                .endsWith("mp4")) {
                              filesWithDescription.add({
                                "journalId": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .albumId,
                                "contentId": "",
                                "date": selectDate.text.toString(),
                                "childs_id": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .childId,
                                "visible": myController.editJournalVisiblity
                                    .value.editJournalVisiblity,
                                "content": files[i],
                                "thumb": files[i],
                                "duration": files[i],
                                "description": addNewdescription[i].toString()
                              });
                            } else if (files[i]
                                .path
                                .toString()
                                .endsWith("m4a")) {
                              // print(files[i].path);
                              filesWithDescription.add({
                                "journalId": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .albumId,
                                "contentId": "",
                                "date": selectDate.text.toString(),
                                "childs_id": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .childId,
                                "visible": myController.editJournalVisiblity
                                    .value.editJournalVisiblity,
                                "content": files[i],
                                "thumb": "",
                                "duration": "",
                                "description": addNewdescription[i].toString()
                              });
                            } else {
                              filesWithDescription.add({
                                "journalId": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .albumId,
                                "contentId": "",
                                "date": selectDate.text.toString(),
                                "childs_id": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .childId,
                                "visible": myController.editJournalVisiblity
                                    .value.editJournalVisiblity,
                                "content": files[i],
                                "thumb": "",
                                "duration": "",
                                "description": addNewdescription[i].toString()
                              });
                            }
                          }
                          log(filesWithDescription.toList().toString());
                        }
                        // Overlay.of(context)!.insert(loader!);

                      } else {
                        contentAndDescription
                            .add(contentWithDescription.first.controller);

                        if (contentAndDescription.isNotEmpty) {
                          contentAndDescription.forEach((element) {
                            if (element.runtimeType == TextEditingController) {
                              print(element.text.toString());
                              addNewdescription.add(element.text.toString());
                            } else {
                              files.add(element);
                            }
                          });
                          for (var i = 0; i < files.length; i++) {
                            if (files[i].toString().endsWith("textfile")) {
                              filesWithDescription.add({
                                "journalId": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .albumId,
                                "contentId": "",
                                "date": selectDate.text.toString(),
                                "childs_id": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .childId,
                                "visible": myController.editJournalVisiblity
                                    .value.editJournalVisiblity,
                                "content": "",
                                "thumb": "",
                                "duration": "",
                                "description": addNewdescription[i].toString()
                              });
                            } else if (files[i]
                                .path
                                .toString()
                                .endsWith("mp4")) {
                              filesWithDescription.add({
                                "journalId": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .albumId,
                                "contentId": "",
                                "date": selectDate.text.toString(),
                                "childs_id": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .childId,
                                "visible": myController.editJournalVisiblity
                                    .value.editJournalVisiblity,
                                "content": files[i],
                                "thumb": files[i],
                                "duration": files[i],
                                "description": addNewdescription[i].toString()
                              });
                            } else if (files[i]
                                .path
                                .toString()
                                .endsWith("m4a")) {
                              // print(files[i].path);
                              filesWithDescription.add({
                                "journalId": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .albumId,
                                "contentId": "",
                                "date": selectDate.text.toString(),
                                "childs_id": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .childId,
                                "visible": myController.editJournalVisiblity
                                    .value.editJournalVisiblity,
                                "content": files[i],
                                "thumb": "",
                                "duration": "",
                                "description": addNewdescription[i].toString()
                              });
                            } else {
                              filesWithDescription.add({
                                "journalId": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .albumId,
                                "contentId": "",
                                "date": selectDate.text.toString(),
                                "childs_id": myController
                                    .userChildAlbumContent
                                    .value
                                    .userChildAlbumContent
                                    ?.data
                                    .first
                                    .childId,
                                "visible": myController.editJournalVisiblity
                                    .value.editJournalVisiblity,
                                "content": files[i],
                                "thumb": "",
                                "duration": "",
                                "description": addNewdescription[i].toString()
                              });
                            }
                          }
                          // Overlay.of(context)!.insert(loader!);

                        }
                      }
                      Overlay.of(context)!.insert(loader!);

                      journalPost(filesWithDescription, loader, context);
                    }
                  },
                  child: Text("Post",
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
          // resizeToAvoidBottomInset: false,
          backgroundColor: Colors.white,
          body: body(),
          bottomSheet: BottomSheet(
              backgroundColor: Colors.white,
              elevation: 5,
              onClosing: () {},
              enableDrag: false,
              builder: ((context) {
                return Container(
                  height: height * 0.09,
                  // color: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          // color: Colors.green,
                          child: Text("Add more content's :-",
                              style: TextStyle(
                                  color: Color(0xFF818181),
                                  fontFamily: "Montserrat",
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.1,
                                  fontSize: 16)),
                        ),
                      ),
                      Expanded(
                          child: Container(
                        margin: EdgeInsets.only(left: 20),
                        //  color: Colors.red,
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                child: IconButton(
                                  splashRadius: 25,
                                  padding: EdgeInsets.zero,
                                  onPressed: () {
                                    Get.defaultDialog(
                                        barrierDismissible: false,
                                        backgroundColor: Colors.white,
                                        title: "",
                                        actions: [
                                          TextButton(
                                              onPressed: () {
                                                Get.back();
                                              },
                                              child: Text("Cancel"))
                                        ],
                                        content: Container(
                                          alignment: Alignment.center,
                                          height: height * 0.1,
                                          width: width * 0.9,
                                          child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 10),
                                              child: AudioRecorder(
                                                onStop: (path) {
                                                  File file = File(path);
                                                  if (myController
                                                          .contentFiles
                                                          .value
                                                          .contentFiles
                                                          ?.isEmpty ==
                                                      true) {
                                                    myController
                                                        .updatecontentFiles(
                                                            story);
                                                    // contentFiles.add(story);
                                                  }
                                                  TextEditingController
                                                      controllerData =
                                                      TextEditingController();
                                                  print(
                                                      'Recorded file path: $file');
                                                  myController
                                                      .updatecontentFiles(file);
                                                  myController
                                                      .updatecontentFiles(
                                                          controllerData);
                                                  // contentFiles.add(file);
                                                  // contentFiles
                                                  //     .add(controllerData);
                                                  Get.back();
                                                  // setState(() {});
                                                },
                                              )),
                                        ));
                                  },
                                  icon: Image(
                                      image: AssetImage(
                                          "assets/images/AudioFile.png")),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                // color:// Colors.green,
                                alignment: Alignment.center,
                                child: IconButton(
                                  splashRadius: 25,
                                  padding: EdgeInsets.zero,
                                  onPressed: () {
                                    Get.toNamed("/GalleryWithImages")
                                        ?.then((value) {
                                      if (value != null) {
                                        if (myController.contentFiles.value
                                                .contentFiles?.isEmpty ==
                                            true) {
                                          // contentFiles.add(story);
                                          myController
                                              .updatecontentFiles(story);
                                        }
                                        TextEditingController controllerData =
                                            TextEditingController();
                                        File image = File(value.toString());
                                        // contentFiles.add(image);
                                        // contentFiles.add(controllerData);
                                        myController.updatecontentFiles(image);
                                        myController
                                            .updatecontentFiles(controllerData);
                                        // contentFiles.add(Container(
                                        //   decoration: BoxDecoration(
                                        //       borderRadius:
                                        //           BorderRadius.circular(50)),
                                        //   height: 200,
                                        //   width: 200,
                                        //   child: ClipRRect(
                                        //     borderRadius:
                                        //         BorderRadius.circular(10),
                                        //     child: Image.file(image.absolute,
                                        //         alignment: Alignment.centerLeft,
                                        //         fit: BoxFit.cover),
                                        //   ),
                                        // ));
                                        // contentFiles.add(
                                        //   TextField(
                                        //     keyboardType: TextInputType.multiline,
                                        //     maxLines: null,
                                        //     autofocus: false,
                                        //     textInputAction: TextInputAction.send,
                                        //     inputFormatters: [
                                        //       FilteringTextInputFormatter.deny(RegExp(
                                        //           "[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]")),
                                        //       FilteringTextInputFormatter.allow(
                                        //           RegExp("[a-zA-Z0-9 ]"))
                                        //     ],
                                        //     controller: controllerData,
                                        //     style: const TextStyle(
                                        //       fontSize: 16,
                                        //       color: Color(0xFF818181),
                                        //     ),
                                        //     decoration: InputDecoration(
                                        //       border: InputBorder.none,
                                        //       hintText: "",
                                        //       hintStyle: TextStyle(
                                        //         color: Color(0xFF818181),
                                        //         fontFamily: "Montserrat",
                                        //         fontWeight: FontWeight.w600,
                                        //       ),
                                        //       isCollapsed: true,
                                        //       contentPadding:
                                        //           EdgeInsets.symmetric(
                                        //               vertical: 5),
                                        //       counter: Offstage(),
                                        //     ),
                                        //   ),
                                        // );

                                        setState(() {});
                                      }
                                    });
                                  },
                                  icon: Image(
                                      image: AssetImage(
                                          "assets/images/GalleryFile.png")),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                // color:// Colors.amber,
                                alignment: Alignment.center,
                                child: IconButton(
                                  splashRadius: 25,
                                  padding: EdgeInsets.zero,
                                  onPressed: () {
                                    Get.toNamed("/GalleryWithVideo")
                                        ?.then((value) async {
                                      if (myController.contentFiles.value
                                              .contentFiles?.isEmpty ==
                                          true) {
                                        //contentFiles.add(story);
                                        myController.updatecontentFiles(story);
                                        //myController.updatecontentFiles(controllerData);
                                      }
                                      TextEditingController controllerData =
                                          TextEditingController();
                                      print(value);
                                      File file = File(value);
                                      myController.updatecontentFiles(file);
                                      myController
                                          .updatecontentFiles(controllerData);
                                      // contentFiles.add(file);
                                      // contentFiles.add(controllerData);

                                      // final fileName =
                                      //     await VideoThumbnail.thumbnailFile(
                                      //   video: "${value.toString()}",
                                      //   thumbnailPath:
                                      //       (await getTemporaryDirectory()).path,
                                      //   imageFormat: ImageFormat.PNG,
                                      //   // maxHeight:
                                      //   //     64, // specify the height of the thumbnail, let the width auto-scaled to keep the source aspect ratio
                                      //   quality: 100,
                                      // );
                                      // print(
                                      //     "thumb :- ${fileName.toString()}  informations is : ");

                                      // var duration =
                                      //     "${(((double.parse(information!.duration.toString()) / 1000) / 60)).toStringAsFixed(2)}";
                                      // contentFiles.add(
                                      // Container(
                                      //   decoration: BoxDecoration(
                                      //       borderRadius:
                                      //           BorderRadius.circular(50)),
                                      //   height: 200,
                                      //   width: 200,
                                      //   child: ClipRRect(
                                      //     borderRadius: BorderRadius.circular(10),
                                      //     child: Stack(
                                      //         fit: StackFit.expand,
                                      //         children: [
                                      //           Image.file(
                                      //               File(fileName.toString()),
                                      //               alignment:
                                      //                   Alignment.centerLeft,
                                      //               fit: BoxFit.cover),
                                      //           Container(
                                      //             decoration: BoxDecoration(
                                      //                 color: Colors.black12,
                                      //                 borderRadius:
                                      //                     BorderRadius.all(
                                      //                         Radius.circular(
                                      //                             10))),
                                      //             padding: EdgeInsets.symmetric(
                                      //                 horizontal: 5),
                                      //             // child: Text(data
                                      //             //     .data
                                      //             //     .toString()),
                                      //             //color: Colors.grey[300],
                                      //             alignment:
                                      //                 Alignment.bottomRight,
                                      //             child: Text(
                                      //                 duration
                                      //                     .toString()
                                      //                     .replaceAll(".", ":"),
                                      //                 style: TextStyle(
                                      //                     color: Colors.white,
                                      //                     fontFamily:
                                      //                         "Montserrat",
                                      //                     fontWeight:
                                      //                         FontWeight.w600,
                                      //                     letterSpacing: 0.5)),
                                      //           )
                                      //         ]),
                                      //   ),
                                      // ));

                                      // contentFiles.add(
                                      //   TextField(
                                      //     keyboardType: TextInputType.multiline,
                                      //     maxLines: null,
                                      //     autofocus: false,
                                      //     textInputAction: TextInputAction.send,
                                      //     inputFormatters: [
                                      //       FilteringTextInputFormatter.deny(RegExp(
                                      //           "[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]")),
                                      //       FilteringTextInputFormatter.allow(
                                      //           RegExp("[a-zA-Z0-9 ]"))
                                      //     ],
                                      //     controller: controllerData,
                                      //     style: const TextStyle(
                                      //       fontSize: 16,
                                      //       color: Color(0xFF818181),
                                      //     ),

                                      /*  {
          "date" : "2022-08-08",//required
          "childs_id" : [1,9],//required
          "visible" : "",//required
    
          "content" : "image",//
          "thumb" : "image",//
          "duration" : "200",//
          "description" : "jsdfhjsgfs sdjkfhsd jksdfhsd jksdfh sdfkhsfd"//
      },*/

                                      //     decoration: InputDecoration(
                                      //       border: InputBorder.none,
                                      //       hintText: "",
                                      //       hintStyle: TextStyle(
                                      //         color: Color(0xFF818181),
                                      //         fontFamily: "Montserrat",
                                      //         fontWeight: FontWeight.w600,
                                      //       ),
                                      //       isCollapsed: true,
                                      //       contentPadding:
                                      //           EdgeInsets.symmetric(vertical: 5),
                                      //       counter: Offstage(),
                                      //     ),
                                      //   ),
                                      // );

                                      setState(() {});
                                    });
                                  },
                                  icon: Image(
                                      image: AssetImage(
                                          "assets/images/videoFile.png")),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )),
                    ],
                  ),
                );
              }))),
    );
  }
}
// To parse this JSON data, do
//
//     final signUp = signUpFromJson(jsonString);
