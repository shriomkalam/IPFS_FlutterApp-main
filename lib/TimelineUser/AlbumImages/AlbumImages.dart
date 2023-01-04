import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:chip_list/chip_list.dart';
import 'package:comment_box/comment/comment.dart';
import 'package:drag_select_grid_view/drag_select_grid_view.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:jiffy/jiffy.dart';
import 'package:like_button/like_button.dart';
import 'package:network_to_file_image/network_to_file_image.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path/path.dart' as path;
import 'package:video_player/video_player.dart';
import '../../Api_Repository/ApiRepository.dart';
import '../../BackgroundServices/ShortVideoGenerate.dart';
import '../../Constant/ConstantDetail.dart';
import '../../Constant/LoaderClass.dart';
import '../../Constant/flutter_datetime_picker/flutter_datetime_picker.dart';
import '../../Constant/flutter_datetime_picker/src/i18n_model.dart';
import '../../Homepage/AllUserAlbumImages/SelectableItem.dart';
import '../UserTimeline.dart';
import '../UsersChildAlbums/UserChildAlbum.dart';
import '../uploadAlbum/AccessVisiblity.dart';
import 'UserChildAlbumContent.dart';

class TimelineUsersAlbumImages extends StatefulWidget {
  const TimelineUsersAlbumImages({Key? key}) : super(key: key);

  @override
  State<TimelineUsersAlbumImages> createState() =>
      _TimelineUsersAlbumImagesState();
}

class _TimelineUsersAlbumImagesState extends State<TimelineUsersAlbumImages> {
  final controller = DragSelectGridViewController();
  MyController myController = Get.put(MyController());
  final formKey = GlobalKey<FormState>();
  final TextEditingController commentController = TextEditingController();
  List? selectedImages;
  List selectedContentId = [];
  Datum? userChildAlbumContent;
  List filedata = [
    {
      'name': 'Adeleye Ayodeji',
      'pic': 'https://picsum.photos/300/30',
      'message': 'I love to code'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
    {
      'name': 'Adeleye Ayodeji',
      'pic': 'https://picsum.photos/300/30',
      'message': 'I love to code'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
    {
      'name': 'Adeleye Ayodeji',
      'pic': 'https://picsum.photos/300/30',
      'message': 'I love to code'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
  ];
  List<String> options = [
    'family trip',
    'walking for the first time',
    'Birthday'
  ];
  OverlayEntry? loader;
  FlickManager? flickManager;
  var lengthAlbum;
  var description;

  VideoPlayerController? videoPlayerController;
  List? totalSelectedImages = [];
  getVideoInitialize() async {
    await videoPlayerController?.initialize();
  }

  void getUserChildAlbumContentById(var contentID, var loader) {
    ApiRepository().getUserChildContentByAlbumId(contentID).then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        //log(jsonData.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            log("My contentID data :  ${value.toString()}");
            Loader.hideLoader(loader);
            userChildAlbumContent = Datum.fromJson(jsonData['data']);
            myController.updateparticularAlbumComment(
                userChildAlbumContent?.comments ?? []);
            myController.updatecontentId(int.parse(contentID.toString()));
            myController.updateparticulaAlbumImagecommentID(0);
            myController.updateaddToFav(userChildAlbumContent?.isFavourite);

            Get.toNamed("/TimelineAlbumParticularImage",
                arguments: userChildAlbumContent,
                parameters: {
                  // "content_id": userChildAlbumContent?.id.toString() ?? '',
                  "albumDate": userChildAlbumContent?.date.toString() ?? "",
                  "albumID": userChildAlbumContent?.albumId.toString() ?? "",
                  "description":
                      "${userChildAlbumContent?.description.toString() == "null" ? "" : userChildAlbumContent?.description.toString()}",
                  "childTillNowDate":
                      "${userChildAlbumContent?.oldBirthDate.toString()}",
                });
            // getChildrens(); birthday short
          }
        }
      } else {}
    });
  }

  @override
  void initState() {
    super.initState();
    // log(Get.arguments.length.toString());
    getVideoInitialize();
    myController.updatecontentId(0);
    print(
        "Content data ${myController.userChildAlbumContent.value.userChildAlbumContent?.data.toString()}");
    description = Get.parameters['description'].toString();
    lengthAlbum = myController
        .userChildAlbumContent.value.userChildAlbumContent?.data.length;
    selectedImages = List.generate(
        myController.userChildAlbumContent.value.userChildAlbumContent?.data
                .length ??
            0,
        (index) => null);
    controller.addListener(scheduleRebuild);
    totalSelectedImages?.clear();

    Future.delayed(Duration(milliseconds: 200))
        .then((value) => myController.updateselectedAlbumImagesCount(0));
  }

  @override
  void dispose() {
    videoPlayerController?.dispose();
    flickManager?.dispose();
    controller.removeListener(scheduleRebuild);
    super.dispose();
  }

  File fileFromDocsDir(String filename) {
    // log("filename $filename  and appDocsDir!.path ${appDocsDir!.path}");
    String pathName = path.join(
        appDocsDir!.path, filename.toString().split("/").last.toString());
    return File(pathName);
  }

  Widget getVideo(var url) {
    return Image(
      fit: BoxFit.cover,
      image: NetworkToFileImage(
        url:
            "https://www.pngall.com/wp-content/uploads/5/Video-Player-PNG-Free-Download.png",
        file: fileFromDocsDir("${url.toString()}"),
        debug: true,
      ),
      errorBuilder: (context, error, stackTrace) {
        return Text('');
      },
    );
    // flickManager = FlickManager(
    //   videoPlayerController: VideoPlayerController.network('$url',
    //       videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true)),
    //   autoPlay: false,
    // );

    // videoPlayerController?.pause();

    // if (flickManager == null) {
    //   return Text("data");
    // } else {
    //   return FlickVideoPlayer(
    //     systemUIOverlay: [SystemUiOverlay.top],
    //     flickVideoWithControls: FlickVideoWithControls(
    //       videoFit: BoxFit.contain,
    //       willVideoPlayerControllerChange: false,
    //       backgroundColor: Colors.transparent,
    //     ),
    //     flickManager: flickManager!,
    //   );
    //   ;
    // }
  }

  Widget getImages(var url) {
    //log(url.toString());
    if (url.toString().endsWith("mp4")) {
      return getVideo(url.toString());
    } else
      return Image(
        fit: BoxFit.cover,
        image: NetworkToFileImage(
          url: "${url}",
          file: fileFromDocsDir("${url.toString()}"),
          debug: true,
        ),
        errorBuilder: (context, error, stackTrace) {
          return Text('');
        },
      );
  }

  void albumParticularVisiblityChange(albumId, visiblity, contentId) {
    print(contentId.toString());
    ApiRepository().addAlbumChangePArticularVisiblity({
      "album_id": albumId.toString(),
      "visible": visiblity.toString(),
      "content_id": contentId.toList()
    }).then((value) {
      if (value != null) {
        Loader.hideLoader(loader!);
        var jsonData = jsonDecode(value.body);
        log(value.toString());

        // } else
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void multiContentDelete(albumId, contentId) {
    print(contentId.toString());
    ApiRepository().multiContentDelete({
      "album_id": albumId.toString(),
      "content_id": contentId.toList()
    }).then((value) {
      if (value != null) {
        Loader.hideLoader(loader!);
        var jsonData = jsonDecode(value.body);
        log(value.toString());

        // } else
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            Future.delayed(Duration(milliseconds: 1000))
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

  void multiContentDateChange(date, albumId, contentId) {
    print(contentId.toString());
    ApiRepository().albumParticularContentChangeDate({
      "date": date.toString(),
      "album_id": albumId.toString(),
      "content_id": contentId.toList()
    }).then((value) {
      if (value != null) {
        Loader.hideLoader(loader!);
        var jsonData = jsonDecode(value.body);
        log(value.toString());

        // } else
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            Future.delayed(Duration(milliseconds: 1000))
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
    // print("my controller ${controller.value.selectedIndexes.isEmpty}");
    // if (controller.value.selectedIndexes.isNotEmpty) {
    //   print("hey ${Get.isBottomSheetOpen} ");
    //   if (Get.isBottomSheetOpen == true) {
    //     print("heyfgsdf ${Get.isBottomSheetOpen} ");
    //   } else {
    //     print("br ${Get.isBottomSheetOpen} ");
    //     Future.delayed(Duration(milliseconds: 100)).then((value) {
    //       print(value.toString());
    //     });
    //   }
    // }
    Widget commentChild(data) {
      return ListView(
        children: [
          for (var i = 0; i < data.length; i++)
            Padding(
              padding: const EdgeInsets.fromLTRB(2.0, 8.0, 2.0, 0.0),
              child: ListTile(
                trailing: const Text("1 hour ago",
                    // textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF818181),
                      fontFamily: "Montserrat",
                      fontWeight: FontWeight.w400,
                      letterSpacing: 1,
                    )),
                leading: GestureDetector(
                  onTap: () async {
                    // Display the image in large form.
                    print("Comment Clicked");
                  },
                  child: Container(
                    height: 50.0,
                    width: 50.0,
                    decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(Radius.circular(50))),
                    child: CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 50,
                        backgroundImage: NetworkImage(data[i]['pic'] + "$i")),
                  ),
                ),
                title: Text(
                  data[i]['name'],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(data[i]['message']),
              ),
            )
        ],
      );
    }

    Widget body() {
      return SingleChildScrollView(
        child: Container(
          //color: Colors.red, myController.userChildAlbumContent.value.userChildAlbumContent?.data.length
          child: Column(
            children: [
              GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: myController.userChildAlbumContent.value
                          .userChildAlbumContent?.data.length ??
                      0,
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 5,
                      crossAxisSpacing: 5),
                  itemBuilder: (cnt, indexdata) {
                    //return Text(Get.arguments[indexdata].url.toString());
                    return GestureDetector(
                        onTap: () {
                          Overlay.of(context)!.insert(loader!);

                          getUserChildAlbumContentById(
                              myController.userChildAlbumContent.value
                                  .userChildAlbumContent?.data[indexdata].id,
                              loader);
                        },
                        onLongPress: () {
                          print(myController.userChildAlbumContent.value
                              .userChildAlbumContent?.data[indexdata]);
                          selectedImages?[indexdata] = myController
                              .userChildAlbumContent
                              .value
                              .userChildAlbumContent
                              ?.data[indexdata];
                          //  print(selectedImages?.toList().toString());

                          // print(selectedImages?[indexdata].id ==
                          //     Get.arguments[indexdata].id);
                          // print(selectedImages?.toList().toString());

                          var result = selectedImages?.where((value) {
                            print("value $value");

                            return value != null;
                          });
                          totalSelectedImages?.clear();
                          print("result is that ${result?.toList()}");
                          print(
                              "selectedImages is that ${selectedImages?.toList()}");
                          result?.forEach((selected) {
                            print(selected);
                            totalSelectedImages?.add(selected);
                          });

                          // selectedImages?.forEach(((selected) {
                          //   if (selected.runtimeType == Content) {
                          //     print(selected.id);

                          //   } else {
                          //     print("empty ${selected.runtimeType}");
                          //   }
                          // }));

                          print("empty ${totalSelectedImages?.length}");
                          myController.updateselectedAlbumImagesCount(
                              totalSelectedImages?.length);
                          setState(() {});
                          //Get.toNamed("/AlbumParticularImage");
                        },
                        child: (selectedImages?.isNotEmpty == true)
                            ? selectedImages![indexdata] != null
                                ? GestureDetector(
                                    onLongPress: () {
                                      totalSelectedImages?.remove(myController
                                          .userChildAlbumContent
                                          .value
                                          .userChildAlbumContent
                                          ?.data[indexdata]);

                                      setState(() {
                                        selectedImages?[indexdata] = null;
                                      });
                                      // print(totalSelectedImages?.toList().toString());
                                      myController
                                          .updateselectedAlbumImagesCount(
                                              totalSelectedImages?.length);
                                    },
                                    child: Card(
                                        elevation: 5,
                                        child: Container(
                                            //color: Colors.green,
                                            padding: EdgeInsets.all(0.5),
                                            child: Stack(
                                              children: [
                                                Container(
                                                    width: width,
                                                    height: height,
                                                    child: (myController
                                                                .userChildAlbumContent
                                                                .value
                                                                .userChildAlbumContent
                                                                ?.data[
                                                                    indexdata]
                                                                .contentType
                                                                .toString() ==
                                                            "video")
                                                        ? Container(
                                                            child: Stack(
                                                              fit: StackFit
                                                                  .expand,
                                                              children: [
                                                                getImages(myController
                                                                    .userChildAlbumContent
                                                                    .value
                                                                    .userChildAlbumContent
                                                                    ?.data[
                                                                        indexdata]
                                                                    .thumbUrl),
                                                                Row(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .end,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Visibility(
                                                                      visible: myController.userChildAlbumContent.value.userChildAlbumContent?.data[indexdata].isLike ==
                                                                              true
                                                                          ? true
                                                                          : false,
                                                                      child:
                                                                          Align(
                                                                        alignment:
                                                                            Alignment.bottomRight,
                                                                        child:
                                                                            Padding(
                                                                          padding: EdgeInsets.symmetric(
                                                                              horizontal: 0,
                                                                              vertical: 0),
                                                                          child:
                                                                              Icon(
                                                                            Icons.favorite,
                                                                            size:
                                                                                16,
                                                                            color:
                                                                                Colors.red,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Visibility(
                                                                      visible: int.parse(myController.userChildAlbumContent.value.userChildAlbumContent?.data[indexdata].commentCount.toString() ?? '') > 0 ==
                                                                              true
                                                                          ? true
                                                                          : false,
                                                                      child:
                                                                          Align(
                                                                        alignment:
                                                                            Alignment.bottomRight,
                                                                        child:
                                                                            Padding(
                                                                          padding: EdgeInsets.symmetric(
                                                                              horizontal: 5,
                                                                              vertical: 0),
                                                                          child:
                                                                              Image(
                                                                            image:
                                                                                const AssetImage("assets/images/Comment.png"),
                                                                            alignment:
                                                                                Alignment.center,
                                                                            height:
                                                                                14,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Expanded(
                                                                      child:
                                                                          Align(
                                                                        alignment:
                                                                            Alignment.bottomRight,
                                                                        child:
                                                                            Container(
                                                                          decoration: BoxDecoration(
                                                                              color: Colors.black26,
                                                                              borderRadius: BorderRadius.all(Radius.circular(10))),
                                                                          padding:
                                                                              EdgeInsets.symmetric(horizontal: 5),
                                                                          child: Text(
                                                                              "${(double.parse(myController.userChildAlbumContent.value.userChildAlbumContent?.data[indexdata].duration.toString() ?? "") / 60).toStringAsFixed(2)}",
                                                                              style: TextStyle(color: Colors.white, fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 0.5)),
                                                                        ),
                                                                      ),
                                                                    )
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          )
                                                        : Stack(
                                                            fit:
                                                                StackFit.expand,
                                                            alignment: Alignment
                                                                .bottomRight,
                                                            children: [
                                                              getImages(myController
                                                                  .userChildAlbumContent
                                                                  .value
                                                                  .userChildAlbumContent
                                                                  ?.data[
                                                                      indexdata]
                                                                  .url),
                                                              Visibility(
                                                                visible:
                                                                    int.parse(myController.userChildAlbumContent.value.userChildAlbumContent?.data[indexdata].commentCount.toString() ??
                                                                                '') >
                                                                            0
                                                                        ? true
                                                                        : false,
                                                                child: Align(
                                                                  alignment:
                                                                      Alignment
                                                                          .bottomRight,
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            25,
                                                                        vertical:
                                                                            5),
                                                                    child:
                                                                        Image(
                                                                      image: const AssetImage(
                                                                          "assets/images/Comment.png"),
                                                                      alignment:
                                                                          Alignment
                                                                              .center,
                                                                      height:
                                                                          14,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Visibility(
                                                                visible: myController
                                                                            .userChildAlbumContent
                                                                            .value
                                                                            .userChildAlbumContent
                                                                            ?.data[indexdata]
                                                                            .isLike ==
                                                                        true
                                                                    ? true
                                                                    : false,
                                                                child: Align(
                                                                  alignment:
                                                                      Alignment
                                                                          .bottomRight,
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            5,
                                                                        vertical:
                                                                            5),
                                                                    child: Icon(
                                                                      Icons
                                                                          .favorite,
                                                                      size: 16,
                                                                      color: Colors
                                                                          .red,
                                                                    ),
                                                                  ),
                                                                ),
                                                              )
                                                            ],
                                                          )),
                                                Container(
                                                  alignment: Alignment.center,
                                                  child: CircleAvatar(
                                                      backgroundColor:
                                                          Colors.green,
                                                      radius: 15,
                                                      child: Icon(Icons.done)),
                                                )
                                              ],
                                            ))),
                                  )
                                : (myController
                                            .userChildAlbumContent
                                            .value
                                            .userChildAlbumContent
                                            ?.data[indexdata]
                                            .contentType
                                            .toString() ==
                                        "video")
                                    ? Container(
                                        child: Stack(
                                          fit: StackFit.expand,
                                          children: [
                                            getImages(myController
                                                .userChildAlbumContent
                                                .value
                                                .userChildAlbumContent
                                                ?.data[indexdata]
                                                .thumbUrl),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Visibility(
                                                  visible: myController
                                                              .userChildAlbumContent
                                                              .value
                                                              .userChildAlbumContent
                                                              ?.data[indexdata]
                                                              .isLike ==
                                                          true
                                                      ? true
                                                      : false,
                                                  child: Align(
                                                    alignment:
                                                        Alignment.bottomRight,
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 0,
                                                              vertical: 0),
                                                      child: Icon(
                                                        Icons.favorite,
                                                        size: 16,
                                                        color: Colors.red,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Visibility(
                                                  visible: int.parse(myController
                                                                  .userChildAlbumContent
                                                                  .value
                                                                  .userChildAlbumContent
                                                                  ?.data[
                                                                      indexdata]
                                                                  .commentCount
                                                                  .toString() ??
                                                              '') >
                                                          0
                                                      ? true
                                                      : false,
                                                  child: Align(
                                                    alignment:
                                                        Alignment.bottomRight,
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 5,
                                                              vertical: 0),
                                                      child: Image(
                                                        image: const AssetImage(
                                                            "assets/images/Comment.png"),
                                                        alignment:
                                                            Alignment.center,
                                                        height: 14,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Align(
                                                    alignment:
                                                        Alignment.bottomRight,
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                          color: Colors.black26,
                                                          borderRadius:
                                                              BorderRadius.all(
                                                                  Radius
                                                                      .circular(
                                                                          10))),
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 5),
                                                      child: Text(
                                                          "${((((double.parse(myController.userChildAlbumContent.value.userChildAlbumContent?.data[indexdata].duration.toString() ?? "")) / 60).truncate()) % 60).toString().padLeft(2, '0')} : ${(num.parse(myController.userChildAlbumContent.value.userChildAlbumContent?.data[indexdata].duration ?? "") % 60).floor()}",
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontFamily:
                                                                  "Montserrat",
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              letterSpacing:
                                                                  0.5)),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ],
                                        ),
                                      )
                                    : Stack(
                                        fit: StackFit.expand,
                                        alignment: Alignment.bottomRight,
                                        children: [
                                          getImages(myController
                                              .userChildAlbumContent
                                              .value
                                              .userChildAlbumContent
                                              ?.data[indexdata]
                                              .url),
                                          Visibility(
                                            visible: int.parse(myController
                                                            .userChildAlbumContent
                                                            .value
                                                            .userChildAlbumContent
                                                            ?.data[indexdata]
                                                            .commentCount
                                                            .toString() ??
                                                        '') >
                                                    0
                                                ? true
                                                : false,
                                            child: Align(
                                              alignment: Alignment.bottomRight,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 25,
                                                    vertical: 5),
                                                child: Image(
                                                  image: const AssetImage(
                                                      "assets/images/Comment.png"),
                                                  alignment: Alignment.center,
                                                  height: 14,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Visibility(
                                            visible: myController
                                                        .userChildAlbumContent
                                                        .value
                                                        .userChildAlbumContent
                                                        ?.data[indexdata]
                                                        .isLike ==
                                                    true
                                                ? true
                                                : false,
                                            child: Align(
                                              alignment: Alignment.bottomRight,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 5, vertical: 5),
                                                child: Icon(
                                                  Icons.favorite,
                                                  size: 16,
                                                  color: Colors.red,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                            : Text(""));
                    // Text("${userchildAlbum?.data[index].contentsDetail?[indexdata].url.toString()}"),
                  }),
              Wrap(
                children: [
                  Container(
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                    child: Text("${description}",
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: Color(0xFF818181),
                          fontFamily: "Montserrat",
                          letterSpacing: 0.5,
                          fontWeight: FontWeight.w400,
                          //letterSpacing: 0.5,
                        )),
                  ),
                ],
              )
            ],
          ),
        ),
      );
      // itemBuilder: (cnt, index) {
      //   return GestureDetector(
      //     child:
      // Image.network(
      //       "https://i.pinimg.com/550x/7e/ea/31/7eea31e289d88f4e320684fb433d340d.jpg",
      //       fit: BoxFit.cover,
      //     ),
      //     onTap: () {},
      //   );
      // });
    }

    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          // actions: [
          //   IconButton(
          //     splashRadius: 22,
          //     constraints: const BoxConstraints(maxWidth: 40),
          //     onPressed: () {},
          //     alignment: Alignment.centerLeft,
          //     visualDensity: VisualDensity.comfortable,
          //     icon: const Image(image: AssetImage("assets/images/Menu.png")),
          //   ),
          // ],
          iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
          title: Column(
            children: [
              Obx(() {
                return Text(
                    "${myController.userChildAlbumContent.value.userChildAlbumContent?.data.first.oldDate}",
                    style: TextStyle(
                        color: Colors.black,
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                        fontSize: 14));
              }),
              Obx(() {
                return Text(
                    "${myController.userChildAlbumContent.value.userChildAlbumContent?.data.first.date}",
                    style: TextStyle(
                        color: Color(0xFF818181),
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                        fontSize: 12));
              })
            ],
          ),
        ),
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body: body(),
        bottomSheet: Obx(() {
          return int.parse(myController
                      .selectedAlbumImagesCount.value.selectedAlbumImagesCount
                      .toString()) >
                  0
              ? BottomSheet(
                  onClosing: () {},
                  builder: (cnt) {
                    return Container(
                      decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                                blurRadius: 5,
                                color: Colors.grey.shade300,
                                blurStyle: BlurStyle.outer,
                                spreadRadius: 0)
                          ],
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20))),
                      height: height * 0.07,
                      width: width,
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: height * 0.05,
                              //color: Colors.amber,
                              alignment: Alignment.center,
                              child: IconButton(
                                  onPressed: () {
                                    for (Datum selectedFiles
                                        in totalSelectedImages ?? []) {
                                      print(selectedFiles.toJson());
                                    }
                                    // Overlay.of(context)!.insert(loader!);
                                    // // print(Get.arguments.id);
                                    // albumParticularAddToFav(
                                    //     Get.arguments.albumId,
                                    //     Get.arguments.id);
                                  },
                                  icon: Image(
                                    image: const AssetImage(
                                        "assets/images/favInActive.png"),
                                    alignment: Alignment.center,
                                    height: height * 0.03,
                                  ),
                                  padding: const EdgeInsets.all(0)),
                              // child: Obx(() {
                              //   return (controller.addToFav.value.addToFav ==
                              //           false)
                              //       ? IconButton(
                              //           onPressed: () {
                              //             Overlay.of(context)!.insert(loader!);
                              //             // print(Get.arguments.id);
                              //             albumParticularAddToFav(
                              //                 Get.arguments.albumId,
                              //                 Get.arguments.id);
                              //           },
                              //           icon: Image(
                              //             image: const AssetImage(
                              //                 "assets/images/favInActive.png"),
                              //             alignment: Alignment.center,
                              //             height: height * 0.03,
                              //           ),
                              //           padding: const EdgeInsets.all(0))
                              //       : IconButton(
                              //           onPressed: () {
                              //             Overlay.of(context)!.insert(loader!);
                              //             // print(Get.arguments.id);
                              //             albumParticularRemoveToFav(
                              //                 Get.arguments.albumId,
                              //                 Get.arguments.id);

                              //             // print(Get.arguments.albumId);
                              //             // Get.defaultDialog(
                              //             //     //barrierDismissible: false,
                              //             //     title: "",
                              //             //     contentPadding: const EdgeInsets.all(0),
                              //             //     content: SizedBox(
                              //             //       //color: Colors.red,
                              //             //       height: height * 0.2,
                              //             //       width: width,
                              //             //       child: SingleChildScrollView(
                              //             //         physics: const ScrollPhysics(),
                              //             //         child: SizedBox(
                              //             //             width: width,
                              //             //             //color: Colors.amber,
                              //             //             child: ChipList(
                              //             //               extraOnToggle: (v) {
                              //             //                 Get.back();
                              //             //               },
                              //             //               axis: Axis.horizontal,

                              //             //               shouldWrap: true,
                              //             //               listOfChipNames: options,
                              //             //               activeBgColorList: const [
                              //             //                 Colors.green
                              //             //               ],
                              //             //               inactiveBgColorList: [
                              //             //                 Colors.grey.shade50
                              //             //               ],
                              //             //               // activeTextColorList: [],
                              //             //               // inactiveTextColorList: [],
                              //             //               // activeBorderColorList: [],
                              //             //               inactiveBorderColorList: [
                              //             //                 Colors.grey.shade200
                              //             //               ],
                              //             //               listOfChipIndicesCurrentlySeclected: const [
                              //             //                 0
                              //             //               ],
                              //             //             )),
                              //             //       ),
                              //             //     ));
                              //           },
                              //           icon: Image(
                              //             image: const AssetImage(
                              //                 "assets/images/FavActive.png"),
                              //             alignment: Alignment.center,
                              //             height: height * 0.03,
                              //           ),
                              //           padding: const EdgeInsets.all(0));
                              // })
                            ),
                          ),
                          Expanded(
                            child: Container(
                                height: height * 0.05,
                                // color: Colors.green,
                                child: IconButton(
                                    onPressed: () {
                                      selectedContentId.clear();
                                      Get.bottomSheet(BottomSheet(
                                          enableDrag: false,
                                          onClosing: () {},
                                          builder: (cnt) {
                                            return Container(
                                                color: Colors.white,
                                                width: width,
                                                height: height * 0.4,
                                                child: ListView.builder(
                                                    shrinkWrap: true,
                                                    itemCount:
                                                        visiblityAccess.length,
                                                    itemBuilder: (cnt, index) {
                                                      return Obx(() {
                                                        return RadioListTile(
                                                          contentPadding:
                                                              EdgeInsets.zero,
                                                          isThreeLine: false,
                                                          visualDensity:
                                                              VisualDensity
                                                                  .comfortable,
                                                          groupValue: myController
                                                              .visiblitySelectedParticularAlbum
                                                              .value
                                                              .visiblitySelectedParticularAlbum
                                                              .toString(),
                                                          subtitle: Text(
                                                              visiblityAccess[
                                                                      index]
                                                                  .description
                                                                  .toString(),
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF818181),
                                                                fontFamily:
                                                                    "Montserrat",
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                letterSpacing:
                                                                    1,
                                                              )),
                                                          title: Text(
                                                              visiblityAccess[
                                                                      index]
                                                                  .title
                                                                  .toString(), //818181
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF6790D3),
                                                                fontFamily:
                                                                    "Montserrat",
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                letterSpacing:
                                                                    1,
                                                              )),
                                                          value:
                                                              visiblityAccess[
                                                                      index]
                                                                  .value
                                                                  .toString(),
                                                          activeColor:
                                                              Colors.blue,
                                                          onChanged: (value) {
                                                            // Get.back();

                                                            myController
                                                                .updateuserChildAlbumvisiblitySelectedParticularAlbum(
                                                                    value);

                                                            Get.back();
                                                            for (Datum selectedFiles
                                                                in totalSelectedImages ??
                                                                    []) {
                                                              selectedContentId
                                                                  .add(
                                                                      selectedFiles
                                                                          .id);
                                                            }
                                                            print(
                                                                selectedContentId
                                                                    .toList());
                                                            Overlay.of(context)!
                                                                .insert(
                                                                    loader!);
                                                            albumParticularVisiblityChange(
                                                                totalSelectedImages
                                                                    ?.first
                                                                    .albumId
                                                                    .toString(),
                                                                myController
                                                                    .visiblitySelectedParticularAlbum
                                                                    .value
                                                                    .visiblitySelectedParticularAlbum
                                                                    .toString(),
                                                                selectedContentId
                                                                    .toList());
                                                          },
                                                        );
                                                        ;
                                                      });
                                                    }));
                                          }));
                                    },
                                    icon: Image(
                                      image:
                                          AssetImage("assets/images/Hide.png"),
                                      alignment: Alignment.center,
                                      height: height * 0.03,
                                    ),
                                    padding: EdgeInsets.all(0))),
                          ),
                          Expanded(
                            child: Container(
                                height: height * 0.05,
                                // color: Colors.blueAccent,
                                child: IconButton(
                                    onPressed: () {
                                      selectedContentId.clear();
                                      Get.defaultDialog(
                                          barrierDismissible: false,
                                          radius: 10,
                                          contentPadding: EdgeInsets.all(0),
                                          actions: [
                                            Container(
                                              margin: EdgeInsets.all(5),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: [
                                                  FlatButton(
                                                      onPressed: () {
                                                        Get.back();
                                                        for (Datum selectedFiles
                                                            in totalSelectedImages ??
                                                                []) {
                                                          selectedContentId.add(
                                                              selectedFiles.id);
                                                        }
                                                        Overlay.of(context)!
                                                            .insert(loader!);
                                                        multiContentDelete(
                                                            totalSelectedImages
                                                                ?.first.albumId
                                                                .toString(),
                                                            selectedContentId
                                                                .toList());
                                                      },
                                                      child: Text(
                                                        "YES",
                                                        style: TextStyle(
                                                            color: Color(
                                                                0xFF818181),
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
                                                            color: Color(
                                                                0xFF818181),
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
                                                  child: FittedBox(
                                                    child: Text(
                                                      "Are you sure want to delete?",
                                                      style: TextStyle(
                                                          color:
                                                              Color(0xFF6790D3),
                                                          fontFamily:
                                                              "Montserrat",
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          letterSpacing: 1,
                                                          fontSize: 18),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ));
                                    },
                                    icon: Image(
                                      image: AssetImage(
                                          "assets/images/delete.png"),
                                      alignment: Alignment.center,
                                      height: height * 0.03,
                                    ),
                                    padding: EdgeInsets.all(0))),
                          ),
                          Expanded(
                            child: Container(
                                height: height * 0.05,
                                // color: Colors.green,
                                child: IconButton(
                                    onPressed: () async {
                                      String year = "", month = "", day = "";

                                      myController.updateisChildOldest("");
                                      selectedContentId.clear();
                                      String selectDate = "";
                                      DatePicker.showDatePicker(context,
                                          showTitleActions: true,
                                          minTime: DateTime(1970, 1, 1),
                                          maxTime: DateTime.now(),
                                          onChanged: (date) {
                                        final birthDaydate = Jiffy(
                                                "${date.year}-${date.month}-${date.day}")
                                            .fromNow();

                                        if (birthDaydate.contains("year") ||
                                            birthDaydate.contains("years")) {
                                          if (birthDaydate.split("").first ==
                                              "a") {
                                            year = "1";
                                          } else {
                                            year =
                                                "${birthDaydate.split("")[0]}${birthDaydate.split("")[1]}";
                                          }
                                        } else if (birthDaydate
                                                .contains("month") ||
                                            birthDaydate.contains("months")) {
                                          if (birthDaydate.split("").first ==
                                              "a") {
                                            month = "1";
                                          } else {
                                            month =
                                                "${birthDaydate.split("")[0]}${birthDaydate.split("")[1]}";
                                          }
                                        } else if (birthDaydate
                                                .contains("day") ||
                                            birthDaydate.contains("days")) {
                                          if (birthDaydate.split("").first ==
                                              "a") {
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

                                        myController.updateisChildOldest(
                                            "${year.toString().isNotEmpty ? '${year.toString()}Y' : ''} ${(DateTime.now().month - date.month).isNegative ? "" : (DateTime.now().month - date.month) == 0 ? '' : '${(DateTime.now().month - date.month)}M'} ${(DateTime.now().day - date.day).isNegative ? "" : (DateTime.now().day - date.day) == 0 ? '' : '${(DateTime.now().day - date.day)}Ds'} ");

                                        print(myController
                                            .isChildOldest.value.isChildOldest
                                            ?.trim()
                                            .isEmpty);
                                      }, onConfirm: (date) {
                                        selectDate =
                                            "${date.year}-${date.month}-${date.day}";
                                        print('confirm $date');
                                        for (Datum selectedFiles
                                            in totalSelectedImages ?? []) {
                                          selectedContentId
                                              .add(selectedFiles.id);
                                        }
                                        Overlay.of(context)!.insert(loader!);

                                        multiContentDateChange(
                                            selectDate.toString(),
                                            totalSelectedImages?.first.albumId
                                                .toString(),
                                            selectedContentId.toList());
                                      }, onCancel: () {
                                        selectDate = "";
                                      },
                                          currentTime: DateTime.now(),
                                          locale: LocaleType.en);
                                    },
                                    icon: Image(
                                      image: AssetImage(
                                          "assets/images/calendar.png"),
                                      alignment: Alignment.center,
                                      height: height * 0.03,
                                    ),
                                    padding: EdgeInsets.all(0))),
                          ),
                          Expanded(
                            child: SizedBox(
                                height: height * 0.05,
                                //color: Colors.deepPurple,
                                child: IconButton(
                                    onPressed: () {
                                      List<String> selectedFilesShare = [];
                                      selectedFilesShare.clear();
                                      for (Datum selectedFiles
                                          in totalSelectedImages ?? []) {
                                        print("url :${selectedFiles.toJson()}");
                                        selectedFilesShare
                                            .add(selectedFiles.url);
                                      }
                                      Share.share(
                                          "${selectedFilesShare.toList().toString()}");
                                    },
                                    icon: Image(
                                      image: const AssetImage(
                                          "assets/images/Share.png"),
                                      alignment: Alignment.center,
                                      height: height * 0.03,
                                    ),
                                    padding: const EdgeInsets.all(0))),
                          ),
                          Expanded(
                            child: Container(
                                height: height * 0.05,
                                // color: Colors.blueAccent,
                                child: IconButton(
                                    onPressed: () {
                                      selectedContentId.clear();
                                      myController.updateselectByEmail(0);
                                      for (Datum selectedFiles
                                          in totalSelectedImages ?? []) {
                                        selectedContentId.add(selectedFiles.id);
                                      }
                                      Get.defaultDialog(
                                          title: "Move/Copy",
                                          titleStyle: TextStyle(
                                            fontFamily: "Montserrat",
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: 0.5,
                                          ),
                                          content: Column(
                                            children: [
                                              ListTile(
                                                leading: Icon(
                                                  Icons
                                                      .drive_file_move_outlined,
                                                  color: Color(0xFF6790D3),
                                                ),
                                                title: const Text(
                                                  "Move",
                                                  style: TextStyle(
                                                    fontFamily: "Montserrat",
                                                    fontWeight: FontWeight.w500,
                                                    letterSpacing: 0.5,
                                                  ),
                                                ),
                                                trailing: Obx(() {
                                                  return Radio(
                                                      value: 1,
                                                      groupValue: myController
                                                          .selectByEmail
                                                          .value
                                                          .selectByEmail,
                                                      onChanged: (v) {
                                                        myController
                                                            .updateselectByEmail(
                                                                v);

                                                        Get.toNamed(
                                                            "/MoveCopyMultiContent",
                                                            arguments:
                                                                selectedContentId
                                                                    .toList(),
                                                            parameters: {
                                                              "action": "0",
                                                              "childID": totalSelectedImages
                                                                      ?.first
                                                                      .childId
                                                                      .toString() ??
                                                                  '',
                                                              "album_id":
                                                                  totalSelectedImages
                                                                          ?.first
                                                                          .albumId
                                                                          .toString() ??
                                                                      '',
                                                            })?.then((value) =>
                                                            Get.back());
                                                      });
                                                }),
                                              ),
                                              ListTile(
                                                leading: Icon(
                                                  Icons.folder_copy_outlined,
                                                  color: Color(0xFF6790D3),
                                                ),
                                                title: const Text("Copy",
                                                    style: TextStyle(
                                                      fontFamily: "Montserrat",
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      letterSpacing: 0.5,
                                                    )),
                                                trailing: Obx(() {
                                                  return Radio(
                                                      value: 2,
                                                      groupValue: myController
                                                          .selectByEmail
                                                          .value
                                                          .selectByEmail,
                                                      onChanged: (v) {
                                                        print(
                                                            totalSelectedImages
                                                                ?.first
                                                                .toString());
                                                        myController
                                                            .updateselectByEmail(
                                                                v);
                                                        Get.toNamed(
                                                            "/MoveCopyMultiContent",
                                                            arguments:
                                                                selectedContentId
                                                                    .toList(),
                                                            parameters: {
                                                              "action": "1",
                                                              "childID": totalSelectedImages
                                                                      ?.first
                                                                      .childId
                                                                      .toString() ??
                                                                  '',
                                                              "album_id":
                                                                  totalSelectedImages
                                                                          ?.first
                                                                          .albumId
                                                                          .toString() ??
                                                                      '',
                                                            })?.then((value) =>
                                                            Get.back());
                                                        // Get.toNamed(
                                                        //     "/MoveCopyContent",
                                                        //     arguments:
                                                        //         Get.arguments,
                                                        //     parameters: {
                                                        //       "childID": childID
                                                        //           .toString(),
                                                        //       "content_id":
                                                        //           contentID
                                                        //               .toString(),
                                                        //       "action": "1",
                                                        //       "albumDate":
                                                        //           "${Get.parameters['albumDate']}",
                                                        //       "albumID":
                                                        //           "${Get.parameters['albumID']}",
                                                        //       "description":
                                                        //           "${Get.parameters['description'].toString() == "null" ? "" : Get.parameters['description'].toString()}",
                                                        //       "childTillNowDate":
                                                        //           "${Get.parameters['childTillNowDate'].toString()}",
                                                        //     })?.then((value) =>
                                                        //     Get.back());
                                                      });
                                                }),
                                              )
                                            ],
                                          ));
                                    },
                                    icon: Image(
                                      image: AssetImage(
                                          "assets/images/folder.png"),
                                      alignment: Alignment.center,
                                      height: height * 0.03,
                                    ),
                                    padding: EdgeInsets.all(0))),
                          ),
                          Expanded(
                            child: Container(
                                height: height * 0.05,
                                // color: Colors.blueAccent,
                                child: IconButton(
                                    onPressed: () async {
                                      List files = [];
                                      List paths = [];
                                      List filesPaths = [];

                                      files.clear();
                                      paths.clear();
                                      filesPaths.clear();

                                      bool permission = await ConstantFunction
                                          .promptPermissionSetting();

                                      if (permission == false) {
                                        ConstantFunction
                                            .promptPermissionSetting();
                                      }
                                      Overlay.of(context)!.insert(loader!);
                                      Directory dir = Directory(
                                          '/storage/emulated/0/LittlestContent');
                                      if ((await dir.exists())) {
                                        print("Exist");
                                      } else {
                                        print("not Exist");
                                        dir.createSync();
                                      }

                                      if (dir
                                          .listSync(recursive: true)
                                          .toList()
                                          .isNotEmpty) {
                                        files = dir
                                            .listSync(recursive: true)
                                            .toList();

                                        if (files.isNotEmpty) {
                                          for (var file in files) {
                                            paths.add(file.path
                                                .toString()
                                                .split("/")
                                                .last
                                                .toString()
                                                .trim());
                                            filesPaths.add(file);
                                          }
                                        }
                                      }
                                      Loader.hideLoader(loader!);
                                      // print("paths :- ${paths.toList()}");
                                      for (var i = 0;
                                          i <
                                              int.parse(totalSelectedImages
                                                      ?.length
                                                      .toString() ??
                                                  '');
                                          i++) {
                                        for (var j = 0;
                                            j <
                                                int.parse(myController
                                                        .userChildAlbumContent
                                                        .value
                                                        .userChildAlbumContent
                                                        ?.data
                                                        .length
                                                        .toString() ??
                                                    '');
                                            j++) {
                                          if (paths.toList().contains(
                                              myController
                                                  .userChildAlbumContent
                                                  .value
                                                  .userChildAlbumContent
                                                  ?.data[j]
                                                  .url
                                                  .toString()
                                                  .split("/")
                                                  .last
                                                  .toString()
                                                  .trim())) {
                                            for (var f = 0;
                                                f < filesPaths.length;
                                                f++) {
                                              // print(
                                              //     " $j ${userChildAlbumContent?.data[j].url.toString().split("/").last.toString().trim()} ${filesPaths[f].path.toString().split("/").last.toString()}");
                                              if (filesPaths[f]
                                                      .path
                                                      .toString()
                                                      .split("/")
                                                      .last
                                                      .toString()
                                                      .trim() ==
                                                  myController
                                                      .userChildAlbumContent
                                                      .value
                                                      .userChildAlbumContent
                                                      ?.data[j]
                                                      .url
                                                      .toString()
                                                      .split("/")
                                                      .last
                                                      .toString()
                                                      .trim()) {
                                                if (File(filesPaths[f]
                                                            .path
                                                            .toString())
                                                        .existsSync() ==
                                                    true) {
                                                  File(filesPaths[f]
                                                          .path
                                                          .toString())
                                                      .delete()
                                                      .then((value) async {
                                                    final taskId =
                                                        await FlutterDownloader
                                                            .enqueue(
                                                      url: myController
                                                          .userChildAlbumContent
                                                          .value
                                                          .userChildAlbumContent
                                                          ?.data[j]
                                                          .url,
                                                      headers: {
                                                        'auth':
                                                            'test_for_sql_encoding'
                                                      }, // optional: header send with url (auth token etc)
                                                      savedDir:
                                                          dir.path.toString(),

                                                      showNotification:
                                                          true, // show download progress in status bar (for Android)
                                                      requiresStorageNotLow:
                                                          true,

                                                      // fileName:
                                                      //     '${element.url.toString().split("/").last.toString()}',
                                                      openFileFromNotification:
                                                          true, // click on notification to open downloaded file (for Android)
                                                    );
                                                  });
                                                }
                                              }
                                            }
                                          } else {
                                            print(
                                                "downloading start $j  ${myController.userChildAlbumContent.value.userChildAlbumContent?.data.length}");
                                            final taskId =
                                                await FlutterDownloader.enqueue(
                                              url: myController
                                                  .userChildAlbumContent
                                                  .value
                                                  .userChildAlbumContent
                                                  ?.data[j]
                                                  .url,
                                              headers: {
                                                'auth': 'test_for_sql_encoding'
                                              }, // optional: header send with url (auth token etc)
                                              savedDir: dir.path.toString(),

                                              showNotification:
                                                  true, // show download progress in status bar (for Android)
                                              requiresStorageNotLow: true,

                                              fileName:
                                                  '${myController.userChildAlbumContent.value.userChildAlbumContent?.data[j].url.toString().split("/").last.toString().trim()}',
                                              openFileFromNotification:
                                                  true, // click on notification to open downloaded file (for Android)
                                            );
                                          }
                                        }
                                      }
                                    },
                                    icon: Image(
                                      image: AssetImage(
                                          "assets/images/download.png"),
                                      alignment: Alignment.center,
                                      height: height * 0.03,
                                    ),
                                    padding: EdgeInsets.all(0))),
                          ),
                        ],
                      ),
                    );
                  })
              : Text("");
        }));
  }

  void scheduleRebuild() => setState(() {});
}
