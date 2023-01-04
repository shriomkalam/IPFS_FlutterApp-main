import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:chip_list/chip_list.dart';
import 'package:comment_box/comment/comment.dart';
import 'package:drag_select_grid_view/drag_select_grid_view.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:like_button/like_button.dart';
import 'package:network_to_file_image/network_to_file_image.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';
import 'package:path/path.dart' as path;
import '../../../Api_Repository/ApiRepository.dart';
import '../../../Constant/ConstantDetail.dart';
import '../../../Constant/LoaderClass.dart';
import '../../../VoiceMessanger/Voice_message.dart';
import '../../AlbumImages/UserChildAlbumContent.dart';
import '../../UserAlbumComments/UserAlbumComments.dart';
import '../../UserTimeline.dart';
import '../../UsersChildAlbums/UserChildAlbum.dart';

class JournalDisplayAndEdit extends StatefulWidget {
  const JournalDisplayAndEdit({Key? key}) : super(key: key);

  @override
  State<JournalDisplayAndEdit> createState() => _JournalDisplayAndEditState();
}

class _JournalDisplayAndEditState extends State<JournalDisplayAndEdit> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController commentController = TextEditingController();
  List? selectedImages;
  Datum? userChildAlbumContent;
  MyController myController = Get.put(MyController());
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
  final controller = DragSelectGridViewController();
  VideoPlayerController? videoPlayerController;
  List? totalSelectedImages = [];
  getVideoInitialize() async {
    await videoPlayerController?.initialize();
  }

  void albumLike(albumId) {
    ApiRepository()
        .addAlbumLike({"album_id": albumId.toString()}).then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        log(value.toString());

        // } else
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            // getUSerTimelineAlbums(Shared.pref?.getString("childId"));
            //getUSerTimelineAlbums(userchildrens.data[0].childsId);
          } else {
            //Constant.showSnackbar(msg: jsonData['message']);
            // Shared.get().then((sharedPreference) {
            //   sharedPreference.setBool("login", false);
            // });
          }
        }
      } else {
        //Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  Future<bool> onLikeButtonTapped(bool isLiked, albumID) async {
    albumLike(albumID);

    /// send your request here
    // final bool success= await sendRequest();

    /// if failed, you can do nothing
    // return success? !isLiked:isLiked;

    return !isLiked;
  }

  void albumDelete(albumId, childID) {
    ApiRepository().albumDelete(albumId).then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        log(value.toString());

        // } else
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);

            // getUSerTimelineAlbums(childID.toString());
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

  void getUSerTimelineAlbumsComments(var albumId, var childID) {
    //controller.userChildrens.value.userChildrens?.clear();
    print("my user albumId id is :- $albumId");
    ApiRepository().getUserChildAlbumsComments(albumId).then((value) {
      if (value != null) {
        Loader.hideLoader(loader!);
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            log(jsonData.toString());
            UserAlbumComments userAlbumComments =
                UserAlbumComments.fromJson(jsonData);
            myController.updatealbumComments(userAlbumComments.albumComments);
            myController.updatealbumID(int.parse(albumId.toString()));
            myController.updatecommentID(0);

            Get.toNamed("/AllUserAlbum", parameters: {
              "albumDate": "${Get.parameters['albumDate']}",
              "albumID": "${Get.parameters['albumID']}",
              "childTillNowDate": "${Get.parameters['childTillNowDate']}",
              "description": "${Get.parameters['description']}",
              "isLiked": "${Get.parameters['isLiked']}",
              "likeCounts": "${Get.parameters['likeCounts']}",
              "commentCount": "${Get.parameters['commentCount']}",
            });

            // ?.then((value) {
            //   print("childid $childID");

            //   ApiRepository().getUserChildAlbums(childID).then((value) {
            //     if (value != null) {
            //       //log(value.toString());
            //       var jsonData = jsonDecode(value);

            //       if (jsonData['status'] == 200 && jsonData['success'] == true) {
            //         if (jsonData['data'].isNotEmpty == true) {
            //           UsersChildAlbums userchildAlbum =
            //               UsersChildAlbums.fromJson(jsonData);
            //           myController.updatealbumDetail(userchildAlbum.data);
            //           log(value.toString());
            //         }
            //         // setState(() {
            //         //   visible = true;
            //         // });
            //         //controller.updateuserChildrens(userchildrens.data);
            //       } else {
            //         // Constant.showSnackbar(msg: jsonData['message']);
            //         // Shared.get().then((sharedPreference) {
            //         //   sharedPreference.setBool("login", false);
            //         // });
            //         // setState(() {
            //         //   visible = true;
            //         // });
            //       }
            //     } else {
            //       //Constant.showSnackbar(msg: "No Internet connection");
            //     }
            //   });
            // });

          } else {
            // Constant.showSnackbar(msg: jsonData['message']);

            // Shared.get().then((sharedPreference) {
            //   sharedPreference.setBool("login", false);
            // });
          }
        }
      } else {
        // Constant.showSnackbar(msg: "No Internet connection");
      }
    });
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
//work from here from tommorow

            Get.toNamed("/TimelineAlbumParticularImage",
                arguments: userChildAlbumContent,
                parameters: {
                  "albumDate": userChildAlbumContent?.date.toString() ?? "",
                  "albumID": userChildAlbumContent?.albumId.toString() ?? "",
                  "description":
                      "${userChildAlbumContent?.description.toString() == "null" ? "" : userChildAlbumContent?.description.toString()}",
                  "childTillNowDate":
                      "${userChildAlbumContent?.oldBirthDate.toString()}",
                });
            // getChildrens();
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
        (index) => "");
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
        child: SizedBox(
          //color: Colors.red,

          //
          // myController.userChildAlbumContent.value.userChildAlbumContent?.data.length
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  margin: EdgeInsets.symmetric(horizontal: 10),
                  width: width * 0.4,
                  //color: Colors.blue,
                  alignment: Alignment.centerLeft,
                  child: Obx(() {
                    return TextField(
                      readOnly: true,
                      autofocus: false,
                      // controller: selectDate,
                      style: const TextStyle(fontSize: 18, letterSpacing: 0.5),
                      enableInteractiveSelection: true,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        suffixIconConstraints: const BoxConstraints(
                          minHeight: 10,
                          minWidth: 10,
                        ),
                        // suffixIcon: const Image(
                        //   image: AssetImage("assets/images/calendar.png"),
                        // ),
                        hintText:
                            "${myController.userChildAlbumContent.value.userChildAlbumContent?.data.first.date.toString()}",
                        hintStyle: const TextStyle(
                          color: Color(0xFF818181),
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w600,
                        ),
                        isCollapsed: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: 5),
                        counter: const Offstage(),
                      ),
                    );
                  })),
              Container(
                  margin: EdgeInsets.symmetric(horizontal: 10),
                  width: width * 0.7,
                  //color: Colors.blue,
                  alignment: Alignment.centerLeft,
                  child: Obx(() {
                    return TextField(
                      readOnly: true,
                      autofocus: false,
                      // controller: selectDate,
                      style: const TextStyle(fontSize: 18, letterSpacing: 0.5),
                      enableInteractiveSelection: true,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        suffixIconConstraints: const BoxConstraints(
                          minHeight: 10,
                          minWidth: 10,
                        ),
                        // suffixIcon: const Image(
                        //   image: AssetImage("assets/images/calendar.png"),
                        // ),
                        hintText:
                            "${myController.userChildAlbumContent.value.userChildAlbumContent?.data.first.oldBirthDate.toString()} | ${myController.userChildAlbumContent.value.userChildAlbumContent?.data.first.visible.toString() == "family_other" ? "Family and Followers" : myController.userChildAlbumContent.value.userChildAlbumContent?.data.first.visible.toString().capitalizeFirst}",
                        hintStyle: const TextStyle(
                          color: Color(0xFF818181),
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w600,
                        ),
                        isCollapsed: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: 5),
                        counter: const Offstage(),
                      ),
                    );
                  })),
              SizedBox(
                height: 10,
              ),
              Obx(() {
                return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: myController.userChildAlbumContent.value
                            .userChildAlbumContent?.data.length ??
                        0,
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    itemBuilder: (cnt, indexdata) {
                      print(
                          "descripton :- ${myController.userChildAlbumContent.value.userChildAlbumContent?.data[indexdata].description.toString()}");
                      //return Text(Get.arguments[indexdata].url.toString());
                      return (myController
                                  .userChildAlbumContent
                                  .value
                                  .userChildAlbumContent
                                  ?.data[indexdata]
                                  .contentType
                                  .toString() ==
                              "video")
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    print(
                                        "url :${myController.userChildAlbumContent.value.userChildAlbumContent?.data[indexdata].url.toString()}");

                                    Get.toNamed(
                                        "/JournalPreviewAlbumImageAndVideo",
                                        arguments: myController
                                            .userChildAlbumContent
                                            .value
                                            .userChildAlbumContent
                                            ?.data[indexdata]
                                            .url
                                            .toString());
                                  },
                                  child: SizedBox(
                                    height: height * 0.3,
                                    width: width * 0.7,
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
                                              MainAxisAlignment.end,
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                  color: Colors.black26,
                                                  borderRadius:
                                                      BorderRadius.all(
                                                          Radius.circular(10))),
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 5),
                                              child: Text(
                                                  "${(double.parse(myController.userChildAlbumContent.value.userChildAlbumContent?.data[indexdata].duration.toString() ?? "") / 60).toStringAsFixed(2)}",
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontFamily: "Montserrat",
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      letterSpacing: 0.5)),
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Wrap(
                                  children: [
                                    Container(
                                      alignment: Alignment.centerLeft,
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      child: Text(
                                          "${myController.userChildAlbumContent.value.userChildAlbumContent?.data[indexdata].description.toString()}",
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
                            )
                          : (myController
                                      .userChildAlbumContent
                                      .value
                                      .userChildAlbumContent
                                      ?.data[indexdata]
                                      .contentType
                                      .toString() ==
                                  "audio")
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                        // color: Colors.amber,
                                        width: width * 0.7,
                                        child: VoiceMessage(
                                          meBgColor: Colors.blue,
                                          audioSrc:
                                              '${myController.userChildAlbumContent.value.userChildAlbumContent?.data[indexdata].url}',
                                          played:
                                              false, // To show played badge or not.
                                          me: true, // Set message side.
                                          onPlay:
                                              () {}, // Do something when voice played.
                                          player: AudioPlayer(),
                                        )),
                                    Wrap(
                                      children: [
                                        Container(
                                          alignment: Alignment.centerLeft,
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 5, vertical: 5),
                                          child: Text(
                                              "${myController.userChildAlbumContent.value.userChildAlbumContent?.data[indexdata].description.toString()}",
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
                                )
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Visibility(
                                      visible: (myController
                                                  .userChildAlbumContent
                                                  .value
                                                  .userChildAlbumContent
                                                  ?.data[indexdata]
                                                  .url !=
                                              null)
                                          ? true
                                          : false,
                                      child: GestureDetector(
                                        onTap: () {
                                          Get.toNamed(
                                              "/JournalPreviewAlbumImageAndVideo",
                                              arguments: myController
                                                  .userChildAlbumContent
                                                  .value
                                                  .userChildAlbumContent
                                                  ?.data[indexdata]
                                                  .url
                                                  .toString());
                                        },
                                        child: SizedBox(
                                          height: height * 0.3,
                                          width: width * 0.7,
                                          child: getImages(myController
                                              .userChildAlbumContent
                                              .value
                                              .userChildAlbumContent
                                              ?.data[indexdata]
                                              .url),
                                        ),
                                      ),
                                    ),
                                    Wrap(
                                      children: [
                                        Container(
                                          alignment: Alignment.centerLeft,
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 5, vertical: 5),
                                          child: Text(
                                              "${myController.userChildAlbumContent.value.userChildAlbumContent?.data[indexdata].description.toString()}",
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
                                );
                      // Text("${userchildAlbum?.data[index].contentsDetail?[indexdata].url.toString()}"),
                    });
              }),
              SizedBox(
                height: 70,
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
          actions: [
            Visibility(
              visible: myController.userChildAlbumContent.value
                          .userChildAlbumContent?.data.first.editDeleteOption ==
                      true
                  ? true
                  : false,
              child: IconButton(
                splashRadius: 22,
                constraints: const BoxConstraints(maxWidth: 40),
                onPressed: () {
                  Get.toNamed("/EditJournal", parameters: {
                    "albumDate": "${Get.parameters['albumDate'].toString()}",
                    "albumID": "${Get.parameters['albumID'].toString()}",
                    "childTillNowDate":
                        "${Get.parameters['childTillNowDate'].toString()}",
                    "description":
                        "${Get.parameters['description'].toString()}",
                    "isLiked": Get.parameters['isLiked'].toString(),
                    "likeCounts": Get.parameters['likeCounts'].toString(),
                    "commentCount": Get.parameters['commentCount'].toString(),
                  });
                },
                alignment: Alignment.centerLeft,
                visualDensity: VisualDensity.comfortable,
                icon: Icon(Icons.edit_note_outlined),
              ),
            ),
          ],
          iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
          title: Text("Journal",
              style: TextStyle(
                  color: Color(0xFF6790D3),
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                  fontSize: 18)),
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
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SizedBox(
                          height: height * 0.05,
                          //color: Colors.blue,
                          child: LikeButton(
                            onTap: ((isLiked) {
                              return onLikeButtonTapped(
                                  (Get.parameters['isLiked'].toString() ==
                                          "true")
                                      ? true
                                      : false,
                                  Get.parameters['albumID'].toString());
                            }),
                            isLiked:
                                (Get.parameters['isLiked'].toString() == "true")
                                    ? true
                                    : false,
                            likeCount: int.parse(
                                Get.parameters['likeCounts'].toString()),
                          )),
                      SizedBox(
                          height: height * 0.05,
                          //color: Colors.yellow,
                          child: Stack(
                            alignment: Alignment.centerRight,
                            children: [
                              IconButton(
                                  onPressed: () {
                                    Overlay.of(context)!.insert(loader!);
                                    getUSerTimelineAlbumsComments(
                                        myController
                                            .userChildAlbumContent
                                            .value
                                            .userChildAlbumContent
                                            ?.data
                                            .first
                                            .albumId,
                                        myController
                                            .userChildAlbumContent
                                            .value
                                            .userChildAlbumContent
                                            ?.data
                                            .first
                                            .childId);
                                  },
                                  icon: Image(
                                    image: const AssetImage(
                                        "assets/images/Comment.png"),
                                    alignment: Alignment.center,
                                    height: height * 0.03,
                                  ),
                                  padding: const EdgeInsets.all(0)),
                              Padding(
                                padding: const EdgeInsets.only(left: 42),
                                child: Text(
                                    Get.parameters['commentCount'].toString(),
                                    style: TextStyle(
                                        color: Color(0xFF818181),
                                        fontFamily: "Montserrat",
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12)),
                              )
                            ],
                          )),
                      Visibility(
                        visible: myController.userChildAlbumContent.value
                                    .userChildAlbumContent?.data.first ==
                                true
                            ? true
                            : false,
                        child: SizedBox(
                            height: height * 0.05,
                            // color: Colors.blueAccent,
                            child: IconButton(
                                onPressed: () {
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
                                                    albumDelete(
                                                        myController
                                                            .userChildAlbumContent
                                                            .value
                                                            .userChildAlbumContent
                                                            ?.data
                                                            .first
                                                            .albumId,
                                                        myController
                                                            .userChildAlbumContent
                                                            .value
                                                            .userChildAlbumContent
                                                            ?.data
                                                            .first
                                                            .childId);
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
                                              child: FittedBox(
                                                child: Text(
                                                  "Are you sure want to delete?",
                                                  style: TextStyle(
                                                      color: Color(0xFF6790D3),
                                                      fontFamily: "Montserrat",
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
                                  image: AssetImage("assets/images/delete.png"),
                                  alignment: Alignment.center,
                                  height: height * 0.03,
                                ),
                                padding: EdgeInsets.all(0))),
                      ),
                    ],
                  ));
            }));
  }

  void scheduleRebuild() => setState(() {});
}




/*
Add an update button to allow users to continue editing.
In addition, I uploaded a picture of a child in the letter,
 but it turned into a picture of a dog after the save draft;
  then I tried to create a letter 2 times and use it to upload other pictures,
   in a total of 3 tests, 2 ended up showing as This dog photo,
    I suspect is a code error.

Add delete key to allow users to delete records

*/