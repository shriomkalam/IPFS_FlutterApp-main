import 'dart:convert';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_video_info/flutter_video_info.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:jiffy/jiffy.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

import '../../Api_Repository/ApiRepository.dart';
import '../../Constant/ConstantDetail.dart';
import '../../Constant/LoaderClass.dart';
import '../../Constant/flutter_datetime_picker/flutter_datetime_picker.dart';
import '../../Constant/flutter_datetime_picker/src/i18n_model.dart';
import '../../VoiceMessanger/Voice_message.dart';
import 'AudioRecorder/AudioRecorder.dart';

class AddLetter extends StatefulWidget {
  const AddLetter({Key? key}) : super(key: key);

  @override
  State<AddLetter> createState() => _AddLetterState();
}

class _AddLetterState extends State<AddLetter> {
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
    myController.isCheckeded.value.isChecked.forEach((element) {
      myController.updateIsChecked(
          false, myController.isCheckeded.value.isChecked.indexOf(element));
    });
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

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context);
    Widget body() {
      return Container(
        height: height,
        width: width,
        // color: Colors.green,
        margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExpansionTile(
              onExpansionChanged: (v) {
                print(v);
              },
              tilePadding: EdgeInsets.symmetric(horizontal: 5),
              // leading:
              //     const Image(image: AssetImage("assets/images/userPic.png")),
              title: Text(
                "Select Baby",
                maxLines: 1,
                style: const TextStyle(
                  color: Color(0xFF818181),
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.w600,
                ),
              ),
              children: [
                Container(
                  height: height * 0.3,
                  width: width,
                  child: Obx(() {
                    return ListView.separated(
                        shrinkWrap: true,
                        physics: ScrollPhysics(),
                        padding: const EdgeInsets.all(0),
                        itemBuilder: (cnt, index) {
                          return Visibility(
                            visible: myController.userChildrens.value
                                        .userChildrens?[index].edit_option ==
                                    true
                                ? true
                                : false,
                            child: ListTile(
                                // onTap: (() {
                                // print(controller.userChildrens.value
                                // .userChildrens?[index].childs_id
                                // .toString());
                                // Shared.get().then((sharedPreference) {
                                // sharedPreference.setString("childName",
                                // "${controller.userChildrens.value.userChildrens?[index].name.toString() ?? ""}");
                                // sharedPreference.setString("childId",
                                // "${controller.userChildrens.value.userChildrens?[index].childs_id.toString() ?? ""}");
                                // }).then((value) {
                                // print(
                                // "id of child is : ${Shared.pref?.getString("childId")}");
                                // Get.offAllNamed("/UserTimeline",
                                // parameters: {
                                // "getAlbumById":
                                // "${Shared.pref?.getString("childId")}"
                                // });
                                // });
                                // }),
                                minVerticalPadding: 0,
                                visualDensity: VisualDensity.comfortable,
                                minLeadingWidth: 10,
                                horizontalTitleGap: 15,
                                leading: Stack(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: Colors.transparent,
                                      foregroundImage: getImages(myController
                                          .userChildrens
                                          .value
                                          .userChildrens?[index]
                                          .icon),
                                    ),
                                    Positioned(
                                      bottom: 0.5,
                                      left: 21,
                                      child: Visibility(
                                        visible: myController
                                                .userChildrens
                                                .value
                                                .userChildrens?[index]
                                                .isPremium !=
                                            'free',
                                        child: Image(
                                          image: AssetImage(
                                              "assets/images/premium.png"),
                                          height: 15,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                trailing: Obx(() {
                                  return myController.userChildrens.value
                                              .userChildrens?[index].isExpire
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
                                      : Checkbox(
                                          materialTapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          activeColor: Color(0xFF6790D3),
                                          value: myController.isCheckeded.value
                                              .isChecked[index],
                                          onChanged: (checked) {
                                            print(myController.isCheckeded.value
                                                .isChecked.length
                                                .toString());
                                            if (checked == true) {
                                              // log(list[index].toString());
                                              print(
                                                  "Plese cheked $checked $index");
                                              print(
                                                  "child id ${myController.userChildrens.value.userChildrens?[index].childs_id}");
                                              myController.updateIsChecked(
                                                  checked, index);
                                              childId.add(myController
                                                  .userChildrens
                                                  .value
                                                  .userChildrens?[index]
                                                  .childs_id);
                                              // _dialogue(width, list[index], checked, index);
                                            } else {
                                              childId.remove(myController
                                                  .userChildrens
                                                  .value
                                                  .userChildrens?[index]
                                                  .childs_id);
                                              myController.updateIsChecked(
                                                  checked, index);
                                              // for (var i = 0; i < details.length; i++) {
                                              // if (details[i].first.accountNumber.toString() ==
                                              // list[index].accountNumber.toString()) {
                                              // details.remove(details[i]);
                                              // }

                                            }
                                          });
                                }),
                                title: Text(
                                  myController.userChildrens.value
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
                                  "${myController.userChildrens.value.userChildrens?[index].old_birth_date.toString()}",
                                )),
                          );
                        },
                        separatorBuilder: (cnt, index) {
                          return const Divider(
                            color: Color(0xFFDCDCDC),
                            height: 0.5,
                            thickness: 0.9,
                          );
                        },
                        itemCount: myController
                                .userChildrens.value.userChildrens?.length ??
                            0);
                  }),
                ),
              ],
            ),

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
                    width: width * 0.28,
                    // color: Colors.red,

                    child: TextField(
                      readOnly: true,
                      autofocus: false,
                      controller: selectDate,
                      textAlign: TextAlign.left,
                      style: const TextStyle(fontSize: 16, letterSpacing: 0.5),
                      enableInteractiveSelection: true,
                      decoration: InputDecoration(
                        suffixIconConstraints: const BoxConstraints(
                          minHeight: 10,
                          minWidth: 10,
                        ),
                        suffixIcon: GestureDetector(
                            onTap: () async {
                              // selectDate.clear();
                              print("object");
                              String year = "", month = "", day = "";

                              myController.updateisChildOldest("");
                              DatePicker.showDatePicker(context,
                                  showTitleActions: true,
                                  maxTime: DateTime(2050, 1, 1),
                                  minTime: DateTime.now(), onChanged: (date) {
                                final birthDaydate = Jiffy(
                                        "${date.year}-${date.month}-${date.day}")
                                    .fromNow();
                                print(
                                    "birthday ${birthDaydate}   : ${birthDaydate.split("")}");
                                if (birthDaydate.contains("year") ||
                                    birthDaydate.contains("years")) {
                                  if (birthDaydate.split("").first == "in") {
                                    year = "1";
                                  } else {
                                    year =
                                        "${birthDaydate.split("")[3]}${birthDaydate.split("")[4]}";
                                  }
                                } else if (birthDaydate.contains("month") ||
                                    birthDaydate.contains("months")) {
                                  if (birthDaydate.split("").first == "in") {
                                    month = "1";
                                  } else {
                                    month =
                                        "${birthDaydate.split("")[3]}${birthDaydate.split("")[4]}";
                                  }
                                } else if (birthDaydate.contains("day") ||
                                    birthDaydate.contains("days")) {
                                  if (birthDaydate.split("").first == "in") {
                                    day = "1";
                                  } else {
                                    day =
                                        "${birthDaydate.split("")[3]}${birthDaydate.split("")[4]}";
                                  }
                                } else {
                                  year = "";
                                  month = "";
                                  day = "";
                                }
                                //important code
                                // myController.updateisChildOldest(
                                //     "${year.toString().isNotEmpty ? '${year.toString()}Y' : ''} ${(date.month - DateTime.now().month).isNegative ? "${DateTime.now().month - date.month}M" : (DateTime.now().month - date.month) == 0 ? '' : '${(DateTime.now().month - date.month)}M'} ${(DateTime.now().day - date.day).isNegative ? "" : (DateTime.now().day - date.day) == 0 ? '' : '${(DateTime.now().day - date.day)}Ds'} ");
                              }, onConfirm: (date) {
                                selectDate.text =
                                    "${date.year}-${date.month}-${date.day}";
                                print('confirm $date');
                              }, onCancel: () {
                                selectDate.text =
                                    "${DateTime.now().toString().substring(0, 10)}";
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

            contentFiles.isNotEmpty
                ? Expanded(
                    child: ListView.builder(
                        itemCount: contentFiles.length,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        padding: EdgeInsets.zero,
                        itemBuilder: (cnt, index) {
                          print(
                              "controller check ${contentFiles[index].runtimeType == TextEditingController}");
                          return Container(
                            margin: EdgeInsets.symmetric(horizontal: 10),
                            // margin: EdgeInsets.symmetric(vertical: 2),
                            alignment: Alignment.centerLeft,
                            child: Stack(
                              alignment: Alignment.topRight,
                              children: [
                                (contentFiles[index].runtimeType ==
                                        TextEditingController)
                                    ? TextField(
                                        keyboardType: TextInputType.multiline,
                                        maxLines: null,
                                        autofocus: false,
                                        textInputAction: TextInputAction.send,
                                        inputFormatters: [
                                          FilteringTextInputFormatter.deny(RegExp(
                                              "[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]")),
                                          // FilteringTextInputFormatter.allow(
                                          //     RegExp("[a-zA-Z0-9 ]"))
                                        ],
                                        controller: contentFiles[index],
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
                                              EdgeInsets.symmetric(vertical: 5),
                                          counter: Offstage(),
                                        ),
                                      )
                                    : (contentFiles[index]
                                            .path
                                            .toString()
                                            .endsWith("mp4"))
                                        ? Container(
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(50)),
                                            height: 200,
                                            width: 200,
                                            child: GestureDetector(
                                              onTap: () {
                                                print("object");
                                                Get.toNamed(
                                                    "/PreviewAlbumImageAndVideo",
                                                    arguments:
                                                        contentFiles[index]
                                                            .path
                                                            .toString());
                                              },
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                child: Stack(
                                                    fit: StackFit.expand,
                                                    children: [
                                                      FutureBuilder(
                                                          future: getThumb(
                                                              contentFiles[
                                                                      index]
                                                                  .path
                                                                  .toString()),
                                                          builder: (cnt, data) {
                                                            return (data.connectionState ==
                                                                    ConnectionState
                                                                        .done)
                                                                ? Container(
                                                                    // child: Text(data
                                                                    //     .data
                                                                    //     .toString()),
                                                                    //color: Colors.grey[300],

                                                                    child: Image.file(
                                                                        File(data
                                                                            .data
                                                                            .toString()),
                                                                        alignment:
                                                                            Alignment
                                                                                .centerLeft,
                                                                        fit: BoxFit
                                                                            .cover),
                                                                  )
                                                                : Center(
                                                                    child:
                                                                        CircularProgressIndicator(),
                                                                  );
                                                          }),
                                                      Container(
                                                        decoration: BoxDecoration(
                                                            color:
                                                                Colors.black12,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .all(Radius
                                                                        .circular(
                                                                            10))),
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 5),
                                                        // child: Text(data
                                                        //     .data
                                                        //     .toString()),
                                                        //color: Colors.grey[300],
                                                        alignment: Alignment
                                                            .bottomRight,
                                                        child: FutureBuilder(
                                                            future: getDuration(
                                                                contentFiles[
                                                                        index]
                                                                    .path
                                                                    .toString()),
                                                            builder:
                                                                (cnt, data) {
                                                              return (data.connectionState ==
                                                                      ConnectionState
                                                                          .done)
                                                                  ? Container(
                                                                      // child: Text(data
                                                                      //     .data
                                                                      //     .toString()),
                                                                      //color: Colors.grey[300],

                                                                      child: Text(
                                                                          data.data.toString().replaceAll(
                                                                              ".",
                                                                              ":"),
                                                                          style: TextStyle(
                                                                              color: Colors.white,
                                                                              fontFamily: "Montserrat",
                                                                              fontWeight: FontWeight.w600,
                                                                              letterSpacing: 0.5)),
                                                                    )
                                                                  : Text("");
                                                            }),
                                                      )
                                                    ]),
                                              ),
                                            ),
                                          )
                                        : (contentFiles[index]
                                                .path
                                                .toString()
                                                .endsWith("m4a"))
                                            ? VoiceMessage(
                                                meBgColor: Colors.blue,
                                                audioSrc:
                                                    '${contentFiles[index].path.toString()}',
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
                                                        BorderRadius.circular(
                                                            50)),
                                                height: 200,
                                                width: 200,
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      Get.toNamed(
                                                          "/PreviewAlbumImageAndVideo",
                                                          arguments:
                                                              contentFiles[
                                                                      index]
                                                                  .path
                                                                  .toString());
                                                    },
                                                    child: Image.file(
                                                        File(contentFiles[index]
                                                            .path
                                                            .toString()),
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        fit: BoxFit.cover),
                                                  ),
                                                ),
                                              ),
                                Visibility(
                                  visible: (contentFiles[index].runtimeType !=
                                      TextEditingController),
                                  child: IconButton(
                                      splashRadius: 20,
                                      padding: EdgeInsets.only(
                                          left: 15, top: 2, bottom: 40),
                                      onPressed: () {
                                        contentFiles
                                            .remove(contentFiles[index]);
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
                  )
                : ListView.builder(
                    itemCount: contentWithDescription.length,
                    shrinkWrap: true,
                    itemBuilder: (cnt, index) {
                      return contentWithDescription[index];
                    }),
            SizedBox(
              height: 50,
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
      );
    }

    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
          actions: [
            TextButton(
                onPressed: () {
                  List files = ["xyz.textfile"];
                  List description = [];
                  List filesWithDescription = [];
                  contentAndDescription.clear();
                  files.clear();
                  description.clear();
                  filesWithDescription.clear();
                  files.add("xyz.textfile");
                  if (childId.isEmpty) {
                    Constant.showSnackbar(msg: "Please Select Child");
                  } else if (selectDate.text.toString() == "Not Set") {
                    Constant.showSnackbar(msg: "Please Set Date");
                  } else {
                    if (contentFiles.isNotEmpty) {
                      print("widh");
                      contentAndDescription = contentFiles;
                      print("$contentAndDescription");

                      if (contentAndDescription.isNotEmpty) {
                        contentAndDescription.forEach((element) {
                          if (element.runtimeType == TextEditingController) {
                            print(element.text.toString());
                            description.add(element.text.toString());
                          } else {
                            files.add(element);
                          }
                        });
                        for (var i = 0; i < files.length; i++) {
                          if (files[i].toString().endsWith("textfile")) {
                            filesWithDescription.add({
                              "date": selectDate.text.toString(),
                              "childs_id": childId.toList(),
                              "content": "",
                              "thumb": "",
                              "duration": "",
                              "description": description[i].toString()
                            });
                          } else if (files[i].path.toString().endsWith("mp4")) {
                            filesWithDescription.add({
                              "date": selectDate.text.toString(),
                              "childs_id": childId.toList(),
                              "content": files[i],
                              "thumb": files[i],
                              "duration": files[i],
                              "description": description[i].toString()
                            });
                          } else if (files[i].path.toString().endsWith("m4a")) {
                            // print(files[i].path);
                            filesWithDescription.add({
                              "date": selectDate.text.toString(),
                              "childs_id": childId.toList(),
                              "content": files[i],
                              "thumb": "",
                              "duration": "",
                              "description": description[i].toString()
                            });
                          } else {
                            filesWithDescription.add({
                              "date": selectDate.text.toString(),
                              "childs_id": childId.toList(),
                              "content": files[i],
                              "thumb": "".toString(),
                              "duration": "".toString(),
                              "description": description[i].toString()
                            });
                          }
                        }
                        print(filesWithDescription.toList().toString());
                      }
                      Overlay.of(context)!.insert(loader!);
                      letterSaveToDraft(filesWithDescription, loader, context);
                    } else if (contentWithDescription
                        .first.controller.text.isNotEmpty) {
                      print("without");
                      contentAndDescription
                          .add(contentWithDescription.first.controller);

                      if (contentAndDescription.isNotEmpty) {
                        contentAndDescription.forEach((element) {
                          if (element.runtimeType == TextEditingController) {
                            print(element.text.toString());
                            description.add(element.text.toString());
                          } else {
                            files.add(element);
                          }
                        });
                        for (var i = 0; i < files.length; i++) {
                          if (files[i].toString().endsWith("textfile")) {
                            filesWithDescription.add({
                              "date": selectDate.text.toString(),
                              "childs_id": childId.toList(),
                              "content": "",
                              "thumb": "",
                              "duration": "",
                              "description": description[i].toString()
                            });
                          } else if (files[i].path.toString().endsWith("mp4")) {
                            filesWithDescription.add({
                              "date": selectDate.text.toString(),
                              "childs_id": childId.toList(),
                              "content": files[i],
                              "thumb": files[i],
                              "duration": files[i],
                              "description": description[i].toString()
                            });
                          } else if (files[i].path.toString().endsWith("m4a")) {
                            // print(files[i].path);
                            filesWithDescription.add({
                              "date": selectDate.text.toString(),
                              "childs_id": childId.toList(),
                              "content": files[i],
                              "thumb": "",
                              "duration": "",
                              "description": description[i].toString()
                            });
                          } else {
                            filesWithDescription.add({
                              "date": selectDate.text.toString(),
                              "childs_id": childId.toList(),
                              "content": files[i],
                              "thumb": "".toString(),
                              "duration": "".toString(),
                              "description": description[i].toString()
                            });
                          }
                        }
                        Overlay.of(context)!.insert(loader!);
                        letterSaveToDraft(
                            filesWithDescription, loader, context);
                        print(filesWithDescription.toList().toString());
                      }
                    } else {
                      Constant.showSnackbar(msg: "You haven't input anything");
                    }
                  }
                },
                child: Text("Save Draft",
                    style: TextStyle(
                      color: Color(0xFF818181),
                      fontFamily: "Montserrat",
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ))),
            TextButton(
                onPressed: () {
                  List files = ["xyz.textfile"];
                  List description = [];
                  List filesWithDescription = [];
                  contentAndDescription.clear();
                  files.clear();
                  description.clear();
                  filesWithDescription.clear();
                  files.add("xyz.textfile");
                  if (childId.isEmpty) {
                    Constant.showSnackbar(msg: "Please Select Child");
                  } else if (selectDate.text.toString() == "Not Set") {
                    Constant.showSnackbar(msg: "Please Set Date");
                  } else {
                    if (contentFiles.isNotEmpty) {
                      print("widh");
                      contentAndDescription = contentFiles;
                      print("$contentAndDescription");

                      if (contentAndDescription.isNotEmpty) {
                        contentAndDescription.forEach((element) {
                          if (element.runtimeType == TextEditingController) {
                            print(element.text.toString());
                            description.add(element.text.toString());
                          } else {
                            files.add(element);
                          }
                        });
                        for (var i = 0; i < files.length; i++) {
                          if (files[i].toString().endsWith("textfile")) {
                            filesWithDescription.add({
                              "date": selectDate.text.toString(),
                              "childs_id": childId.toList(),
                              "content": "",
                              "thumb": "",
                              "duration": "",
                              "description": description[i].toString()
                            });
                          } else if (files[i].path.toString().endsWith("mp4")) {
                            filesWithDescription.add({
                              "date": selectDate.text.toString(),
                              "childs_id": childId.toList(),
                              "content": files[i],
                              "thumb": files[i],
                              "duration": files[i],
                              "description": description[i].toString()
                            });
                          } else if (files[i].path.toString().endsWith("m4a")) {
                            // print(files[i].path);
                            filesWithDescription.add({
                              "date": selectDate.text.toString(),
                              "childs_id": childId.toList(),
                              "content": files[i],
                              "thumb": "",
                              "duration": "",
                              "description": description[i].toString()
                            });
                          } else {
                            filesWithDescription.add({
                              "date": selectDate.text.toString(),
                              "childs_id": childId.toList(),
                              "content": files[i],
                              "thumb": "".toString(),
                              "duration": "".toString(),
                              "description": description[i].toString()
                            });
                          }
                        }
                        print(filesWithDescription.toList().toString());
                      }
                      Overlay.of(context)!.insert(loader!);
                      letterSend(filesWithDescription, loader, context);
                    } else if (contentWithDescription
                        .first.controller.text.isNotEmpty) {
                      print("without");
                      contentAndDescription
                          .add(contentWithDescription.first.controller);

                      if (contentAndDescription.isNotEmpty) {
                        contentAndDescription.forEach((element) {
                          if (element.runtimeType == TextEditingController) {
                            print(element.text.toString());
                            description.add(element.text.toString());
                          } else {
                            files.add(element);
                          }
                        });
                        for (var i = 0; i < files.length; i++) {
                          if (files[i].toString().endsWith("textfile")) {
                            filesWithDescription.add({
                              "date": selectDate.text.toString(),
                              "childs_id": childId.toList(),
                              "content": "",
                              "thumb": "",
                              "duration": "",
                              "description": description[i].toString()
                            });
                          } else if (files[i].path.toString().endsWith("mp4")) {
                            filesWithDescription.add({
                              "date": selectDate.text.toString(),
                              "childs_id": childId.toList(),
                              "content": files[i],
                              "thumb": files[i],
                              "duration": files[i],
                              "description": description[i].toString()
                            });
                          } else if (files[i].path.toString().endsWith("m4a")) {
                            // print(files[i].path);
                            filesWithDescription.add({
                              "date": selectDate.text.toString(),
                              "childs_id": childId.toList(),
                              "content": files[i],
                              "thumb": "",
                              "duration": "",
                              "description": description[i].toString()
                            });
                          } else {
                            filesWithDescription.add({
                              "date": selectDate.text.toString(),
                              "childs_id": childId.toList(),
                              "content": files[i],
                              "thumb": "".toString(),
                              "duration": "".toString(),
                              "description": description[i].toString()
                            });
                          }
                        }
                        Overlay.of(context)!.insert(loader!);
                        letterSend(filesWithDescription, loader, context);
                        print(filesWithDescription.toList().toString());
                      }
                    } else {
                      Constant.showSnackbar(msg: "You haven't input anything");
                    }
                  }
                },
                child: Text("Send",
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
                                                if (contentFiles.isEmpty ==
                                                    true) {
                                                  contentFiles.add(story);
                                                }
                                                TextEditingController
                                                    controllerData =
                                                    TextEditingController();
                                                print(
                                                    'Recorded file path: $file');

                                                contentFiles.add(file);
                                                contentFiles
                                                    .add(controllerData);
                                                Get.back();
                                                setState(() {});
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
                                      if (contentFiles.isEmpty == true) {
                                        contentFiles.add(story);
                                      }
                                      TextEditingController controllerData =
                                          TextEditingController();
                                      File image = File(value.toString());
                                      contentFiles.add(image);
                                      contentFiles.add(controllerData);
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
                                    if (contentFiles.isEmpty == true) {
                                      contentFiles.add(story);
                                    }
                                    TextEditingController controllerData =
                                        TextEditingController();
                                    print(value);
                                    File file = File(value);

                                    contentFiles.add(file);
                                    contentFiles.add(controllerData);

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
            })));
  }
}
