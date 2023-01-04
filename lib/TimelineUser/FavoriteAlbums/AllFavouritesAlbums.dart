import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:chip_list/chip_list.dart';
import 'package:dart_ipify/dart_ipify.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_masonry_view/flutter_masonry_view.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:ipfs_family_album/TimelineUser/FavoriteAlbums/FavAlbumContent.dart';
import 'package:ipfs_family_album/TimelineUser/FavoriteAlbums/FavoriteAlbums.dart';
import 'package:ipfs_family_album/TimelineUser/uploadAlbum/AccessVisiblity.dart';
import 'package:like_button/like_button.dart';
import 'package:multi_image_layout/multi_image_layout.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:search_page/search_page.dart';
import 'package:share_plus/share_plus.dart';
import 'package:simple_speed_dial/simple_speed_dial.dart';
import 'package:video_player/video_player.dart';

import '../../../Constant/ConstantDetail.dart';

import 'package:network_to_file_image/network_to_file_image.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

import '../../Api_Repository/ApiRepository.dart';
import '../../Constant/ImageCollage/src/models/image.dart';
import '../../Constant/ImageCollage/src/models/image_source.dart';
import '../../Constant/ImageCollage/src/widgets/collaged_widget.dart';
import '../../Constant/LoaderClass.dart';
import '../AlbumImages/UserChildAlbumContent.dart';
import '../ChildrenProfile/ChildProfileDetail.dart';
import '../TimeCapsule/ChildLetters.dart';
import '../UserAlbumComments/UserAlbumComments.dart';
import '../UserChildrens/UserChildrens.dart';
import '../UserTimeline.dart';
import '../UsersChildAlbums/UserChildAlbum.dart';

class UserFavouriteAlbums extends StatefulWidget {
  const UserFavouriteAlbums({Key? key}) : super(key: key);

  @override
  State<UserFavouriteAlbums> createState() => _UserFavouriteAlbumsState();
}

class _UserFavouriteAlbumsState extends State<UserFavouriteAlbums> {
  UsersChildAlbums? userchildAlbum;
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  FlickManager? flickManager;
  OverlayEntry? loader;
  MyController controller = Get.put(MyController());
  VideoPlayerController? videoPlayerController;

  File fileFromDocsDir(String filename) {
    //log("filename $filename  and appDocsDir!.path ${appDocsDir!.path}");
    String pathName = path.join(
        appDocsDir!.path, filename.toString().split("/").last.toString());
    return File(pathName);
  }

  void getUSerFavouriteAlbums() {
    ApiRepository().getUserAllFavAlbums().then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            if (jsonData['data'].isNotEmpty == true) {
              print("response ${jsonData.toString()}");
              UsersFavouriteAlbums userFavAlbum =
                  UsersFavouriteAlbums.fromJson(jsonData);
              controller.updatefavouriteAlbumDetail(userFavAlbum);

              //log("response ${value.toString()}");
            } else {
              UsersFavouriteAlbums userFavAlbum =
                  UsersFavouriteAlbums.fromJson(jsonData);
              controller.updatefavouriteAlbumDetail(userFavAlbum);
            }

            Loader.hideLoader(loader!);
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

  void getUserChildAlbumById(
      var ID,
      var albumDate,
      var childBirthDate,
      var description,
      var postType,
      var isLiked,
      var likeCounts,
      var commentCount) {
    ApiRepository().getUserFavAlbumByAlbumID(ID).then((value) {
      if (value != null) {
        Loader.hideLoader(loader!);
        controller.updateuserFavAlbumContent(null);
        var jsonData = jsonDecode(value);
        log(value.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            UserFavAlbumContent userFavAlbumContent =
                UserFavAlbumContent.fromJson(jsonData);

            controller.updateuserFavAlbumContent(userFavAlbumContent);

            Get.toNamed("/FavouriteAlbumsContent", parameters: {
              "albumDate": "${albumDate}",
              "albumID": "${ID}",
              "childTillNowDate": "${childBirthDate}",
              "description": "${description.toString()}"
            })?.then((value) => getUSerFavouriteAlbums());
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  getVideoInitialize() async {
    await videoPlayerController?.initialize();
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
            controller.updatealbumComments(userAlbumComments.albumComments);
            controller.updatealbumID(int.parse(albumId.toString()));
            controller.updatecommentID(0);
            Get.toNamed("/AllUserAlbum")?.then((value) {
              getUSerFavouriteAlbums();
            });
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

  void albumAddToFav(albumId, childID) {
    ApiRepository().addAlbumToFav(
        {"album_id": albumId.toString(), "action": "0"}).then((value) {
      if (value != null) {
        Loader.hideLoader(loader!);
        var jsonData = jsonDecode(value);
        // log(value.toString());

        // } else
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            getUSerFavouriteAlbums();
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void albumRemoveToFav(albumId, childID) {
    ApiRepository().addAlbumRemoveToFav(
        {"album_id": albumId.toString(), "action": "0"}).then((value) {
      if (value != null) {
        Loader.hideLoader(loader!);
        var jsonData = jsonDecode(value);
        // log(value.toString());

        // } else
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            getUSerFavouriteAlbums();
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void albumVisiblityChange(albumId, visiblity) {
    ApiRepository().addAlbumChangeVisiblity({
      "album_id": albumId.toString(),
      "visible": visiblity.toString()
    }).then((value) {
      if (value != null) {
        Loader.hideLoader(loader!);
        var jsonData = jsonDecode(value);
        //log(value.toString());

        // } else
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            getUSerFavouriteAlbums();
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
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

            getUSerFavouriteAlbums();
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
  void dispose() {
    videoPlayerController?.dispose();
    flickManager?.dispose();
    super.dispose();
  }

  void getAcceptInvitationLink(var modal) {
    log(" request ${modal.toString()}");
    ApiRepository().invitationAccept(modal).then((value) {
      if (value != null) {
        log(value.toString());
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          //  Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
          } else {
            // Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        //Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void getDeviceInformation() async {
    final deviceInfoPlugin = DeviceInfoPlugin();
    final String ipv4json;
    try {
      ipv4json = await Ipify.ipv4(format: Format.TEXT);
      // log(ipv4json.toString());
      // log(Platform.isIOS.toString());
      if (Platform.isAndroid) {
        final deviceInfo = await deviceInfoPlugin.androidInfo;
        final map = deviceInfo.toMap();
        // log(map.toString());
//[19/08/2022 2:21 PM] Nitesh Prajapati: device name = Android 9

//[19/08/2022 2:21 PM] Nitesh Prajapati: model = Redmi Y2

        getAcceptInvitationLink({
          "deviceName": "Android ${map['version']['release']}", //
          "deviceModel": "${map['model']}",
          "userIp": ipv4json.toString()
        });
      } else if (Platform.isIOS) {
        //log("is");
        final deviceInfo = await deviceInfoPlugin.iosInfo;
        final map = deviceInfo.toMap();
        // log(map.toString());
        getAcceptInvitationLink({
          "deviceName": "${map['systemName']} ${map['systemVersion']} ", //
          "deviceModel": "${map['model']}",
          "userIp": ipv4json.toString()
        });
      }
    } catch (e) {
      //print(e.toString());
      // ignore: unnecessary_null_comparison
      if (e == null) {
        // Constant.showSnackbar(msg: "No Internet Connection");
      }
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getVideoInitialize();
  }

  Widget getVideo(var url) {
    //https://edwebimages.s3.amazonaws.com/images/default-source/default-album/cute-baby-names.jpg?sfvrsn=b3a4e4ac_2

    return

        //Stack(fit: StackFit.expand, children: [
        Image(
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
    // Row(
    //   mainAxisAlignment: MainAxisAlignment.end,
    //   crossAxisAlignment: CrossAxisAlignment.end,
    //   children: [
    //     Padding(
    //       padding: const EdgeInsets.symmetric(horizontal: 2),
    //       child: Icon(
    //         Icons.play_circle_outline_outlined,
    //         color: Colors.black38,
    //         size: 35,
    //       ),
    //     ),
    //   ],
    // )
    // ]);
    // flickManager = FlickManager(
    //   videoPlayerController: VideoPlayerController.network('$url'),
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
    print(url);
    // if (url.toString().endsWith("mp4")) {
    //   return getVideo(url.toString());
    // } else
    //   // log(url.toString());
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

  Widget getMultiImageView(
      content_count,
      width,
      urlList,
      loader,
      id,
      date,
      oldDate,
      description,
      height,
      postType,
      var detail,
      var isLiked,
      var likeCounts,
      var commentCount) {
    // print(
    //     "VoiceMessage(audioSrc: link.url, me: true):- ${urlList['images'].isEmpty} ${urlList.toString()}");
    // //return Text("data ${urlList['images'].isEmpty}  audio ${urlList['audio']}");

    return Visibility(
      visible: urlList['images'].isNotEmpty ? true : false,
      child: ImageCollage(
        widthSize: width,
        images: urlList['images'],
        showMoreBackgroundOpacity: 0.1,
        showMore: "$content_count",
        onClick: (clickedImage, images) {
          print(" id.toString(), ${id.toString()}");
          Overlay.of(context)!.insert(loader!);

          getUserChildAlbumById(
              id.toString(),
              date.toString(),
              oldDate.toString(),
              description.toString() == "null" ? "" : description.toString(),
              postType.toString(),
              isLiked,
              likeCounts,
              commentCount);
        },
      ),
    );

    // return MultiImageViewer(
    //   textStyle: TextStyle(
    //     fontFamily: "Montserrat",
    //     fontSize: 28,
    //     letterSpacing: 1,
    //   ),
    //   images: urlList,
    //   width: width,
    // );
  }

  getMultiImageViewListData(var detail) async {
    List<Img> links = [];
    List audioFiles = [];

    if (detail!.length > 0) {
      await detail.forEach((FavouriteAlbumDetailContent link) {
        print("deatils : ${link.contentType.toString()}");
        print("deatils : ${link.url.toString()}");
        print("deatils : ${link.cid.toString()}");
        print("deatils : ${link.description.toString()}");
        if (link.url != null) {
          link.contentType == "audio"
              ? audioFiles.add(link.url.toString())
              : links.add(
                  Img(
                      image: link.contentType == "video"
                          ? link.thumb_url
                          : link.url.toString(),
                      source: ImageSource.network),
                );
        }
        // print("path ${links[0].image.toString()}");
      });

      return {"images": links, "audio": audioFiles};
    }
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

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context);

    return Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          toolbarHeight: 60,
          bottomOpacity: 0,
          automaticallyImplyLeading: true,
          iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
          title: const Text("Favorites",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF6790D3),
                fontFamily: "Montserrat",
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              )),
        ),
        body: Obx(() {
          return SingleChildScrollView(
            physics: controller.favouriteAlbumDetail.value.favouriteAlbumDetail
                        ?.favouriteAlbumsDetail?.isEmpty ==
                    true
                ? NeverScrollableScrollPhysics()
                : ScrollPhysics(),
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 5),
              height: height,
              //color: Colors.red,
              child:
                  controller.favouriteAlbumDetail.value.favouriteAlbumDetail
                              ?.favouriteAlbumsDetail?.isEmpty ==
                          true
                      ? Container(
                          //  color: Colors.red,

                          height: height,
                          width: width,
                          alignment: Alignment.center,
                          child: Text("Album Not Available",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xFF6790D3),
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1,
                              )),
                        )
                      : Column(
                          children: [
                            Expanded(child: Obx(() {
                              return ListView(
                                children: [
                                  ListView.builder(
                                      physics: const ScrollPhysics(),
                                      addAutomaticKeepAlives: true,
                                      shrinkWrap: true,
                                      itemCount: controller
                                              .favouriteAlbumDetail
                                              .value
                                              .favouriteAlbumDetail
                                              ?.favouriteAlbumsDetail
                                              ?.length ??
                                          0,
                                      itemBuilder: ((context, index) {
                                        return Container(
                                          margin: const EdgeInsets.symmetric(
                                              vertical: 4, horizontal: 10),
                                          //height: height * 0.75,
                                          width: width,
                                          //color: Colors.green,
                                          child: Column(
                                            children: [
                                              ListTile(
                                                  minVerticalPadding: 0,
                                                  visualDensity:
                                                      VisualDensity.comfortable,
                                                  minLeadingWidth: 10,
                                                  horizontalTitleGap: 10,
                                                  title: Text(
                                                      //"${num.parse(userchildAlbum?.data.length.toString())==17}",
                                                      "${controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].date.toString() ?? "........"}",
                                                      // textAlign: TextAlign.center,
                                                      style: TextStyle(
                                                        color:
                                                            Color(0xFF818181),
                                                        fontFamily:
                                                            "Montserrat",
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        letterSpacing: 1,
                                                      )),

                                                  // leading: Image(
                                                  //   image: AssetImage("assets/images/userPic.png"),
                                                  // ),
                                                  trailing: Text(
                                                      "${controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].oldDate.toString() ?? "........"} ",
                                                      style: TextStyle(
                                                        fontFamily:
                                                            "Montserrat",
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        letterSpacing: 0.5,
                                                      ))),
                                              InkWell(
                                                onTap: () {
                                                  // print(
                                                  //     "object ${controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].id}");

                                                  // Overlay.of(context)!
                                                  //     .insert(loader!);

                                                  // getUserChildAlbumById(
                                                  //     controller
                                                  //         .favouriteAlbumDetail
                                                  //         .value
                                                  //         .favouriteAlbumDetail
                                                  //         ?.favouriteAlbumsDetail?[
                                                  //             index]
                                                  //         .albumid
                                                  //         .toString(),
                                                  //     controller
                                                  //         .favouriteAlbumDetail
                                                  //         .value
                                                  //         .favouriteAlbumDetail
                                                  //         ?.favouriteAlbumsDetail?[
                                                  //             index]
                                                  //         .date
                                                  //         .toString(),
                                                  //     controller
                                                  //         .favouriteAlbumDetail
                                                  //         .value
                                                  //         .favouriteAlbumDetail
                                                  //         ?.favouriteAlbumsDetail?[
                                                  //             index]
                                                  //         .oldDate,
                                                  //     controller
                                                  //                 .favouriteAlbumDetail
                                                  //                 .value
                                                  //                 .favouriteAlbumDetail
                                                  //                 ?.favouriteAlbumsDetail?[
                                                  //                     index]
                                                  //                 .description
                                                  //                 .toString() ==
                                                  //             "null"
                                                  //         ? ""
                                                  //         : controller
                                                  //             .favouriteAlbumDetail
                                                  //             .value
                                                  //             .favouriteAlbumDetail
                                                  //             ?.favouriteAlbumsDetail?[
                                                  //                 index]
                                                  //             .description
                                                  //             .toString(),
                                                  //     controller
                                                  //         .favouriteAlbumDetail
                                                  //         .value
                                                  //         .favouriteAlbumDetail
                                                  //         ?.favouriteAlbumsDetail?[
                                                  //             index]
                                                  //         .postType
                                                  //         .toString(),
                                                  //     controller
                                                  //         .favouriteAlbumDetail
                                                  //         .value
                                                  //         .favouriteAlbumDetail
                                                  //         ?.favouriteAlbumsDetail?[
                                                  //             index]
                                                  //         .isLike,
                                                  //     controller
                                                  //         .favouriteAlbumDetail
                                                  //         .value
                                                  //         .favouriteAlbumDetail
                                                  //         ?.favouriteAlbumsDetail?[
                                                  //             index]
                                                  //         .like,
                                                  //     controller
                                                  //         .favouriteAlbumDetail
                                                  //         .value
                                                  //         .favouriteAlbumDetail
                                                  //         ?.favouriteAlbumsDetail?[
                                                  //             index]
                                                  //         .commentCount);

                                                  //var isLiked,var likeCounts,var commentCount
                                                },
                                                child: Card(
                                                  elevation: 1,
                                                  shape:
                                                      const RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.all(
                                                                  Radius
                                                                      .circular(
                                                                          8))),
                                                  margin:
                                                      const EdgeInsets.all(0),
                                                  child: Container(
                                                    //height: height * 0.4,

                                                    width: width,
                                                    // color: Colors.orange,
                                                    padding: EdgeInsets.all(2),

                                                    child: Column(
                                                      // mainAxisAlignment:
                                                      //     MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        //original code
                                                        //post_type
                                                        FutureBuilder(
                                                            future: getMultiImageViewListData(controller
                                                                .favouriteAlbumDetail
                                                                .value
                                                                .favouriteAlbumDetail
                                                                ?.favouriteAlbumsDetail?[
                                                                    index]
                                                                .contentsDetail),
                                                            builder:
                                                                (cnt, data) {
                                                              return (data.connectionState ==
                                                                      ConnectionState
                                                                          .waiting)
                                                                  ? CircularProgressIndicator()
                                                                  : getMultiImageView(
                                                                      controller
                                                                          .favouriteAlbumDetail
                                                                          .value
                                                                          .favouriteAlbumDetail
                                                                          ?.favouriteAlbumsDetail?[
                                                                              index]
                                                                          .content_count,
                                                                      width,
                                                                      data.data,
                                                                      loader,
                                                                      controller
                                                                          .favouriteAlbumDetail
                                                                          .value
                                                                          .favouriteAlbumDetail
                                                                          ?.favouriteAlbumsDetail?[
                                                                              index]
                                                                          .id
                                                                          .toString(),
                                                                      controller
                                                                          .favouriteAlbumDetail
                                                                          .value
                                                                          .favouriteAlbumDetail
                                                                          ?.favouriteAlbumsDetail?[
                                                                              index]
                                                                          .date
                                                                          .toString(),
                                                                      controller
                                                                          .favouriteAlbumDetail
                                                                          .value
                                                                          .favouriteAlbumDetail
                                                                          ?.favouriteAlbumsDetail?[
                                                                              index]
                                                                          .oldDate
                                                                          .toString(),
                                                                      controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].contentsDetail
                                                                                  .toString() ==
                                                                              "null"
                                                                          ? ""
                                                                          : controller
                                                                              .favouriteAlbumDetail
                                                                              .value
                                                                              .favouriteAlbumDetail
                                                                              ?.favouriteAlbumsDetail?[
                                                                                  index]
                                                                              .description
                                                                              .toString(),
                                                                      height,
                                                                      controller
                                                                          .favouriteAlbumDetail
                                                                          .value
                                                                          .favouriteAlbumDetail
                                                                          ?.favouriteAlbumsDetail?[
                                                                              index]
                                                                          .postType,
                                                                      controller
                                                                          .favouriteAlbumDetail
                                                                          .value
                                                                          .favouriteAlbumDetail
                                                                          ?.favouriteAlbumsDetail?[
                                                                              index]
                                                                          .contentsDetail,
                                                                      controller
                                                                          .favouriteAlbumDetail
                                                                          .value
                                                                          .favouriteAlbumDetail
                                                                          ?.favouriteAlbumsDetail?[
                                                                              index]
                                                                          .isLike,
                                                                      controller
                                                                          .favouriteAlbumDetail
                                                                          .value
                                                                          .favouriteAlbumDetail
                                                                          ?.favouriteAlbumsDetail?[
                                                                              index]
                                                                          .like,
                                                                      controller
                                                                          .favouriteAlbumDetail
                                                                          .value
                                                                          .favouriteAlbumDetail
                                                                          ?.favouriteAlbumsDetail?[
                                                                              index]
                                                                          .commentCount);
                                                            }),

                                                        //old not use code
                                                        // GridView.builder(
                                                        //     shrinkWrap: true,
                                                        //     physics:
                                                        //         NeverScrollableScrollPhysics(),
                                                        //     itemCount: userchildAlbum
                                                        //             ?.data[index]
                                                        //             .contentsDetail
                                                        //             ?.length ??
                                                        //         0,
                                                        //     gridDelegate:
                                                        //         SliverGridDelegateWithFixedCrossAxisCount(
                                                        //             crossAxisCount:
                                                        //                 3,
                                                        //             mainAxisSpacing:
                                                        //                 5,
                                                        //             crossAxisSpacing:
                                                        //                 5),
                                                        //     itemBuilder:
                                                        //         (cnt, indexdata) {
                                                        //       return (userchildAlbum
                                                        //                   ?.data[
                                                        //                       index]
                                                        //                   .contentsDetail?[
                                                        //                       indexdata]
                                                        //                   .contentType
                                                        //                   .toString() ==
                                                        //               "video")
                                                        //           ? Container(
                                                        //               child: Stack(
                                                        //                 fit: StackFit
                                                        //                     .expand,
                                                        //                 children: [
                                                        //                   getImages(userchildAlbum
                                                        //                       ?.data[
                                                        //                           index]
                                                        //                       .contentsDetail?[
                                                        //                           indexdata]
                                                        //                       .thumb_url),
                                                        //                   Row(
                                                        //                     crossAxisAlignment:
                                                        //                         CrossAxisAlignment.end,
                                                        //                     mainAxisAlignment:
                                                        //                         MainAxisAlignment.end,
                                                        //                     children: [
                                                        //                       Container(
                                                        //                         decoration:
                                                        //                             BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.all(Radius.circular(10))),
                                                        //                         padding:
                                                        //                             EdgeInsets.symmetric(horizontal: 5),
                                                        //                         child:
                                                        //                             Text("${(double.parse(userchildAlbum?.data[index].contentsDetail?[indexdata].duration.toString() ?? "") / 60).toStringAsFixed(2)}", style: TextStyle(color: Colors.white, fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 0.5)),
                                                        //                       )
                                                        //                     ],
                                                        //                   ),
                                                        //                 ],
                                                        //               ),
                                                        //             )
                                                        //           : getImages(userchildAlbum
                                                        //               ?.data[index]
                                                        //               .contentsDetail?[
                                                        //                   indexdata]
                                                        //               .url);
                                                        //       // Text("${userchildAlbum?.data[index].contentsDetail?[indexdata].url.toString()}"),
                                                        //     }),

                                                        //testing code

                                                        Container(
                                                          // color: Colors.green,
                                                          margin: EdgeInsets
                                                              .symmetric(
                                                                  vertical: 2),
                                                          //height: height * 0.02,
                                                          width: width * 0.95,
                                                          child: Text(
                                                              "${controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].description.toString() == "null" ? "" : controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].description.toString()}",
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF818181),
                                                                fontFamily:
                                                                    "Montserrat",
                                                                letterSpacing:
                                                                    0.5,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                //letterSpacing: 0.5,
                                                              )),
                                                        ),
                                                        Container(
                                                          margin: EdgeInsets
                                                              .symmetric(
                                                                  vertical: 5),
                                                          height: height * 0.05,
                                                          width: width * 0.95,
                                                          //color: Colors.pink,
                                                          child: Row(
                                                            children: [
                                                              Expanded(
                                                                child: SizedBox(
                                                                    height:
                                                                        height *
                                                                            0.05,
                                                                    //color: Colors.blue,
                                                                    child:
                                                                        LikeButton(
                                                                      // isLiked: controller
                                                                      //     .albumDetail
                                                                      //     .value
                                                                      //     .albumDetail?[
                                                                      //         index]
                                                                      //     .isLike,
                                                                      onTap:
                                                                          ((isLiked) {
                                                                        return onLikeButtonTapped(
                                                                            isLiked,
                                                                            controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].albumid);
                                                                      }),
                                                                      isLiked: controller
                                                                          .favouriteAlbumDetail
                                                                          .value
                                                                          .favouriteAlbumDetail
                                                                          ?.favouriteAlbumsDetail?[
                                                                              index]
                                                                          .isLike,
                                                                      likeCount: int.parse(controller
                                                                              .favouriteAlbumDetail
                                                                              .value
                                                                              .favouriteAlbumDetail
                                                                              ?.favouriteAlbumsDetail?[index]
                                                                              .like
                                                                              .toString() ??
                                                                          ""),
                                                                    )),
                                                              ),
                                                              Expanded(
                                                                child: SizedBox(
                                                                    height:
                                                                        height *
                                                                            0.05,
                                                                    //color: Colors.yellow,
                                                                    child:
                                                                        Stack(
                                                                      alignment:
                                                                          Alignment
                                                                              .centerRight,
                                                                      children: [
                                                                        IconButton(
                                                                            onPressed:
                                                                                () {
                                                                              Overlay.of(context)!.insert(loader!);
                                                                              getUSerTimelineAlbumsComments(controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].albumid, controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].child_id);

                                                                              // Get.toNamed(
                                                                              //     "/AllUserAlbum");
                                                                            },
                                                                            icon:
                                                                                Image(
                                                                              image: const AssetImage("assets/images/Comment.png"),
                                                                              alignment: Alignment.center,
                                                                              height: height * 0.03,
                                                                            ),
                                                                            padding:
                                                                                const EdgeInsets.all(0)),
                                                                        Padding(
                                                                          padding:
                                                                              const EdgeInsets.only(left: 42),
                                                                          child: Text(
                                                                              controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].commentCount.toString() ?? "",
                                                                              style: TextStyle(color: Color(0xFF818181), fontFamily: "Montserrat", fontWeight: FontWeight.w400, fontSize: 12)),
                                                                        )
                                                                      ],
                                                                    )),
                                                              ),
                                                              Expanded(
                                                                child: SizedBox(
                                                                    height:
                                                                        height *
                                                                            0.05,
                                                                    //color: Colors.deepPurple,
                                                                    child: IconButton(
                                                                        onPressed: () {
                                                                          print(controller
                                                                              .favouriteAlbumDetail
                                                                              .value
                                                                              .favouriteAlbumDetail
                                                                              ?.favouriteAlbumsDetail?[index]
                                                                              .share
                                                                              .toString());
                                                                          Share.share(
                                                                              "${controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].share.toString()}");
                                                                        },
                                                                        icon: Image(
                                                                          image:
                                                                              const AssetImage("assets/images/Share.png"),
                                                                          alignment:
                                                                              Alignment.center,
                                                                          height:
                                                                              height * 0.03,
                                                                        ),
                                                                        padding: const EdgeInsets.all(0))),
                                                              ),
                                                              Expanded(
                                                                child: Container(
                                                                    height: height * 0.05,
                                                                    //color: Colors.amber,
                                                                    alignment: Alignment.center,
                                                                    child: (controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].isFavourite == false)
                                                                        ? IconButton(
                                                                            onPressed: () {
                                                                              Overlay.of(context)!.insert(loader!);
                                                                              // controller
                                                                              //     .updateaddToFav("Inactive");
                                                                              albumAddToFav(controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].albumid, controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].child_id);
                                                                            },
                                                                            icon: Image(
                                                                              image: const AssetImage("assets/images/favInActive.png"),
                                                                              alignment: Alignment.center,
                                                                              height: height * 0.03,
                                                                            ),
                                                                            padding: const EdgeInsets.all(0))
                                                                        : IconButton(
                                                                            onPressed: () {
                                                                              Overlay.of(context)!.insert(loader!);
                                                                              // controller
                                                                              //     .updateaddToFav("Inactive");
                                                                              albumRemoveToFav(controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].albumid, controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].child_id);
                                                                            },
                                                                            icon: Image(
                                                                              image: const AssetImage("assets/images/FavActive.png"),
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
                                                                        onPressed: () {
                                                                          controller.updateuserChildAlbumvisiblitySelected(controller
                                                                              .favouriteAlbumDetail
                                                                              .value
                                                                              .favouriteAlbumDetail
                                                                              ?.favouriteAlbumsDetail?[index]
                                                                              .visible
                                                                              .toString());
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
                                                                                        itemCount: visiblityAccess.length,
                                                                                        itemBuilder: (cnt, visiblityindex) {
                                                                                          return Obx(() {
                                                                                            return RadioListTile(
                                                                                              contentPadding: EdgeInsets.zero,
                                                                                              isThreeLine: false,
                                                                                              visualDensity: VisualDensity.comfortable,
                                                                                              groupValue: controller.visiblitySelected.value.visiblitySelected.toString(),
                                                                                              subtitle: Text(visiblityAccess[visiblityindex].description.toString(),
                                                                                                  style: TextStyle(
                                                                                                    color: Color(0xFF818181),
                                                                                                    fontFamily: "Montserrat",
                                                                                                    fontWeight: FontWeight.w600,
                                                                                                    letterSpacing: 1,
                                                                                                  )),
                                                                                              title: Text(visiblityAccess[visiblityindex].title.toString(), //818181  Color :- hex multi
                                                                                                  style: TextStyle(
                                                                                                    color: Color(0xFF6790D3),
                                                                                                    fontFamily: "Montserrat",
                                                                                                    fontWeight: FontWeight.w600,
                                                                                                    letterSpacing: 1,
                                                                                                  )),
                                                                                              value: visiblityAccess[visiblityindex].value.toString(),
                                                                                              activeColor: Colors.blue,
                                                                                              onChanged: (value) {
                                                                                                Get.back();

                                                                                                controller.updateuserChildAlbumvisiblitySelected(value);
                                                                                                Overlay.of(context)!.insert(loader!);
                                                                                                albumVisiblityChange(controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].albumid, controller.visiblitySelected.value.visiblitySelected.toString());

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
                                                                          image:
                                                                              AssetImage("assets/images/Hide.png"),
                                                                          alignment:
                                                                              Alignment.center,
                                                                          height:
                                                                              height * 0.03,
                                                                        ),
                                                                        padding: EdgeInsets.all(0))),
                                                              ),
                                                              Expanded(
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
                                                                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                                    children: [
                                                                                      FlatButton(
                                                                                          onPressed: () {
                                                                                            Get.back();
                                                                                            Overlay.of(context)!.insert(loader!);
                                                                                            albumDelete(controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].albumid, controller.favouriteAlbumDetail.value.favouriteAlbumDetail?.favouriteAlbumsDetail?[index].child_id);
                                                                                          },
                                                                                          child: Text(
                                                                                            "YES",
                                                                                            style: TextStyle(color: Color(0xFF818181), fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 1, fontSize: 18),
                                                                                          )),
                                                                                      FlatButton(
                                                                                          onPressed: () {
                                                                                            Get.back();
                                                                                          },
                                                                                          child: Text(
                                                                                            "NO",
                                                                                            style: TextStyle(color: Color(0xFF818181), fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 1, fontSize: 18),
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
                                                                                          style: TextStyle(color: Color(0xFF6790D3), fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 1, fontSize: 18),
                                                                                        ),
                                                                                      ),
                                                                                    )
                                                                                  ],
                                                                                ),
                                                                              ));
                                                                        },
                                                                        icon: Image(
                                                                          image:
                                                                              AssetImage("assets/images/delete.png"),
                                                                          alignment:
                                                                              Alignment.center,
                                                                          height:
                                                                              height * 0.03,
                                                                        ),
                                                                        padding: EdgeInsets.all(0))),
                                                              ),
                                                            ],
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      })),
                                  SizedBox(
                                    height: 60,
                                  )
                                ],
                              );
                            })),
                            SizedBox(
                              height: 90,
                            )
                          ],
                        ),
            ),
          );
        }));
  }
}

/*

{status: 200, 
success: true,
 message: Child get successfully!,
 data: [
   {
     id: 103, member_id: 105,
    id: 105,
     childs_id: 104,
      edit_option: true,
       create_by: User, 
       name: Aman, 
       dob: Jul 18, 2022, 
       old_birth_date: Day 1,
        old_year: 0,
         old_month: 0,
         old_day: 0, 
         icon: https://infograinsdevelopment.com/Littlest-Precious/public/dist/img/user-logo.jpg, gender: boy, qrcode: https://infograinsdevelopment.com/Littlest-Precious/public/storage/child/qr/4a1f971963bfabf0b1dcf0e0164afd28.svg, members: [{id: 103, user_id: 105, name:  , relation: Dad, permission: admin, group: family}], relations: []}]}


*/
