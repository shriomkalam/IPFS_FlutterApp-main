import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:chip_list/chip_list.dart';
import 'package:comment_box/comment/comment.dart';
import 'package:drag_select_grid_view/drag_select_grid_view.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:like_button/like_button.dart';
import 'package:network_to_file_image/network_to_file_image.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path/path.dart' as path;
import 'package:video_player/video_player.dart';
import '../../Api_Repository/ApiRepository.dart';
import '../../Constant/LoaderClass.dart';
import '../../Homepage/AllUserAlbumImages/SelectableItem.dart';
import '../AlbumImages/UserChildAlbumContent.dart';
import '../UserTimeline.dart';
import '../UsersChildAlbums/UserChildAlbum.dart';
import 'FavAlbumContent.dart';

class FavouriteAlbumsContent extends StatefulWidget {
  const FavouriteAlbumsContent({Key? key}) : super(key: key);

  @override
  State<FavouriteAlbumsContent> createState() => _FavouriteAlbumsContentState();
}

class _FavouriteAlbumsContentState extends State<FavouriteAlbumsContent> {
  final controller = DragSelectGridViewController();
  MyController myController = Get.put(MyController());
  final formKey = GlobalKey<FormState>();
  final TextEditingController commentController = TextEditingController();
  List? selectedImages;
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

  void getAlbumsContentById(ID) {
    print(
      "ID :- ${ID}",
    );
    ApiRepository().getUserFavAlbumByAlbumID(ID).then((value) {
      if (value != null) {
        Loader.hideLoader(loader!);
        myController.updateuserFavAlbumContent(null);
        var jsonData = jsonDecode(value);
        log(jsonData.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            UserFavAlbumContent userFavAlbumContent =
                UserFavAlbumContent.fromJson(jsonData);
            myController.updateuserFavAlbumContent(userFavAlbumContent);
          } else {}
        }
      } else {}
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
            log("My contentID data :  ${contentID.toString()}");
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
                  "albumID": Get.parameters['albumID'].toString(),
                  "description":
                      "${userChildAlbumContent?.description.toString() == "null" ? "" : userChildAlbumContent?.description.toString()}",
                  "childTillNowDate":
                      "${userChildAlbumContent?.oldBirthDate.toString()}",
                })?.then((value) =>
                getAlbumsContentById(Get.parameters['albumID'].toString()));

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
        "Content data ${myController.userFavAlbumContent.value.userFavAlbumContent?.userFavAlbumContentDetail.length.toString()}");
    description = Get.parameters['description'].toString();
    lengthAlbum = myController.userFavAlbumContent.value.userFavAlbumContent
        ?.userFavAlbumContentDetail.length;
    selectedImages = List.generate(
        myController.userFavAlbumContent.value.userFavAlbumContent
                ?.userFavAlbumContentDetail.length ??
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
    String pathName = path.join(appDocsDir!.path,  filename.toString().split("/").last.toString());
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
        child: Container(
          //color: Colors.red, myController.userChildAlbumContent.value.userChildAlbumContent?.data.length
          child: Column(
            children: [
              Obx(() {
                return GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: myController
                            .userFavAlbumContent
                            .value
                            .userFavAlbumContent
                            ?.userFavAlbumContentDetail
                            .length ??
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
                            print(myController
                                .userFavAlbumContent
                                .value
                                .userFavAlbumContent
                                ?.userFavAlbumContentDetail[indexdata]
                                .content_id);
                            Overlay.of(context)!.insert(loader!);

                            getUserChildAlbumContentById(
                                myController
                                    .userFavAlbumContent
                                    .value
                                    .userFavAlbumContent
                                    ?.userFavAlbumContentDetail[indexdata]
                                    .content_id,
                                loader);

                            // print(myController
                            //     .userFavAlbumContent
                            //     .value
                            //     .userFavAlbumContent
                            //     ?.userFavAlbumContentDetail[indexdata]
                            //     .content_id);
                          },
                          onLongPress: () {
                            selectedImages?[indexdata] = myController
                                .userFavAlbumContent
                                .value
                                .userFavAlbumContent
                                ?.userFavAlbumContentDetail[indexdata];
                            //  print(selectedImages?.toList().toString());

                            // print(selectedImages?[indexdata].id ==
                            //     Get.arguments[indexdata].id);
                            // print(selectedImages?.toList().toString());
                            var result = selectedImages
                                ?.takeWhile((value) => value != "");
                            totalSelectedImages?.clear();
                            print(result?.toList());
                            result?.forEach((selected) {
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
                              ? selectedImages![indexdata] != ""
                                  ? GestureDetector(
                                      onLongPress: () {
                                        totalSelectedImages?.remove(myController
                                                .userFavAlbumContent
                                                .value
                                                .userFavAlbumContent
                                                ?.userFavAlbumContentDetail[
                                            indexdata]);
                                        print(totalSelectedImages?.length);

                                        setState(() {
                                          selectedImages?[indexdata] = "";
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
                                                      child: (Get
                                                                  .arguments
                                                                  .data[
                                                                      indexdata]
                                                                  .contentType
                                                                  .toString() ==
                                                              "video")
                                                          ? getImages(Get
                                                              .arguments
                                                              .data[indexdata]
                                                              .thumb_url)
                                                          : getImages(Get
                                                              .arguments
                                                              .data[indexdata]
                                                              .url
                                                              .toString())),
                                                  Container(
                                                    alignment: Alignment.center,
                                                    child: CircleAvatar(
                                                        backgroundColor:
                                                            Colors.green,
                                                        radius: 15,
                                                        child:
                                                            Icon(Icons.done)),
                                                  )
                                                ],
                                              ))),
                                    )
                                  : (myController
                                              .userFavAlbumContent
                                              .value
                                              .userFavAlbumContent
                                              ?.userFavAlbumContentDetail[
                                                  indexdata]
                                              .contentType
                                              .toString() ==
                                          "video")
                                      ? Container(
                                          child: Stack(
                                            fit: StackFit.expand,
                                            children: [
                                              getImages(myController
                                                  .userFavAlbumContent
                                                  .value
                                                  .userFavAlbumContent
                                                  ?.userFavAlbumContentDetail[
                                                      indexdata]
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
                                                                Radius.circular(
                                                                    10))),
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 5),
                                                    child: Text(
                                                        "${(double.parse(myController.userFavAlbumContent.value.userFavAlbumContent?.userFavAlbumContentDetail[indexdata].duration.toString() ?? "") / 60).toStringAsFixed(2)}",
                                                        style: TextStyle(
                                                            color: Colors.white,
                                                            fontFamily:
                                                                "Montserrat",
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            letterSpacing:
                                                                0.5)),
                                                  )
                                                ],
                                              ),
                                            ],
                                          ),
                                        )
                                      : getImages(myController
                                          .userFavAlbumContent
                                          .value
                                          .userFavAlbumContent
                                          ?.userFavAlbumContentDetail[indexdata]
                                          .url)
                              : Text(""));
                      // Text("${userchildAlbum?.data[index].contentsDetail?[indexdata].url.toString()}"),
                    });
              }),
              Obx(() {
                return Wrap(
                  children: [
                    Container(
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                      child: Visibility(
                        visible: myController
                                .userFavAlbumContent
                                .value
                                .userFavAlbumContent
                                ?.userFavAlbumContentDetail
                                .length !=
                            null,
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
                    ),
                  ],
                );
              }),
              Obx(() {
                return Visibility(
                  visible: myController
                          .userFavAlbumContent
                          .value
                          .userFavAlbumContent
                          ?.userFavAlbumContentDetail
                          .length ==
                      null,
                  child: Container(
                    //color: Colors.red,
                    height: height * 0.3,
                    width: width,
                    alignment: Alignment.center,
                    child: Text("Content Not Available",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF6790D3),
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1,
                        )),
                  ),
                );
              })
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
            IconButton(
              splashRadius: 22,
              constraints: const BoxConstraints(maxWidth: 40),
              onPressed: () {},
              alignment: Alignment.centerLeft,
              visualDensity: VisualDensity.comfortable,
              icon: const Image(image: AssetImage("assets/images/Menu.png")),
            ),
          ],
          iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
          title: Column(
            children: [
              Text("${Get.parameters['childTillNowDate'].toString()}",
                  style: TextStyle(
                      color: Colors.black,
                      fontFamily: "Montserrat",
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1,
                      fontSize: 14)),
              Text("${Get.parameters['albumDate'].toString()}",
                  style: TextStyle(
                      color: Color(0xFF818181),
                      fontFamily: "Montserrat",
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1,
                      fontSize: 12)),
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
                            child: SizedBox(
                              height: height * 0.05,
                              //color: Colors.blue,
                              child: const LikeButton(),
                            ),
                          ),
                          Expanded(
                            child: SizedBox(
                                height: height * 0.05,
                                //color: Colors.yellow,
                                child: IconButton(
                                    onPressed: () {
                                      Get.back();
                                      Get.bottomSheet(BottomSheet(
                                          backgroundColor: Colors.transparent,
                                          onClosing: () {},
                                          builder: (cnt) {
                                            return Container(
                                              //color: Colors.red,
                                              height: height * 0.6,
                                              width: width,
                                              decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  boxShadow: [
                                                    BoxShadow(
                                                        blurRadius: 2,
                                                        color: Colors
                                                            .grey.shade300,
                                                        blurStyle:
                                                            BlurStyle.outer,
                                                        spreadRadius: 0)
                                                  ],
                                                  borderRadius:
                                                      const BorderRadius.only(
                                                          topLeft:
                                                              Radius.circular(
                                                                  20),
                                                          topRight:
                                                              Radius.circular(
                                                                  20))),
                                              child: CommentBox(
                                                userImage:
                                                    "https://lh3.googleusercontent.com/a-/AOh14GjRHcaendrf6gU5fPIVd8GIl1OgblrMMvGUoCBj4g=s400",
                                                labelText: 'Write a comment...',
                                                withBorder: false,
                                                errorText:
                                                    'Comment cannot be blank',
                                                sendButtonMethod: () {
                                                  if (formKey.currentState!
                                                      .validate()) {
                                                    print(
                                                        commentController.text);
                                                    setState(() {
                                                      var value = {
                                                        'name': 'Aman',
                                                        'pic':
                                                            'https://lh3.googleusercontent.com/a-/AOh14GjRHcaendrf6gU5fPIVd8GIl1OgblrMMvGUoCBj4g=s400',
                                                        'message':
                                                            commentController
                                                                .text
                                                      };
                                                      filedata.insert(0, value);
                                                    });
                                                    commentController.clear();
                                                    FocusScope.of(context)
                                                        .unfocus();
                                                  } else {
                                                    print("Not validated");
                                                  }
                                                },
                                                formKey: formKey,
                                                commentController:
                                                    commentController,
                                                // backgroundColor: Colors.black,
                                                textColor:
                                                    const Color(0xFF33568F),
                                                sendWidget: const Icon(
                                                    Icons.send,
                                                    size: 30,
                                                    color: Color(0xFF8AB6FF)),
                                                child: commentChild(filedata),
                                              ),
                                            );
                                          }));
                                      //Get.toNamed("/AllUserAlbum");
                                    },
                                    icon: Image(
                                      image: const AssetImage(
                                          "assets/images/Comment.png"),
                                      alignment: Alignment.center,
                                      height: height * 0.03,
                                    ),
                                    padding: const EdgeInsets.all(0))),
                          ),
                          Expanded(
                            child: SizedBox(
                                height: height * 0.05,
                                //color: Colors.deepPurple,
                                child: IconButton(
                                    onPressed: () {
                                      Share.share(
                                          "https://pediatriccenterofroundrock.com/wp-content/uploads/2014/08/baby.jpg");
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
                                child: IconButton(
                                    onPressed: () {
                                      Get.defaultDialog(
                                          barrierDismissible: false,
                                          title: "",
                                          contentPadding:
                                              const EdgeInsets.all(0),
                                          content: SizedBox(
                                            //color: Colors.red,
                                            height: height * 0.2,
                                            width: width,
                                            child: SingleChildScrollView(
                                              physics: const ScrollPhysics(),
                                              child: SizedBox(
                                                  width: width,
                                                  //color: Colors.amber,
                                                  child: ChipList(
                                                    extraOnToggle: (v) {
                                                      Get.back();
                                                    },
                                                    axis: Axis.horizontal,

                                                    shouldWrap: true,
                                                    listOfChipNames: options,
                                                    activeBgColorList: const [
                                                      Colors.green
                                                    ],
                                                    inactiveBgColorList: [
                                                      Colors.grey.shade50
                                                    ],
                                                    // activeTextColorList: [],
                                                    // inactiveTextColorList: [],
                                                    // activeBorderColorList: [],
                                                    inactiveBorderColorList: [
                                                      Colors.grey.shade200
                                                    ],
                                                    listOfChipIndicesCurrentlySeclected: const [
                                                      0
                                                    ],
                                                  )),
                                            ),
                                          ));
                                    },
                                    icon: Image(
                                      image: const AssetImage(
                                          "assets/images/favInActive.png"),
                                      alignment: Alignment.center,
                                      height: height * 0.03,
                                    ),
                                    padding: const EdgeInsets.all(0))),
                          ),
                          Expanded(
                            child: Container(
                                height: height * 0.05,
                                // color: Colors.green,
                                child: IconButton(
                                    onPressed: () {},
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
                                    onPressed: () {},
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
                                    onPressed: () {},
                                    icon: Image(
                                      image: AssetImage(
                                          "assets/images/calendar.png"),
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
                                    onPressed: () {},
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
                                    onPressed: () {},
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
