import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:chip_list/chip_list.dart';
import 'package:comment_box/comment/comment.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/TimelineUser/AlbumImages/UserChildAlbumContent.dart';
import 'package:jiffy/jiffy.dart';
import 'package:like_button/like_button.dart';
import 'package:network_to_file_image/network_to_file_image.dart';
import 'package:path_provider/path_provider.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:photo_view/photo_view.dart';
import 'package:share_plus/share_plus.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';
import '../../../Api_Repository/ApiRepository.dart';
import '../../../Constant/ConstantDetail.dart';
import '../../../Constant/LoaderClass.dart';
import '../../../Constant/flutter_datetime_picker/flutter_datetime_picker.dart';
import '../../../Constant/flutter_datetime_picker/src/i18n_model.dart';
import '../../../StateManagement/MyController.dart';
import '../../UserTimeline.dart';
import '../../uploadAlbum/AccessVisiblity.dart';

class TimelineAlbumParticularImage extends StatefulWidget {
  const TimelineAlbumParticularImage({Key? key}) : super(key: key);

  @override
  State<TimelineAlbumParticularImage> createState() =>
      _TimelineAlbumParticularImageState();
}

class _TimelineAlbumParticularImageState
    extends State<TimelineAlbumParticularImage> {
  final formKeydata = GlobalKey<FormState>();
  OverlayEntry? loader;
  FlickManager? flickManager;
  MyController controller = Get.put(MyController());
  VideoPlayerController? videoPlayerController;
  final TextEditingController commentControllers = TextEditingController();
  TextEditingController storyOfDay = TextEditingController();
  String fileUrl = "";
  bool? isliked;
  int? islikedCount, commentCount;
  bool? editOption;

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
  File fileFromDocsDir(String filename) {
    // log("filename $filename  and appDocsDir!.path ${appDocsDir!.path}");
    String pathName = path.join(
        appDocsDir!.path, filename.toString().split("/").last.toString());
    return File(pathName);
  }

  NetworkToFileImage getImages(var url) {
    return NetworkToFileImage(
      url: "${url}",
      file: fileFromDocsDir("${url.toString()}"),
      debug: true,
    );
  }

  Widget getVideo(var url) {
    flickManager = FlickManager(
      videoPlayerController: VideoPlayerController.network('$url',
          videoPlayerOptions: VideoPlayerOptions(
              mixWithOthers: true, allowBackgroundPlayback: false)),
      autoPlay: true,
    );

    if (flickManager == null) {
      return Text("data");
    } else {
      return FlickVideoPlayer(
        flickVideoWithControls: FlickVideoWithControls(
          controls: FlickPortraitControls(
            progressBarSettings:
                FlickProgressBarSettings(playedColor: Colors.blue),
          ),
          videoFit: BoxFit.contain,
        ),
        flickManager: flickManager!,
      );
      ;
    }
  }

  void albumParticularLike(contentID) {
    ApiRepository().addAlbumParticulaLike(
        {"content_id": contentID.toString()}).then((value) {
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

  Future<bool> onLikeButtonTapped(bool isLiked, contentId) async {
    albumParticularLike(contentId);

    /// send your request here
    // final bool success= await sendRequest();

    /// if failed, you can do nothing
    // return success? !isLiked:isLiked;

    return !isLiked;
  }

  void albumParticularAddToFav(album_id, contentID) {
    print(contentID.toString());
    ApiRepository().addAlbumPArticularToFav({
      "album_id": "${album_id}",
      "action": "1",
      "content_id": ['${contentID}']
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
            controller.updateaddToFav(true);
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void albumParticularRemoveToFav(album_id, contentID) {
    print(contentID.toString());
    ApiRepository().addAlbumPArticularRemoveToFav({
      "album_id": "${album_id}",
      "action": "1",
      "content_id": ['${contentID}']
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
            controller.updateaddToFav(false);
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void albumParticularVisiblityChange(albumId, visiblity, contentId) {
    print(contentId.toString());
    ApiRepository().addAlbumChangePArticularVisiblity({
      "album_id": albumId.toString(),
      "visible": visiblity.toString(),
      "content_id": ['${contentId.toString()}']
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

  void albumParticularContentDelete(contentID) {
    ApiRepository().albumContentDelete(contentID).then((value) {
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

  void albumParticularContentChangeDate(content_id, album_id, date) {
    ApiRepository().albumParticularContentChangeDate({
      "album_id": album_id.toString(),
      "date": date.toString(),
      "content_id": ['${content_id.toString()}']
    }).then((value) {
      if (value != null) {
        log(value.toString());
        var jsonData = jsonDecode(value.body);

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

  void updateContent(var relation, var content_id, var loader) {
    ApiRepository().updateContentDescription({
      "description": storyOfDay.text.toString().trim(),
      "content_id": [content_id]
    }).then((value) {
      if (value != null) {
        log(value.body.toString());
        var jsonData = jsonDecode(value.body);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            //  Constant.showSnackbar(msg: jsonData['message']);
            //getRelations();
            // Loader.hideLoader(loader);
          } else {
            // Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        // Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  Future<File> _downloadFile(String url, String filename, height, width) async {
    Get.defaultDialog(
        backgroundColor: Colors.transparent,
        title: "",
        content: Container(
          alignment: Alignment.center,
          height: height * 0.7,
          width: width * 0.9,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                LinearProgressIndicator(),
                SizedBox(
                  height: 10,
                ),
                Text("File is downloading",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.w400,
                        fontSize: 14)),
              ],
            ),
          ),
        ));

    http.Client client = new http.Client();
    var req = await client.get(Uri.parse(url));
    var bytes = req.bodyBytes;

    String dir = (await getExternalStorageDirectory())!.path;
    print(dir.toString());
    File file = new File('$dir/$filename');
    await file.writeAsBytes(bytes);

    return file;
  }

  Future<File> _downloadFiles(
      String url, String filename, height, width) async {
    http.Client client = new http.Client();
    var req = await client.get(Uri.parse(url));
    var bytes = req.bodyBytes;

    String dir = (await getExternalStorageDirectory())!.path;
    print(dir.toString());
    File file = new File('$dir/$filename');
    await file.writeAsBytes(bytes);

    return file;
  }

  Widget body(var url) {
    print("content details :${Get.arguments}");
    return Container(
        color: Colors.black,
        child: ListView(
          children: [
            (url.toString().endsWith("mp4"))
                ? Center(
                    child: Container(
                        alignment: Alignment.center,
                        color: Colors.transparent,
                        height: Get.size.height * 0.6,
                        width: Get.size.width,
                        child: getVideo(url)),
                  )
                : Center(
                    child: Container(
                      //color: Colors.red,
                      height: Get.size.height * 0.6,
                      width: Get.size.width,
                      child: PhotoView(
                        basePosition: Alignment.center,
                        customSize: Size(Get.size.width, Get.size.height * 0.5),
                        minScale: PhotoViewComputedScale.contained,
                        maxScale: PhotoViewComputedScale.contained,
                        imageProvider: getImages(url),
                      ),
                    ),
                  ),
            SizedBox(
              height: 30,
            ), //video_type

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Card(
                  margin: EdgeInsets.symmetric(vertical: 0, horizontal: 5),
                  color: Colors.transparent,
                  child: Text(
                      Get.arguments.video_type == null
                          ? ''
                          : Get.arguments.video_type.toString() == "birthday"
                              ? "Growth Record"
                              : "3 Months of Life",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Montserrat",
                        fontSize: 14,
                        letterSpacing: 0.5,
                      )),
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                      padding: EdgeInsets.all(0),
                      onPressed: () {
                        Get.defaultDialog(
                            title: "Story of the day",
                            titleStyle: const TextStyle(
                              color: Color(0xFF6790D3),
                              fontFamily: "Montserrat",
                              fontSize: 14,
                              letterSpacing: 0.5,
                            ),
                            content: TextField(
                                autofocus: false,
                                keyboardType: TextInputType.text,
                                inputFormatters: [
                                  FilteringTextInputFormatter.deny(RegExp(
                                      "[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]")),
                                ],

                                // obscureText: isPassword,
                                controller: storyOfDay,
                                maxLines: 4,
                                minLines: 1,
                                decoration: const InputDecoration(
                                    counter: Offstage(),
                                    border: InputBorder.none,
                                    fillColor: Color(0xfff3f3f4),
                                    filled: true)),
                            actions: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width,
                                //color: Colors.red,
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
                                                color: Color(0xFF818181)),
                                          )),
                                    ),
                                    Expanded(
                                      child: TextButton(
                                          onPressed: () {
                                            if (storyOfDay.text.isEmpty) {
                                              Constant.showSnackbar(
                                                  msg: "Please Enter Story");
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
                                              // Overlay.of(context)!
                                              //     .insert(loader!);
                                              updateContent(
                                                  storyOfDay.text.toString(),
                                                  Get.arguments.id.toString(),
                                                  loader);
                                              // setState(() {});
                                            }
                                          },
                                          child: const Text(
                                            "Done",
                                            style: TextStyle(
                                                color: Color(0xFF818181)),
                                          )),
                                    )
                                  ],
                                ),
                              )
                            ]);
                      },
                      icon: Icon(
                        Icons.edit_note_sharp,
                        color: Colors.white,
                        size: 25,
                      )),
                ),
                Card(
                  margin: EdgeInsets.symmetric(vertical: 0, horizontal: 5),
                  color: Colors.transparent,
                  child: Text(
                      storyOfDay.text.isEmpty
                          ? "Write story of the day"
                          : storyOfDay.text.toString(),
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Montserrat",
                        fontSize: 14,
                        letterSpacing: 0.5,
                      )),
                ),
              ],
            ),
            SizedBox(
              height: 5,
            ),
            Row(
              children: [
                SizedBox(
                    height: 30,
                    //color: Colors.blue,
                    child: LikeButton(
                      // isLiked: controller
                      //     .albumDetail
                      //     .value
                      //     .albumDetail?[
                      //         index]
                      //     .isLike,
                      onTap: ((isLiked) {
                        return onLikeButtonTapped(isLiked, Get.arguments.id);
                      }),
                      isLiked: isliked,
                      likeCount: int.parse(islikedCount.toString()),
                    )),
                SizedBox(
                    height: 30,

                    //color: C  olors.yellow,
                    child: Stack(
                        alignment: editOption == false
                            ? Alignment.center
                            : Alignment.centerRight,
                        children: [
                          IconButton(
                              onPressed: () {
                                // Overlay.of(context)!
                                //     .insert(loader!);
                                // getUSerTimelineAlbumsComments(controller
                                //     .albumDetail
                                //     .value
                                //     .albumDetail?[index]
                                //     .id);
                                Get.toNamed("/AlbumParticularComments",
                                    arguments: Get.arguments,
                                    parameters: {
                                      "albumDate":
                                          "${Get.parameters['albumDate']}",
                                      "albumID": "${Get.parameters['albumID']}",
                                      "description":
                                          "${Get.parameters['description'].toString() == "null" ? "" : Get.parameters['description'].toString()}",
                                      "childTillNowDate":
                                          "${Get.parameters['childTillNowDate'].toString()}",
                                    });
                                //print(Get.arguments.toString());
                                // Get.toNamed("/AlbumParticularComments");
                              },
                              icon: Image(
                                image: const AssetImage(
                                    "assets/images/Comment.png"),
                                alignment: Alignment.center,
                                height: 22,
                              ),
                              padding: const EdgeInsets.all(0)),
                          Padding(
                            padding: const EdgeInsets.only(left: 36),
                            child: Text(commentCount.toString(),
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                    color: Color(0xFF818181),
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12)),
                          )
                        ])),
              ],
            ),
            SizedBox(
              height: 60,
            ),
          ],
        ));
  }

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

  getVideoInitialize() async {
    await videoPlayerController?.initialize();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    videoPlayerController?.dispose();
    flickManager?.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fileUrl = Get.arguments.url.toString();
    isliked = Get.arguments.isLike;
    islikedCount = Get.arguments.like;
    editOption = Get.arguments.editDeleteOption;
    commentCount = Get.arguments.commentCount;
    storyOfDay.text = Get.parameters['description'].toString();
    controller.updateisVisibleOption(false);

    controller.updateuserChildAlbumvisiblitySelectedParticularAlbum(
        Get.arguments.visible.toString());
    print(Get.arguments.toString());
    getVideoInitialize();
  }

  Future<void> _launchInBrowser(url) async {
    print(url.toString());
    if (!await launchUrl(
      Uri.parse(url.toString()),
      mode: LaunchMode.externalApplication,
    )) {
      Constant.showSnackbar(msg: 'Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context);
    return Scaffold(
        extendBodyBehindAppBar: true,
        resizeToAvoidBottomInset: false,
        // backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          actions: [
            // IconButton(
            //   splashRadius: 22,
            //   constraints: const BoxConstraints(maxWidth: 40),
            //   onPressed: () {},
            //   alignment: Alignment.centerLeft,
            //   visualDensity: VisualDensity.comfortable,
            //   icon: const Image(
            //     image: AssetImage("assets/images/Menu.png"),
            //     color: Colors.white,
            //   ),
            // ),
            Obx(() {
              return Visibility(
                visible: controller.isVisibleOption.value.visibleOption == false
                    ? true
                    : false,
                child: TextButton(
                    onPressed: () {
                      controller.updateisVisibleOption(true);
                    },
                    child: Text("Select",
                        style: TextStyle(
                            color: Colors.white,
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                            fontSize: 16))),
              );
            }),
            Obx(() {
              return Visibility(
                visible: controller.isVisibleOption.value.visibleOption == true
                    ? true
                    : false,
                child: TextButton(
                    onPressed: () {
                      controller.updateisVisibleOption(false);
                    },
                    child: Text("Unselect",
                        style: TextStyle(
                            color: Colors.white,
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                            fontSize: 16))),
              );
            })
          ],
          iconTheme: const IconThemeData(color: Colors.white),
          title: Text("${Get.parameters['childTillNowDate']}",
              style: TextStyle(
                  color: Colors.white,
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                  fontSize: 14)),
        ),
        body: body(fileUrl),
        bottomSheet: Obx(() {
          return Visibility(
              visible: controller.isVisibleOption.value.visibleOption == true
                  ? true
                  : false,
              child: BottomSheet(
                  onClosing: () {},
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20))),
                  builder: (cnt) {
                    return Container(
                      decoration: const BoxDecoration(
                          // color: Colors.red,
                          // boxShadow: [
                          //   BoxShadow(
                          //       blurRadius: 5,
                          //       color: Colors.grey.shade300,
                          //       blurStyle: BlurStyle.outer,
                          //       spreadRadius: 0)
                          // ],
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20))),
                      height: height * 0.08,
                      width: width,
                      child: Row(
                        children: [
                          // Expanded(
                          //   child: SizedBox(
                          //       height: height * 0.05,
                          //       //color: Colors.yellow,
                          //       child: IconButton(
                          //           onPressed: () {
                          //             Get.back();
                          //             Get.bottomSheet(BottomSheet(
                          //                 backgroundColor: Colors.transparent,
                          //                 onClosing: () {},
                          //                 builder: (cnt) {
                          //                   return Container(
                          //                     //color: Colors.red,
                          //                     height: height * 0.6,
                          //                     width: width,
                          //                     decoration: BoxDecoration(
                          //                         color: Colors.white,
                          //                         boxShadow: [
                          //                           BoxShadow(
                          //                               blurRadius: 2,
                          //                               color:
                          //                                   Colors.grey.shade300,
                          //                               blurStyle:
                          //                                   BlurStyle.outer,
                          //                               spreadRadius: 0)
                          //                         ],
                          //                         borderRadius:
                          //                             const BorderRadius.only(
                          //                                 topLeft:
                          //                                     Radius.circular(20),
                          //                                 topRight:
                          //                                     Radius.circular(
                          //                                         20))),
                          //                     child: CommentBox(
                          //                       userImage:
                          //                           "https://lh3.googleusercontent.com/a-/AOh14GjRHcaendrf6gU5fPIVd8GIl1OgblrMMvGUoCBj4g=s400",
                          //                       labelText: 'Write a comment...',
                          //                       withBorder: false,
                          //                       errorText:
                          //                           'Comment cannot be blank',
                          //                       sendButtonMethod: () {
                          //                         if (formKeydata.currentState!
                          //                             .validate()) {
                          //                           print(
                          //                               commentControllers.text);
                          //                           setState(() {
                          //                             var value = {
                          //                               'name': 'Aman',
                          //                               'pic':
                          //                                   'https://lh3.googleusercontent.com/a-/AOh14GjRHcaendrf6gU5fPIVd8GIl1OgblrMMvGUoCBj4g=s400',
                          //                               'message':
                          //                                   commentControllers
                          //                                       .text
                          //                             };
                          //                             filedata.insert(0, value);
                          //                           });
                          //                           commentControllers.clear();
                          //                           FocusScope.of(context)
                          //                               .unfocus();
                          //                         } else {
                          //                           print("Not validated");
                          //                         }
                          //                       },
                          //                       formKey: formKeydata,
                          //                       commentController:
                          //                           commentControllers,
                          //                       // backgroundColor: Colors.black,
                          //                       textColor:
                          //                           const Color(0xFF33568F),
                          //                       sendWidget: const Icon(Icons.send,
                          //                           size: 30,
                          //                           color: Color(0xFF8AB6FF)),
                          //                       child: commentChild(filedata),
                          //                     ),
                          //                   );
                          //                 }));
                          //             //Get.toNamed("/AllUserAlbum");
                          //           },
                          //           icon: Image(
                          //             image: const AssetImage(
                          //                 "assets/images/Comment.png"),
                          //             alignment: Alignment.center,
                          //             height: height * 0.03,
                          //           ),
                          //           padding: const EdgeInsets.all(0))),
                          // ),

                          Expanded(
                            child: SizedBox(
                                height: height * 0.05,
                                //color: Colors.deepPurple,
                                child: IconButton(
                                    onPressed: () {
                                      _downloadFiles(
                                              Get.arguments.url.toString(),
                                              Get.arguments.url
                                                  .toString()
                                                  .split("/")
                                                  .last
                                                  .toString(),
                                              height,
                                              width)
                                          .then((value) {
                                        Share.shareFiles(
                                            [value.path.toString()]);
                                      });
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
                                //color: Colors.amber,
                                alignment: Alignment.center,
                                child: Obx(() {
                                  return (controller.addToFav.value.addToFav ==
                                          false)
                                      ? IconButton(
                                          onPressed: () {
                                            Overlay.of(context)!
                                                .insert(loader!);
                                            // print(Get.arguments.id);
                                            albumParticularAddToFav(
                                                Get.arguments.albumId,
                                                Get.arguments.id);
                                          },
                                          icon: Image(
                                            image: const AssetImage(
                                                "assets/images/favInActive.png"),
                                            alignment: Alignment.center,
                                            height: height * 0.03,
                                          ),
                                          padding: const EdgeInsets.all(0))
                                      : IconButton(
                                          onPressed: () {
                                            Overlay.of(context)!
                                                .insert(loader!);
                                            // print(Get.arguments.id);
                                            albumParticularRemoveToFav(
                                                Get.arguments.albumId,
                                                Get.arguments.id);

                                            // print(Get.arguments.albumId);
                                            // Get.defaultDialog(
                                            //     //barrierDismissible: false,
                                            //     title: "",
                                            //     contentPadding: const EdgeInsets.all(0),
                                            //     content: SizedBox(
                                            //       //color: Colors.red,
                                            //       height: height * 0.2,
                                            //       width: width,
                                            //       child: SingleChildScrollView(
                                            //         physics: const ScrollPhysics(),
                                            //         child: SizedBox(
                                            //             width: width,
                                            //             //color: Colors.amber,
                                            //             child: ChipList(
                                            //               extraOnToggle: (v) {
                                            //                 Get.back();
                                            //               },
                                            //               axis: Axis.horizontal,

                                            //               shouldWrap: true,
                                            //               listOfChipNames: options,
                                            //               activeBgColorList: const [
                                            //                 Colors.green
                                            //               ],
                                            //               inactiveBgColorList: [
                                            //                 Colors.grey.shade50
                                            //               ],
                                            //               // activeTextColorList: [],
                                            //               // inactiveTextColorList: [],
                                            //               // activeBorderColorList: [],
                                            //               inactiveBorderColorList: [
                                            //                 Colors.grey.shade200
                                            //               ],
                                            //               listOfChipIndicesCurrentlySeclected: const [
                                            //                 0
                                            //               ],
                                            //             )),
                                            //       ),
                                            //     ));
                                          },
                                          icon: Image(
                                            image: const AssetImage(
                                                "assets/images/FavActive.png"),
                                            alignment: Alignment.center,
                                            height: height * 0.03,
                                          ),
                                          padding: const EdgeInsets.all(0));
                                })),
                          ),
                          Visibility(
                            visible: Get.arguments.editDeleteOption == true
                                ? true
                                : false,
                            child: Expanded(
                              child: Container(
                                  height: height * 0.05,
                                  // color: Colors.green,
                                  child: IconButton(
                                      onPressed: () {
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
                                                      itemCount: visiblityAccess
                                                          .length,
                                                      itemBuilder:
                                                          (cnt, index) {
                                                        return Obx(() {
                                                          return RadioListTile(
                                                            contentPadding:
                                                                EdgeInsets.zero,
                                                            isThreeLine: false,
                                                            visualDensity:
                                                                VisualDensity
                                                                    .comfortable,
                                                            groupValue: controller
                                                                .visiblitySelectedParticularAlbum
                                                                .value
                                                                .visiblitySelectedParticularAlbum
                                                                .toString(),
                                                            subtitle: Text(
                                                                visiblityAccess[
                                                                        index]
                                                                    .description
                                                                    .toString(),
                                                                style:
                                                                    TextStyle(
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
                                                                style:
                                                                    TextStyle(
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
                                                              Get.back();

                                                              controller
                                                                  .updateuserChildAlbumvisiblitySelectedParticularAlbum(
                                                                      value);
                                                              print(controller
                                                                  .visiblitySelectedParticularAlbum
                                                                  .value
                                                                  .visiblitySelectedParticularAlbum
                                                                  .toString()
                                                                  .toString());
                                                              Overlay.of(
                                                                      context)!
                                                                  .insert(
                                                                      loader!);
                                                              albumParticularVisiblityChange(
                                                                  Get.arguments
                                                                      .albumId,
                                                                  controller
                                                                      .visiblitySelectedParticularAlbum
                                                                      .value
                                                                      .visiblitySelectedParticularAlbum
                                                                      .toString(),
                                                                  Get.arguments
                                                                      .id);

                                                              //print(selectAnswers.toString());
                                                            },
                                                          );
                                                          ;
                                                        });
                                                      }));
                                            })).then((value) {
                                          print(value);
                                        });
                                      },
                                      icon: Image(
                                        image: AssetImage(
                                            "assets/images/Hide.png"),
                                        alignment: Alignment.center,
                                        height: height * 0.03,
                                      ),
                                      padding: EdgeInsets.all(0))),
                            ),
                          ),
                          Visibility(
                            visible: Get.arguments.editDeleteOption == true
                                ? true
                                : false,
                            child: Expanded(
                              child: Container(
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
                                                      MainAxisAlignment
                                                          .spaceEvenly,
                                                  children: [
                                                    FlatButton(
                                                        onPressed: () {
                                                          Get.back();
                                                          Overlay.of(context)!
                                                              .insert(loader!);
                                                          albumParticularContentDelete(
                                                              Get.arguments.id);
                                                        },
                                                        child: Text(
                                                          "YES",
                                                          style: TextStyle(
                                                              color: Color(
                                                                  0xFF818181),
                                                              fontFamily:
                                                                  "Montserrat",
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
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
                                                                  FontWeight
                                                                      .w600,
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
                                                    MainAxisAlignment
                                                        .spaceEvenly,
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
                                                            color: Color(
                                                                0xFF6790D3),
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
                          ),
                          Visibility(
                            visible: Get.arguments.editDeleteOption == true
                                ? true
                                : false,
                            child: Expanded(
                              child: Container(
                                  height: height * 0.05,
                                  // color: Colors.green,
                                  child: IconButton(
                                      onPressed: () async {
                                        String selectDate = "";
                                        String year = "", month = "", day = "";

                                        controller.updateisChildOldest("");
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

                                          controller.updateisChildOldest(
                                              "${year.toString().isNotEmpty ? '${year.toString()}Y' : ''} ${(DateTime.now().month - date.month).isNegative ? "" : (DateTime.now().month - date.month) == 0 ? '' : '${(DateTime.now().month - date.month)}M'} ${(DateTime.now().day - date.day).isNegative ? "" : (DateTime.now().day - date.day) == 0 ? '' : '${(DateTime.now().day - date.day)}Ds'} ");

                                          print(controller
                                              .isChildOldest.value.isChildOldest
                                              ?.trim()
                                              .isEmpty);
                                        }, onConfirm: (date) {
                                          selectDate =
                                              "${date.year}-${date.month}-${date.day}";

                                          print(selectDate.toString());
                                          Overlay.of(context)!.insert(loader!);
                                          albumParticularContentChangeDate(
                                              Get.arguments.id,
                                              Get.arguments.albumId,
                                              selectDate.toString());
                                          print('confirm $date');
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
                          ),
                          Visibility(
                            visible: Get.arguments.editDeleteOption == true
                                ? true
                                : false,
                            child: Expanded(
                              child: Container(
                                  height: height * 0.05,
                                  // color: Colors.blueAccent,
                                  child: IconButton(
                                      onPressed: () {
                                        var contentID = Get.arguments.id;
                                        var childID = Get.arguments.childId;
                                        controller.updateselectByEmail(0);
                                        print(
                                          Get.arguments.childId,
                                        );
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
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      letterSpacing: 0.5,
                                                    ),
                                                  ),
                                                  trailing: Obx(() {
                                                    return Radio(
                                                        value: 1,
                                                        groupValue: controller
                                                            .selectByEmail
                                                            .value
                                                            .selectByEmail,
                                                        onChanged: (v) {
                                                          controller
                                                              .updateselectByEmail(
                                                                  v);
                                                          // Get.toNamed("/MoveCopyContent",
                                                          //         parameters: {"Move": "Move"})
                                                          //     ?.then((value) => Get.back());
                                                          Get.toNamed(
                                                              "/MoveCopyContent",
                                                              arguments:
                                                                  Get.arguments,
                                                              parameters: {
                                                                "childID": childID
                                                                    .toString(),
                                                                "content_id":
                                                                    contentID
                                                                        .toString(),
                                                                "action": "0",
                                                                "albumDate":
                                                                    "${Get.parameters['albumDate']}",
                                                                "albumID":
                                                                    "${Get.parameters['albumID']}",
                                                                "description":
                                                                    "${Get.parameters['description'].toString() == "null" ? "" : Get.parameters['description'].toString()}",
                                                                "childTillNowDate":
                                                                    "${Get.parameters['childTillNowDate'].toString()}",
                                                              })?.then(
                                                              (value) =>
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
                                                        fontFamily:
                                                            "Montserrat",
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        letterSpacing: 0.5,
                                                      )),
                                                  trailing: Obx(() {
                                                    return Radio(
                                                        value: 2,
                                                        groupValue: controller
                                                            .selectByEmail
                                                            .value
                                                            .selectByEmail,
                                                        onChanged: (v) {
                                                          controller
                                                              .updateselectByEmail(
                                                                  v);
                                                          Get.toNamed(
                                                              "/MoveCopyContent",
                                                              arguments:
                                                                  Get.arguments,
                                                              parameters: {
                                                                "childID": childID
                                                                    .toString(),
                                                                "content_id":
                                                                    contentID
                                                                        .toString(),
                                                                "action": "1",
                                                                "albumDate":
                                                                    "${Get.parameters['albumDate']}",
                                                                "albumID":
                                                                    "${Get.parameters['albumID']}",
                                                                "description":
                                                                    "${Get.parameters['description'].toString() == "null" ? "" : Get.parameters['description'].toString()}",
                                                                "childTillNowDate":
                                                                    "${Get.parameters['childTillNowDate'].toString()}",
                                                              })?.then(
                                                              (value) =>
                                                                  Get.back());
                                                          // print(countryCode.toString());
                                                          // Get.toNamed("/ForgotPasswprd",
                                                          //     parameters: {
                                                          //       "Phone": "Phone",
                                                          //     })?.then((value) => Get.back());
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
                          ),
                          Expanded(
                            child: Container(
                                height: height * 0.05,
                                // color: Colors.blueAccent,
                                child: IconButton(
                                    onPressed: () {
// Overlay.of(context)!.insert(loader!);
                                      Get.bottomSheet(BottomSheet(
                                        enableDrag: false,
                                        onClosing: () {},
                                        builder: (cnt) {
                                          return Container(
                                            color: Colors.white,
                                            width: width,
                                            height: height * 0.1,
                                            child: Column(
                                              children: [
                                                ListTile(
                                                  title: const Text(
                                                    "Download images/videos",
                                                    style: TextStyle(
                                                      fontFamily: "Montserrat",
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      letterSpacing: 0.5,
                                                    ),
                                                  ),
                                                  trailing: IconButton(
                                                    onPressed: () {
                                                      Get.back();

                                                      _downloadFile(
                                                              Get.arguments.url,
                                                              Get.arguments.url
                                                                  .split("/")
                                                                  .last
                                                                  .toString(),
                                                              height,
                                                              width)
                                                          .then((value) {
                                                        Get.back();
                                                        Get.defaultDialog(
                                                            backgroundColor:
                                                                Colors
                                                                    .transparent,
                                                            title: "",
                                                            content: Container(
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              height:
                                                                  height * 0.7,
                                                              width:
                                                                  width * 0.9,
                                                              child: Container(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                        horizontal:
                                                                            10),
                                                                child: Column(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Text(
                                                                        "File Downloaded Successfully",
                                                                        textAlign:
                                                                            TextAlign
                                                                                .center,
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .white,
                                                                            fontFamily:
                                                                                "Montserrat",
                                                                            fontWeight:
                                                                                FontWeight.w400,
                                                                            fontSize: 14)),
                                                                    SizedBox(
                                                                      height:
                                                                          10,
                                                                    ),
                                                                    Text(
                                                                        "${value.path}",
                                                                        textAlign:
                                                                            TextAlign
                                                                                .center,
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .white,
                                                                            fontFamily:
                                                                                "Montserrat",
                                                                            fontWeight:
                                                                                FontWeight.w400,
                                                                            fontSize: 14)),
                                                                    SizedBox(
                                                                      height:
                                                                          15,
                                                                    ),
                                                                    TextButton(
                                                                        style: ButtonStyle(
                                                                            side: MaterialStateProperty.all(BorderSide(
                                                                                color: Colors
                                                                                    .white))),
                                                                        onPressed:
                                                                            () {
                                                                          Get.back();
                                                                        },
                                                                        child: Text(
                                                                            "Done",
                                                                            style: TextStyle(
                                                                                color: Colors.white,
                                                                                fontFamily: "Montserrat",
                                                                                fontWeight: FontWeight.w400,
                                                                                fontSize: 14)))
                                                                  ],
                                                                ),
                                                              ),
                                                            ));
                                                      });
                                                    },
                                                    icon: Icon(
                                                        Icons.download_outlined,
                                                        color:
                                                            Color(0xFF6790D3)),
                                                  ),
                                                ),
                                                // ListTile(
                                                //   title: const Text(
                                                //     "Download the hash link file ",
                                                //     style: TextStyle(
                                                //       fontFamily: "Montserrat",
                                                //       fontWeight: FontWeight.w500,
                                                //       letterSpacing: 0.5,
                                                //     ),
                                                //   ),
                                                //   trailing: IconButton(
                                                //     onPressed: () {
                                                //       Get.back();
                                                //       _launchInBrowser(
                                                //           Get.arguments.ipfsUrl);
                                                //     },
                                                //     icon: Icon(
                                                //         Icons.download_outlined,
                                                //         color: Color(0xFF6790D3)),
                                                //   ),
                                                // ),
                                              ],
                                            ),
                                          );
                                        },
                                      ));

                                      // _downloadFile(
                                      //         Get.arguments.url,
                                      //         Get.arguments.url
                                      //             .split("/")
                                      //             .last
                                      //             .toString())
                                      //     .then((value) {
                                      //   print(value.absolute.toString());
                                      // });
                                      // print(Get.arguments.url);
                                      // print(Get.arguments.url
                                      //     .split("/")
                                      //     .last
                                      //     .toString());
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
                  }));
        }));
  }
}
