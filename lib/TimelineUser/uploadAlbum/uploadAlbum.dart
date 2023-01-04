import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:chip_list/chip_list.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_video_info/flutter_video_info.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:ipfs_family_album/TimelineUser/UserTimeline.dart';
import 'package:media_gallery2/media_gallery2.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:photo_gallery/photo_gallery.dart';
import 'package:transparent_image/transparent_image.dart';

import '../../Api_Repository/ApiRepository.dart';
import '../../Constant/ConstantDetail.dart';
import '../../Constant/LoaderClass.dart';
import '../AddAlbum/UserChildsWithPet.dart';
import '../UserTags/UsersTags.dart';
import 'AccessVisiblity.dart';
import 'SelectMultiChild/UploadAlbumChilds.dart';

class UploadAlbum extends StatefulWidget {
  const UploadAlbum({Key? key}) : super(key: key);

  @override
  State<UploadAlbum> createState() => _UploadAlbumState();
}

class _UploadAlbumState extends State<UploadAlbum> {
  List? albumImages;
  List? data = [];
  // List<TextEditingController>? titleControllers;
  List uploadAlbumList = [];
  List? albumDescriptionControllers;
  List groupByDate_media = [];
  List groupByDate_media_Data_withDate = [];
  TextEditingController albumTitle = TextEditingController();
  TextEditingController albumDescription = TextEditingController();
  OverlayEntry? loader;
  TextEditingController addTag = TextEditingController();
  List? tagList;
  List? tagListId;
  int counting = 0;
  var selected = "parents";

  MyController controller = Get.put(MyController());
  void uploadAlbum(Object modal, var loader, var context) async {
    controller.updatealbumUplodgroupByDatemedia(groupByDate_media.length);
    controller.updateprogressAlbumUploadVisiblity(true);
    Future.delayed(Duration(milliseconds: 100))
        .then((value) => Get.toNamed("/UserTimeline"));

    ApiRepository().addChildAlbum(modal).then((value) async {
      if (value.body != null) {
        log("uploaded ${value.body.toString()}");

        var jsonData = jsonDecode(value.body);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            counting++;
            controller.updatealbumUplodedcounting(counting);
            // setState(() {
            //   counting++;
            // });
            print(counting.toString());
            print(value.body);

            print("uploadAlbumList.length ${uploadAlbumList.length}");
            if (counting.toString() == uploadAlbumList.length.toString()) {
              // controller.updatealbumUplodedcounting(10);
              Future.delayed(Duration(milliseconds: 800)).then((value) =>
                  controller.updateprogressAlbumUploadVisiblity(false));
              // for (int i = 0; i <= 100; i++) {
              //   pd.update(value: i);
              //   i++;
              //   await Future.delayed(Duration(milliseconds: 100));
              // }
              print("__Child NAme and ID___");
              print("jsonData.jsonData ${jsonData}");
              print(jsonData['data']['child_id'].toString());
              print(jsonData['data']['child_name'].toString());
              print("__Child NAme and ID___");
              Shared.pref?.setString(
                  "childId", "${jsonData['data']['child_id'].toString()}");
              Shared.pref?.setString(
                  "childName", "${jsonData['data']['child_name'].toString()}");
              // Constant.showSnackbar(msg: jsonData['message']);
              // getRelations();

              controller.addAlbumuploadTag.value.addAlbumuploadTag?.clear();
              controller.addAlbumuploadTagID.value.addAlbumuploadTagID?.clear();

              // Loader.hideLoader(loader);
              // Future.delayed(const Duration(milliseconds: 100))
              //     .then((value) => Get.offAllNamed("/UserTimeline"));
            }
          } else {
            controller.addAlbumuploadTag.value.addAlbumuploadTag?.clear();
            controller.addAlbumuploadTagID.value.addAlbumuploadTagID?.clear();

            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        controller.addAlbumuploadTag.value.addAlbumuploadTag?.clear();
        controller.addAlbumuploadTagID.value.addAlbumuploadTagID?.clear();

        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  @override
  void initState() {
    super.initState();
    //  titleControllers?.clear();
    groupByDate_media.clear();
    albumImages?.clear();
    albumImages = Get.arguments;

    var groupByDate = groupBy(albumImages!, (obj) {
      Map d = obj as Map;

      if (d['mediaType'].toString() == MediaType.image.toString()) {
        if (d['creationDate'] == null) {
        } else {
          var date = d['creationDate'].toString();
          return date.toString().substring(0, 10);
        }
      } else {
        var date = d['creationDate'].toString();

        return date.toString().substring(0, 10);
      }
    });
    groupByDate.forEach((key, value) {
      var data = ({"Date": key, "details": value});

      groupByDate_media.add(data);
    });
    log("my data : -${groupByDate_media.toString()}");

    albumDescriptionControllers =
        List.generate(groupByDate_media.length, (index) {
      return {
        "textController": TextEditingController.new(),
        "Date": groupByDate_media[index]
      };
    });

    tagList = List.generate(groupByDate_media.length, (index) => []);
    tagListId = List.generate(groupByDate_media.length, (index) => []);
    data?.clear();

    getFilesList();
    getUserTags();
  }

  Future<String>? getImagesFiles(var albumId) async {
    final File file = await PhotoGallery.getFile(mediumId: albumId);

    return file.path.toString();
  }

  void getFilesList() {
    for (var i = 0; i < num.parse(groupByDate_media.length.toString()); i++) {
      for (var j = 0;
          j < num.parse(groupByDate_media[i]['details'].length.toString());
          j++) {
        getImagesFilesdetail(groupByDate_media[i]['details'][j]['id'],
            groupByDate_media[i]['Date']);
      }
    }
  }

  void getImagesFilesdetail(var albumId, var dates) async {
    final File file = await PhotoGallery.getFile(mediumId: albumId);

    try {
      if (file.absolute.path.split("/").last.endsWith("mp4")) {
        Map files = {"date": dates, "file": file, "contentId": albumId};
        data?.add(files);

        // print(data?.toList().toString());
      } else {
        var result = await FlutterImageCompress.compressAndGetFile(
          file.absolute.path,
          "${appDocsDir?.absolute.path}/${file.absolute.path.split("/").last}",
          quality: 80,
        );
        Map files = {"date": dates, "file": result, "contentId": albumId};
        data?.add(files);
      }
    } catch (e) {
      Map files = {"date": dates, "file": file, "contentId": albumId};
      data?.add(files);
    }
  }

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
            print(jsonData['data']);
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

  void addUserTags(var tag, var loader, var index) {
    ApiRepository().addUserTags({"name": tag.toString().trim()}).then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);

            print(jsonData['name']);
            print(jsonData['id']);
            tagList?[index].add(jsonData['data']['name']);
            tagListId?[index].add(jsonData['data']['id']);
            setState(() {});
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

  getDurationOfVideo(var media) async {
    final videoInfo = FlutterVideoInfo();
    // Media mediaData = media;
    print(media.runtimeType);
    File? file = await PhotoGallery.getFile(mediumId: media.toString());

    var info = videoInfo.getVideoInfo(file.path.toString());
    var information = await info;

    double minutes = ((information!.duration! / 1000) / 60);
    String minutesStr = (minutes % 60).toString().padLeft(2, '0');

    return minutes.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    loader = Loader.overlayEntry(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    void validation(var loader, var imageListdata, var context) {
      imageListdata.forEach((request) {
        uploadAlbum(request, loader, context);
      });
    }

    Widget body() {
      return Container(
        height: height * 0.8,
        //color: Colors.red,
        child: ListView.builder(
            padding: EdgeInsets.symmetric(vertical: 10),
            itemCount: groupByDate_media.length,
            itemBuilder: (cnt, index) {
              return Column(
                children: [
                  Card(
                    elevation: 5,
                    margin: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                    //color: Colors.blue,
                    child: Column(
                      children: [
                        Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                          width: width,
                          //color: Colors.orange,
                          alignment: Alignment.centerLeft,
                          child: Text(
                              //DateFormat("yyyy-dd-MM").format(DateTime.parse("2019-09-30"))
                              "${DateFormat.yMMMMd('en_US').format(DateTime.parse("${groupByDate_media[index]['Date'].toString()}"))}",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontFamily: "Montserrat",
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: 0.5,
                                  fontSize: 16)),
                        ),
                        Container(
                          //height: height * 0.4,
                          margin: EdgeInsets.symmetric(vertical: 2),
                          padding: EdgeInsets.symmetric(vertical: 5),
                          // color: Colors.blue,
                          width: width,
                          child: GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                mainAxisSpacing: 1.5,
                                crossAxisSpacing: 1.5,
                              ),
                              itemCount:
                                  groupByDate_media[index]['details'].length ??
                                      0,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (cnt, dataindex) {
                                return Card(
                                  child: Container(
                                      width: width,
                                      height: height,
                                      // color: Colors.red,
                                      //padding: EdgeInsets.all(10),
                                      child: groupByDate_media[index]['details']
                                                      [dataindex]['mediaType']
                                                  .toString() ==
                                              MediaType.video.toString()
                                          ? GestureDetector(
                                              onTap: () {
                                                getImagesFiles(
                                                        groupByDate_media[index]
                                                                    ['details'][
                                                                dataindex]['id']
                                                            .toString())
                                                    ?.then((value) => {
                                                          print("$value"),
                                                          Get.toNamed(
                                                              "/PreviewAlbumImageAndVideo",
                                                              arguments: value
                                                                  .toString())
                                                        });
                                              },
                                              child: Container(
                                                // child: Text(data
                                                //     .data
                                                //     .toString()),
                                                color: Colors.grey[300],

                                                child: Stack(
                                                    fit: StackFit.expand,
                                                    children: [
                                                      FadeInImage(
                                                        fadeInCurve:
                                                            Curves.bounceInOut,
                                                        fit: BoxFit.cover,
                                                        placeholder: MemoryImage(
                                                            kTransparentImage),
                                                        image:
                                                            ThumbnailProvider(
                                                          mediumId:
                                                              groupByDate_media[
                                                                          index]
                                                                      [
                                                                      'details']
                                                                  [
                                                                  dataindex]['id'],
                                                          // mediumType:
                                                          //     groupByDate_media[dataindex]
                                                          //             ['details']?[index]
                                                          //         .mediumType,
                                                          highQuality: true,
                                                        ),
                                                      ),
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
                                                                  borderRadius: BorderRadius.all(
                                                                      Radius.circular(
                                                                          10))),
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                      horizontal:
                                                                          5),
                                                              child:
                                                                  FutureBuilder(
                                                                      future: getDurationOfVideo(groupByDate_media[index]['details']
                                                                              [dataindex][
                                                                          'id']),
                                                                      builder: (cnt,
                                                                          data) {
                                                                        return (data.connectionState ==
                                                                                ConnectionState.done)
                                                                            ? Text(data.data.toString().replaceAll(".", ":"), style: TextStyle(color: Colors.white, fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 0.5))
                                                                            : Text("");
                                                                      }))
                                                        ],
                                                      ),
                                                    ]),
                                              ),
                                            )
                                          : FutureBuilder<String>(
                                              future: getImagesFiles(
                                                  groupByDate_media[index]
                                                          ['details'][dataindex]
                                                      ['id']),
                                              builder: (context, snapshot) {
                                                if (snapshot.hasData) {
                                                  return GestureDetector(
                                                    onTap: () {
                                                      getImagesFiles(groupByDate_media[
                                                                          index]
                                                                      [
                                                                      'details']
                                                                  [
                                                                  dataindex]['id']
                                                              .toString())
                                                          ?.then((value) => {
                                                                print("$value"),
                                                                Get.toNamed(
                                                                    "/PreviewAlbumImageAndVideo",
                                                                    arguments: value
                                                                        .toString())
                                                              });

                                                      // Get.toNamed(
                                                      //     "/PreviewAlbumImageAndVideo");
                                                    },
                                                    child: FadeInImage(
                                                      fit: BoxFit.cover,
                                                      placeholder: MemoryImage(
                                                          kTransparentImage),
                                                      image: ThumbnailProvider(
                                                        mediumId:
                                                            groupByDate_media[
                                                                        index]
                                                                    ['details'][
                                                                dataindex]['id'],
                                                        // mediumType: groupByDate_media[
                                                        //             dataindex]
                                                        //         [
                                                        //         'details']?[index]
                                                        //     .mediumType,
                                                        highQuality: true,
                                                      ),
                                                    ),
                                                  );
                                                } else if (snapshot.hasError) {
                                                  return Image.network(
                                                    "https://i.pinimg.com/550x/7e/ea/31/7eea31e289d88f4e320684fb433d340d.jpg",
                                                    fit: BoxFit.cover,
                                                  );
                                                }

                                                // By default, show a loading spinner.
                                                return Center(
                                                    child:
                                                        const CircularProgressIndicator());
                                              },
                                            )),
                                );
                              }),
                        ),
                        Container(
                          //  color: Colors.red,
                          height: height * 0.25,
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
                                    controller:
                                        albumDescriptionControllers?[index]
                                            ['textController'],
                                    style: const TextStyle(fontSize: 18),
                                    enableInteractiveSelection: true,
                                    decoration: const InputDecoration(
                                      hintText:
                                          "write down stories from this day",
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
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 5),
                                            // color: Colors.red,
                                            child: ElevatedButton(
                                                style: ButtonStyle(
                                                    backgroundColor:
                                                        MaterialStateProperty
                                                            .all(
                                                      Color(0xFF6790D3),
                                                    ),
                                                    shape: MaterialStateProperty
                                                        .all(StadiumBorder())),
                                                onPressed: () {
                                                  addTag.clear();

                                                  Get.defaultDialog(
                                                      title:
                                                          "Create Tag/Select",
                                                      titleStyle:
                                                          const TextStyle(
                                                        color:
                                                            Color(0xFF6790D3),
                                                        fontFamily:
                                                            "Montserrat",
                                                        fontWeight:
                                                            FontWeight.w600,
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
                                                                autofocus:
                                                                    false,
                                                                keyboardType:
                                                                    TextInputType
                                                                        .text,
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
                                                                controller:
                                                                    addTag,
                                                                decoration: const InputDecoration(
                                                                    counter:
                                                                        Offstage(),
                                                                    border:
                                                                        InputBorder
                                                                            .none,
                                                                    fillColor:
                                                                        Color(
                                                                            0xfff3f3f4),
                                                                    filled:
                                                                        true)),
                                                            Expanded(
                                                                child: Obx(() {
                                                              return ListView
                                                                  .builder(
                                                                      itemCount: controller
                                                                              .addAlbumuploadTag
                                                                              .value
                                                                              .addAlbumuploadTag
                                                                              ?.length ??
                                                                          0,
                                                                      shrinkWrap:
                                                                          true,
                                                                      itemBuilder:
                                                                          ((context,
                                                                              dataindex) {
                                                                        return ListTile(
                                                                          onTap:
                                                                              () {
                                                                            tagList?[index].add(controller.addAlbumuploadTag.value.addAlbumuploadTag?[dataindex]);
                                                                            tagListId?[index].add(controller.addAlbumuploadTagID.value.addAlbumuploadTagID?[dataindex]);
                                                                            print(controller.addAlbumuploadTagID.value.addAlbumuploadTagID?[0].toString());
                                                                            Get.back();
                                                                            setState(() {});
                                                                          },
                                                                          title:
                                                                              Text(
                                                                            "${controller.addAlbumuploadTag.value.addAlbumuploadTag?[dataindex]}",
                                                                            style:
                                                                                TextStyle(
                                                                              color: Color(0xFF818181),
                                                                              fontFamily: "Montserrat",
                                                                              fontWeight: FontWeight.w600,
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
                                                                child:
                                                                    TextButton(
                                                                        onPressed:
                                                                            () {
                                                                          Get.back();
                                                                        },
                                                                        child:
                                                                            const Text(
                                                                          "Cancel",
                                                                          style:
                                                                              TextStyle(color: Color(0xFF818181)),
                                                                        )),
                                                              ),
                                                              Expanded(
                                                                child:
                                                                    TextButton(
                                                                        onPressed:
                                                                            () {
                                                                          if (addTag
                                                                              .text
                                                                              .isEmpty) {
                                                                            Constant.showSnackbar(msg: "Please Enter Valid Tag");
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
                                                                            Overlay.of(context)!.insert(loader!);
                                                                            addUserTags(
                                                                                addTag.text.toString(),
                                                                                loader,
                                                                                index);
                                                                            // setState(() {});
                                                                          }
                                                                        },
                                                                        child:
                                                                            const Text(
                                                                          "Create",
                                                                          style:
                                                                              TextStyle(color: Color(0xFF818181)),
                                                                        )),
                                                              )
                                                            ],
                                                          ),
                                                        )
                                                      ]);

                                                  //             } else {
                                                  //               controller
                                                  //                   .updateaddAlbumuploadTagIndex(
                                                  //                       val);
                                                },
                                                child: Text("+ Tags",
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontFamily: "Montserrat",
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      letterSpacing: 0.5,
                                                    ))),
                                          ),
                                          Expanded(
                                              child: Visibility(
                                            visible: tagList?[index].isNotEmpty
                                                ? true
                                                : false,
                                            child: Container(
                                              //color: Colors.yellow,
                                              child: ListView.builder(
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  itemCount:
                                                      tagList?[index]?.length ??
                                                          0,
                                                  shrinkWrap: true,
                                                  itemBuilder:
                                                      ((context, dataindex) {
                                                    return Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              2.0),
                                                      child: Chip(
                                                        label: Text(
                                                          "${tagList?[index][dataindex]}",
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
                  ),
                ],
              );
            }),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
        title: Text("Upload Album",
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
                        uploadAlbumList.clear();
                        List files = [];
                        List description = [];
                        List filesWithDescription = [];
                        List filesWithContentDetail = [];

                        var groupByDate = groupBy(data!, (obj) {
                          Map d = obj as Map;
                          return d['date'].toString();
                        });

                        groupByDate.forEach((key, value) {
                          print("filesva : $value");
                          files.add(value);
                        });

                        for (var i = 0;
                            i < albumDescriptionControllers!.length;
                            i++) {
                          description.add(albumDescriptionControllers?[i]);
                        }

                        for (var i = 0; i < files.length; i++) {
                          var datewiseData = description.where((element) =>
                              element['Date']['Date'].toString() ==
                              files[i].first['date'].toString());

                          datewiseData.forEach((d) {
                            filesWithContentDetail.add(d);
                          });
                        }
                        for (var i = 0;
                            i < filesWithContentDetail.length;
                            i++) {
                          if (files[i].first['date'].toString() ==
                              filesWithContentDetail[i]['Date']['Date']
                                  .toString()) {
                            print(
                                "filewith content ${filesWithContentDetail[i].toString()}");

                            filesWithDescription.add({
                              "file": files[i],
                              "description": filesWithContentDetail[i]
                                      ['textController']
                                  .text
                                  .toString()
                            });
                          }
                        }
                        print(
                            "filesWithDescription ${filesWithDescription.toList()}");
                        for (var i = 0; i < filesWithDescription.length; i++) {
                          Map details = {
                            "date":
                                "${filesWithDescription[i]['file'].first['date']}",
                            "description": filesWithDescription[i]
                                    ['description']
                                .toString(),
                            "content": filesWithDescription[i]['file'],
                            "contentId": filesWithDescription[i]['contentId'],
                            "tags": tagListId?[i]
                          };
                          uploadAlbumList.add(details);
                        }

                        Get.toNamed("/UploadWithMultiChilds",
                            arguments: uploadAlbumList,
                            parameters: {
                              "groupByDate_media.length":
                                  groupByDate_media.length.toString()
                            });
                      },
                      child: Text("Upload",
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


//hey baby and baby101 bro.