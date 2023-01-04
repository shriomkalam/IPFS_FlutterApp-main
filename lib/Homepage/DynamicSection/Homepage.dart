import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';
import 'package:chip_list/chip_list.dart';
import 'package:dart_ipify/dart_ipify.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_ffmpeg/flutter_ffmpeg.dart';
import 'package:flutter_video_info/flutter_video_info.dart';
import 'package:get/get.dart';
import 'package:like_button/like_button.dart';
import 'package:network_to_file_image/network_to_file_image.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:search_page/search_page.dart';
import 'package:share_plus/share_plus.dart';
import 'package:simple_speed_dial/simple_speed_dial.dart';
import 'package:path/path.dart' as path;
import 'package:video_thumbnail/video_thumbnail.dart';
import '../../../../Constant/ConstantDetail.dart';
import '../../Api_Repository/ApiRepository.dart';
import '../../Constant/ImageCollage/image_collage.dart';
import '../../Constant/LoaderClass.dart';
import '../../StateManagement/MyController.dart';
import '../../TimelineUser/AlbumImages/UserChildAlbumContent.dart';
import '../../TimelineUser/FavoriteAlbums/FavoriteAlbums.dart';
import '../../TimelineUser/UserAlbumComments/UserAlbumComments.dart';
import '../../TimelineUser/UserChildrens/UserChildrens.dart';
import '../../TimelineUser/UserTimeline.dart';
import '../../TimelineUser/UsersChildAlbums/UserChildAlbum.dart';
import '../../TimelineUser/uploadAlbum/AccessVisiblity.dart';
import '../../UserProfile/Followers/FollowersRequest.dart';
import '../../VoiceMessanger/Voice_message.dart';
import 'AllSearchUsers/AllSearchUsers.dart';
import 'UserDetail/SearchUser.dart';

class HomePage extends StatefulWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tag = 1;
  final albumImages = Directory("storage/emulated/0/ShortVideo");
  final littlestShortVideo = Directory("storage/emulated/0/LittlestShortVideo");
  DateTime? _lastQuitTime;
  List shortVideos = [];
  final FlutterFFmpeg fFmpeg = FlutterFFmpeg();
  final FlutterFFprobe _flutterFFprobe = new FlutterFFprobe();
  var sound;
  var videoLength;
  String soundPath = "assets/images/piano.mp3";
  int displayDurationSecond = 2;
  UsersChildAlbums? userchildAlbum;
  OverlayEntry? loader;
  List<FileSystemEntity>? _oldfiles;
  MyController controller = Get.put(MyController());
  List<String> options = [
    'family trip',
    'walking for the first time',
    'Birthday'
  ];
  void getFollowersRequest(var loader) {
    // controller.userChildsBaby.value.userChildsBaby?.clear();
    // controller.userPetsBaby.value.userPetsBaby?.clear();
    //controller.userpetWithChilds.value.petWithChilds?.clear();
    controller.updatefollowerRequest(null);
    ApiRepository().getFollowersRequest().then((value) {
      Loader.hideLoader(loader);
      if (value != null) {
        log("child respoonse  : -${value.toString()}");
        var jsonData = jsonDecode(value);

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            // UserChildrensWithPet userChildrensWithPet =
            //     UserChildrensWithPet.fromJson(jsonData);
            FollowerRequest followerRequests =
                FollowerRequest.fromJson(jsonData);

            // controller.updateuserChildsBaby(userchildrens.data);
            // controller
            //     .updateuserpetWithChilds(userChildrensWithPet.petWithChilds);
            controller.updatefollowerRequest(followerRequests);
            Get.toNamed("/Followers");
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void getFollowers() {
    // controller.userChildsBaby.value.userChildsBaby?.clear();
    // controller.userPetsBaby.value.userPetsBaby?.clear();
    //controller.userpetWithChilds.value.petWithChilds?.clear();
    controller.updatefollowerRequest(null);
    ApiRepository().getFollowersRequest().then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            // UserChildrensWithPet userChildrensWithPet =
            //     UserChildrensWithPet.fromJson(jsonData);
            FollowerRequest followerRequests =
                FollowerRequest.fromJson(jsonData);

            // controller.updateuserChildsBaby(userchildrens.data);
            // controller
            //     .updateuserpetWithChilds(userChildrensWithPet.petWithChilds);
            controller.updatefollowerRequest(followerRequests);
          } else {}
        }
      } else {}
    });
  }

  // getMultiImageViewListData(var detail) async {
  //   print("detail link.url ${detail.isEmpty}");
  //   List<Img> links = [];
  //   List audioFiles = [];
  //   if (detail.isNotEmpty) {
  //     if (detail!.length > 0) {
  //       await detail.forEach((Content link) {
  //         if (link.url != null) {
  //           link.contentType == "audio"
  //               ? audioFiles.add(link.url.toString())
  //               : links.add(
  //                   Img(
  //                       image: link.contentType == "video"
  //                           ? link.thumb_url
  //                           : link.url.toString(),
  //                       isVideo: link.contentType == "video" ? true : false,
  //                       source: ImageSource.network),
  //                 );
  //         }
  //         // print("path ${links[0].image.toString()}");
  //       });

  //       return {"images": links, "audio": audioFiles};
  //     }
  //   }
  // }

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
    // print(url);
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

  NetworkToFileImage getImagesWidget(var url) {
    // if (url.toString().endsWith("mp4")) {
    //   return getVideo(url.toString());
    // } else
    //   // log(url.toString());
    return NetworkToFileImage(
      url: "${url}",
      file: fileFromDocsDir("${url.toString()}"),
      debug: true,
    );
  }

  File fileFromDocsDir(String filename) {
    //log("filename $filename  and appDocsDir!.path ${appDocsDir!.path}");
    String pathName = path.join(
        appDocsDir!.path, filename.toString().split("/").last.toString());
    return File(pathName);
  }

  void getUserChildAlbumById(
      var albumID,
      var albumDate,
      var childBirthDate,
      var description,
      var postType,
      var isLiked,
      var likeCounts,
      var commentCount) {
    ApiRepository().getUserChildContentByAlbumID(albumID).then((value) {
      if (value != null) {
        controller.updateuserChildAlbumContent(null);
        var jsonData = jsonDecode(value);

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Loader.hideLoader(loader!);
            UserChildAlbumContent userChildAlbumContent =
                UserChildAlbumContent.fromJson(jsonData);
            controller.updateuserChildAlbumContent(userChildAlbumContent);

            if (postType.toString() == "album") {
              Get.toNamed("/AlbumContent", parameters: {
                "albumDate": "${albumDate}",
                "albumID": "${albumID}",
                "childTillNowDate": "${childBirthDate}",
                "description": "${description.toString()}"
              });
            } else {
              ApiRepository().getUserAlbumslikes(albumID).then((value) {
                if (value != null) {
                  var getLikesJournal = jsonDecode(value);
                  if (getLikesJournal['message'].toString() ==
                      "Unauthenticated.") {
                    Get.offAllNamed("/Login");
                  } else {
                    if (getLikesJournal['status'] == 200 &&
                        getLikesJournal['success'] == true) {
                      Get.toNamed("/JournalDisplay", parameters: {
                        "albumDate": "${albumDate}",
                        "albumID": "${albumID}",
                        "childTillNowDate": "${childBirthDate}",
                        "description": "${description.toString()}",
                        "isLiked": getLikesJournal['data']['isLike'].toString(),
                        "likeCounts":
                            getLikesJournal['data']['like'].toString(),
                        "commentCount":
                            getLikesJournal['data']['comment_count'].toString()
                      })?.then((value) {
                        getUsersAlbums();
                        // getUSerTimelineAlbums(
                        //     Shared.pref?.getString("childId"));
                      });
                    } else {
                      Get.toNamed("/JournalDisplay", parameters: {
                        "albumDate": "${albumDate}",
                        "albumID": "${albumID}",
                        "childTillNowDate": "${childBirthDate}",
                        "description": "${description.toString()}",
                        "isLiked": isLiked.toString(),
                        "likeCounts": likeCounts.toString(),
                        "commentCount": commentCount.toString()
                      })?.then((value) {
                        getUsersAlbums();
                        // getUSerTimelineAlbums(
                        //     Shared.pref?.getString("childId"));
                      });
                    }
                  }
                }
              });
            }
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void getAllSearchUsers(var loader) {
    controller.updateAllSearchUsers(null);
    ApiRepository().getAllSearchUsers().then((value) {
      Loader.hideLoader(loader);
      if (value != null) {
        var jsonData = jsonDecode(value);

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Constant.showSnackbar(msg: jsonData['message'].toString());
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            AllSearchUsers allSearchUsers = AllSearchUsers.fromJson(jsonData);

            controller.updateAllSearchUsers(allSearchUsers);
            Future.delayed(Duration(milliseconds: 10))
                .then((value) => showSearch(
                      context: context,
                      delegate: SearchPage<Users>(
                        barTheme: ThemeData(
                            inputDecorationTheme: const InputDecorationTheme(
                              focusedErrorBorder: InputBorder.none,
                              disabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              border: InputBorder.none,
                            ),
                            appBarTheme: const AppBarTheme(
                              backgroundColor: Colors.white,
                              iconTheme: IconThemeData(
                                color: Color(0xFF6790D3),
                              ),
                            )),
                        onQueryUpdate: (userName) {
                          //  getAllSearchUsers();
                          print(userName);
                          controller.allSearchUsers.value.allSearchUsers?.users
                              .forEach((element) {
                            print(
                                "name : ${element.firstName} ${element.lastName}");
                          });
                        },
                        items: controller
                                .allSearchUsers.value.allSearchUsers?.users ??
                            [],
                        searchLabel: 'Enter Mom or Dad\'s Email or Name',
                        suggestion: const Center(
                            child: Text(
                                "Search user to follow and see the other user’s album",
                                style: TextStyle(
                                    color: Color(0xFFA1A1A1),
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1,
                                    fontSize: 12))),
                        failure: const Center(
                          child: Text(
                            'User Not found',
                            style: const TextStyle(
                              color: Color(0xFF818181),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        filter: (users) => [
                          "${users.firstName} ${users.lastName}",
                          users.email
                        ],
                        builder: (user) => ListTile(
                          onTap: (() {
                            print(user.firstName.toString());
                            print(user.lastName.toString());
                            print(user.email.toString());
                            Overlay.of(context)!.insert(loader!);
                            getSearchUser(user.id.toString(), loader);

                            // if (person.follow == "following") {
                            //   print("following");
                            // }
                          }),
                          minVerticalPadding: 0,
                          visualDensity: VisualDensity.comfortable,
                          minLeadingWidth: 10,
                          horizontalTitleGap: 10,
                          leading: CircleAvatar(
                            backgroundColor: Colors.transparent,
                            foregroundImage: getImagesWidget(user.profilePic),
                          ),
                          title: Text(
                            "${user.firstName} ${user.lastName}",
                            style: TextStyle(
                              color: Color(0xFF6790D3),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: Text(
                            user.email.toString().isEmpty
                                ? "Email Not Available"
                                : user.email.toString(),
                            style: const TextStyle(
                              //color: Color(0xFF818181),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          trailing: Text(
                            "${user.childCount.toString()} Child's",
                            style: const TextStyle(
                              color: Color(0xFF818181),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          // trailing: (user.firstName == "")
                          //     ? ElevatedButton(
                          //         onPressed: () {},
                          //         child: Text("f",
                          //             style: const TextStyle(
                          //               fontFamily: "Montserrat",
                          //               fontWeight: FontWeight.w500,
                          //               letterSpacing: 1,
                          //             )))
                          //     : TextButton(
                          //         style: ButtonStyle(
                          //             side: MaterialStateProperty.all(
                          //                 const BorderSide(color: Color(0xFF8AB6FF)))),
                          //         onPressed: () {
                          //           getAllSearchUsers();
                          //         },
                          //         child: Text(
                          //           "person.follo",
                          //           style: const TextStyle(
                          //             fontFamily: "Montserrat",
                          //             fontWeight: FontWeight.w500,
                          //             letterSpacing: 1,
                          //           ),
                          //         )),
                        ),
                      ),
                    ).then((value) {
                      // getAllSearchUsers();
                    }));
          } else {}
        }
      } else {}
    });
  }

  void getSearchUser(var userId, loader) {
    controller.updateSearchUsers(null);
    ApiRepository().getSearchUser(userId).then((value) {
      Loader.hideLoader(loader);
      if (value != null) {
        var jsonData = jsonDecode(value);

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Constant.showSnackbar(msg: jsonData['message'].toString());
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            SearchUser searchUser = SearchUser.fromJson(jsonData);
            log("searchUser searchUser ${value}");
            controller.updateSearchUsers(searchUser);
            Get.toNamed("/FollowToUser");
          } else {
            Constant.showSnackbar(msg: jsonData['message'].toString());
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet Connection");
      }
    });
  }

  void searchUser(var context, var loader) {
    getAllSearchUsers(loader);
  }

  void albumLike(albumId) {
    ApiRepository()
        .addAlbumLike({"album_id": albumId.toString()}).then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);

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

  void getUSerTimelineAlbumsComments(var albumId, var childID) {
    //controller.userChildrens.value.userChildrens?.clear();

    ApiRepository().getUserChildAlbumsComments(albumId).then((value) {
      if (value != null) {
        Loader.hideLoader(loader!);
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            //log(jsonData.toString());
            UserAlbumComments userAlbumComments =
                UserAlbumComments.fromJson(jsonData);
            controller.updatealbumComments(userAlbumComments.albumComments);
            controller.updatealbumID(int.parse(albumId.toString()));
            controller.updatecommentID(0);
            Get.toNamed("/AllUserAlbum")?.then((value) {
              //print("childid $childID");

              ApiRepository().getUserChildAlbums(childID).then((value) {
                if (value != null) {
                  //log(value.toString());
                  var jsonData = jsonDecode(value);
                  if (jsonData['message'].toString() == "Unauthenticated.") {
                    Get.offAllNamed("/Login");
                  } else {
                    if (jsonData['status'] == 200 &&
                        jsonData['success'] == true) {
                      if (jsonData['data'].isNotEmpty == true) {
                        UsersChildAlbums userchildAlbum =
                            UsersChildAlbums.fromJson(jsonData);
                        controller.updatealbumDetail(userchildAlbum.data);
                        // log(value.toString());
                      }
                      // setState(() {
                      //   visible = true;
                      // });
                      //controller.updateuserChildrens(userchildrens.data);
                    } else {
                      // Constant.showSnackbar(msg: jsonData['message']);
                      // Shared.get().then((sharedPreference) {
                      //   sharedPreference.setBool("login", false);
                      // });
                      // setState(() {
                      //   visible = true;
                      // });
                    }
                  }
                } else {
                  //Constant.showSnackbar(msg: "No Internet connection");
                }
              });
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
            getUsersAlbums();
            // getUSerTimelineAlbums(childID.toString());
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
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
            getUsersAlbums();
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
            getUsersAlbums();
            //getUSerTimelineAlbums(Shared.pref?.getString("childId"));
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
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
    return Column(
      children: [
        Visibility(
          visible: urlList != null
              ? (urlList['audio'].isNotEmpty)
                  ? true
                  : false
              : false,
          child: Container(
            width: width,
            child: ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(horizontal: 5),
                itemCount: urlList == null
                    ? 0
                    : (urlList['audio'].isNotEmpty)
                        ? ((urlList['audio'].length > 2)
                            ? 2
                            : urlList['audio'].length)
                        : 0,
                itemBuilder: ((context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: VoiceMessage(
                        meBgColor: Colors.blue,
                        audioSrc: urlList['audio'][index],
                        onPlay: () {}, // Do something when voice played.
                        player: AudioPlayer(),
                        me: true),
                  );
                })),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        (postType.toString() == "journal".toString())
            ? Visibility(
                visible: urlList['images'].isNotEmpty ? true : false,
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: urlList['images'].length > 3
                            ? 3
                            : urlList['images'].length ?? 0,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 5,
                            mainAxisSpacing: 5),
                        itemBuilder: (cnt, indexdata) {
                          return (urlList['images'][indexdata]
                                      .image
                                      .toString()
                                      .endsWith("mp4") ==
                                  "video")
                              ? Container(
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      getImages(
                                          urlList['images'][indexdata].image),
                                    ],
                                  ),
                                )
                              : Container(
                                  child: getImages(
                                      urlList['images'][indexdata].image));
                        }),
                  ],
                ))
            : Visibility(
                visible: urlList != null
                    ? (urlList['images'].isNotEmpty ? true : false)
                    : false,
                child: ImageCollage(
                  widthSize: width,
                  images: urlList != null ? urlList['images'] : [],
                  showMoreBackgroundOpacity: 0.1,
                  showMore: int.parse(content_count.toString()) > 7
                      ? "$content_count"
                      : "0",
                  onClick: (clickedImage, images) {
                    // print("id is that  :-${id.toString()} ");
                    Overlay.of(context)!.insert(loader!);

                    getUserChildAlbumById(
                        id.toString(),
                        date.toString(),
                        oldDate.toString(),
                        description.toString() == "null"
                            ? ""
                            : description.toString(),
                        postType.toString(),
                        isLiked,
                        likeCounts,
                        commentCount);
                  },
                ),
              ),
        ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            padding: EdgeInsets.symmetric(horizontal: 5),
            itemCount: detail.length ?? 0,
            itemBuilder: ((context, index) {
              return Visibility(
                visible:
                    detail?[index].description.toString().trim().isEmpty == true
                        ? false
                        : true,
                child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text(
                        "${detail?[index].description.toString() == "null" ? "" : detail?[index].description.toString()}",
                        style: TextStyle(
                          color: Color(0xFF818181),
                          fontFamily: "Montserrat",
                          letterSpacing: 0.5,
                          fontWeight: FontWeight.w500,
                          //letterSpacing: 0.5,
                        ))),
              );
            })),
      ],
    );
  }

  getMultiImageViewListData(var detail) async {
    List<Img> links = [];
    List audioFiles = [];
    if (detail!.length > 0) {
      await detail.forEach((Content link) {
        // print("deatils : ${link.contentType.toString()}");
        // print("deatils : ${link.url.toString()}");
        // print("deatils : ${link.cid.toString()}");
        // print("deatils : ${link.description.toString()}");
        if (link.url != null) {
          link.contentType == "audio"
              ? audioFiles.add(link.url.toString())
              : links.add(
                  Img(
                      image: link.contentType == "video"
                          ? link.thumb_url
                          : link.url.toString(),
                      isVideo: link.contentType == "video" ? true : false,
                      source: ImageSource.network),
                );
        }
      });

      return {"images": links, "audio": audioFiles};
    }
  }

  // Widget getMultiImageView(
  //     content_count,
  //     width,
  //     urlList,
  //     loader,
  //     id,
  //     date,
  //     oldDate,
  //     description,
  //     height,
  //     postType,
  //     var detail,
  //     var isLiked,
  //     var likeCounts,
  //     var commentCount) {
  //   // print(
  //   //     "VoiceMessage(audioSrc: link.url, me: true):- ${urlList['images'].isEmpty} ${urlList.toString()}");
  //   // //return Text("data ${urlList['images'].isEmpty}  audio ${urlList['audio']}");

  //   return Column(
  //     children: [
  //       Visibility(
  //         visible: urlList != null
  //             ? urlList['audio'].isNotEmpty
  //                 ? true
  //                 : false
  //             : false,
  //         child: Container(
  //           width: width,
  //           // margin: EdgeInsets.symmetric(vertical: 10),
  //           child: ListView.builder(
  //               physics: NeverScrollableScrollPhysics(),
  //               shrinkWrap: true,
  //               padding: EdgeInsets.symmetric(horizontal: 5),
  //               itemCount:
  //                   (urlList['audio'].length > 2) ? 2 : urlList['audio'].length,
  //               itemBuilder: ((context, index) {
  //                 return Padding(
  //                   padding: const EdgeInsets.symmetric(vertical: 2),
  //                   child: VoiceMessage(
  //                       meBgColor: Colors.blue,
  //                       audioSrc: urlList['audio'][index],
  //                       onPlay: () {}, // Do something when voice played.
  //                       player: AudioPlayer(),
  //                       me: true),
  //                 );
  //               })),
  //         ),
  //       ),
  //       SizedBox(
  //         height: 10,
  //       ),
  //       (postType.toString() == "journal".toString())
  //           ? Visibility(
  //               visible: urlList['images'].isNotEmpty ? true : false,
  //               child: Stack(
  //                 alignment: Alignment.bottomRight,
  //                 children: [
  //                   GridView.builder(
  //                       shrinkWrap: true,
  //                       physics: NeverScrollableScrollPhysics(),
  //                       itemCount: urlList['images'].length > 3
  //                           ? 3
  //                           : urlList['images'].length ?? 0,
  //                       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
  //                           crossAxisCount: 3,
  //                           crossAxisSpacing: 5,
  //                           mainAxisSpacing: 5),
  //                       itemBuilder: (cnt, indexdata) {
  //                         return (urlList['images'][indexdata]
  //                                     .image
  //                                     .toString()
  //                                     .endsWith("mp4") ==
  //                                 "video")
  //                             ? Container(
  //                                 child: Stack(
  //                                   fit: StackFit.expand,
  //                                   children: [
  //                                     getImages(
  //                                         urlList['images'][indexdata].image),
  //                                     // Row(
  //                                     //   crossAxisAlignment:
  //                                     //       CrossAxisAlignment.end,
  //                                     //   mainAxisAlignment:
  //                                     //       MainAxisAlignment.end,
  //                                     //   children: [
  //                                     //     Container(
  //                                     //       decoration:
  //                                     //           BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.all(Radius.circular(10))),
  //                                     //       padding:
  //                                     //           EdgeInsets.symmetric(horizontal: 5),
  //                                     //       child:
  //                                     //           Text("${(double.parse(userchildAlbum?.data[index].contentsDetail?[indexdata].duration.toString() ?? "") / 60).toStringAsFixed(2)}", style: TextStyle(color: Colors.white, fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 0.5)),
  //                                     //     )
  //                                     //   ],
  //                                     // ),
  //                                   ],
  //                                 ),
  //                               )
  //                             : Container(
  //                                 child: getImages(
  //                                     urlList['images'][indexdata].image));
  //                         // Text("${userchildAlbum?.data[index].contentsDetail?[indexdata].url.toString()}"),
  //                       }),
  //                   // Row(
  //                   //   crossAxisAlignment: CrossAxisAlignment.end,
  //                   //   mainAxisAlignment: MainAxisAlignment.end,
  //                   //   children: [
  //                   //     Padding(
  //                   //         padding: EdgeInsets.symmetric(horizontal: 4),
  //                   //         child: Chip(
  //                   //             backgroundColor: Colors.black26,
  //                   //             labelPadding: EdgeInsets.symmetric(
  //                   //                 horizontal: 16, vertical: 0),
  //                   //             // padding: EdgeInsets
  //                   //             //     .symmetric(
  //                   //             //         horizontal: 3,
  //                   //             //         vertical: 0),

  //                   //             label: Text(
  //                   //               "${content_count.toString()}",
  //                   //               style: TextStyle(
  //                   //                   fontSize: 22,
  //                   //                   color: Colors.white,
  //                   //                   fontWeight: FontWeight.w600),
  //                   //             )))
  //                   //   ],
  //                   // )
  //                 ],
  //               ))
  //           : Visibility(
  //               visible: urlList['images'].isNotEmpty ? true : false,
  //               child: ImageCollage(
  //                 widthSize: width,
  //                 images: urlList['images'],
  //                 showMoreBackgroundOpacity: 0.1,
  //                 showMore: "$content_count",
  //                 onClick: (clickedImage, images) {
  //                   print("id is that  :-${id.toString()} ");
  //                   Overlay.of(context)!.insert(loader!);

  //                   getUserChildAlbumById(
  //                       id.toString(),
  //                       date.toString(),
  //                       oldDate.toString(),
  //                       description.toString() == "null"
  //                           ? ""
  //                           : description.toString(),
  //                       postType.toString(),
  //                       isLiked,
  //                       likeCounts,
  //                       commentCount);
  //                 },
  //               ),
  //             ),
  //       ListView.builder(
  //           physics: NeverScrollableScrollPhysics(),
  //           shrinkWrap: true,
  //           padding: EdgeInsets.symmetric(horizontal: 5),
  //           itemCount: detail.length ?? 0,
  //           itemBuilder: ((context, index) {
  //             return Visibility(
  //               visible:
  //                   detail?[index].description.toString().trim().isEmpty == true
  //                       ? false
  //                       : true,
  //               child: Padding(
  //                   padding: const EdgeInsets.symmetric(vertical: 2),
  //                   child: Text(
  //                       "${detail?[index].description.toString() == "null" ? "" : detail?[index].description.toString()}",
  //                       style: TextStyle(
  //                         color: Color(0xFF818181),
  //                         fontFamily: "Montserrat",
  //                         letterSpacing: 0.5,
  //                         fontWeight: FontWeight.w500,
  //                         //letterSpacing: 0.5,
  //                       ))),
  //             );
  //           })),
  //     ],
  //   );

  //   // return MultiImageViewer(
  //   //   textStyle: TextStyle(
  //   //     fontFamily: "Montserrat",
  //   //     fontSize: 28,
  //   //     letterSpacing: 1,
  //   //   ),
  //   //   images: urlList,
  //   //   width: width,
  //   // );
  // }

  void getUSerFavouriteAlbums(var loader) {
    ApiRepository().getUserAllFavAlbums().then((value) {
      Loader.hideLoader(loader);
      if (value != null) {
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            if (jsonData['data'].isNotEmpty == true) {
              //    print("response ${jsonData.toString()}");
              UsersFavouriteAlbums userFavAlbum =
                  UsersFavouriteAlbums.fromJson(jsonData);
              controller.updatefavouriteAlbumDetail(userFavAlbum);

              //log("response ${value.toString()}");
              Get.toNamed("/UserFavouriteAlbums")
                  ?.then((value) => getUsersAlbums());
            } else {
              UsersFavouriteAlbums userFavAlbum =
                  UsersFavouriteAlbums.fromJson(jsonData);
              controller.updatefavouriteAlbumDetail(userFavAlbum);
              Get.toNamed("/UserFavouriteAlbums")
                  ?.then((value) => getUsersAlbums());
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

  DateTime getAlbumLastYearDate(var date) {
    String? year, month, day;
    //['jan','feb','mar','april','may','jun','july','aug','sep','oct','nov','dec']
    switch (date.toString().replaceAll(" ", ",").split(",")[1].trim()) {
      case "Jan":
        day = date.toString().replaceAll(" ", ",").split(",")[0];
        month = "1";
        year = date.toString().replaceAll(" ", ",").split(",").last;
        break;
      case "Feb":
        day = date.toString().replaceAll(" ", ",").split(",")[0];
        month = "2";
        year = date.toString().replaceAll(" ", ",").split(",").last;
        break;
      case "Mar":
        day = date.toString().replaceAll(" ", ",").split(",")[0];
        month = "3";
        year = date.toString().replaceAll(" ", ",").split(",").last;
        break;
      case "Apr":
        day = date.toString().replaceAll(" ", ",").split(",")[0];
        month = "4";
        year = date.toString().replaceAll(" ", ",").split(",").last;
        break;
      case "May":
        day = date.toString().replaceAll(" ", ",").split(",")[0];
        month = "5";
        year = date.toString().replaceAll(" ", ",").split(",").last;
        break;
      case "Jun":
        day = date.toString().replaceAll(" ", ",").split(",")[0];
        month = "6";
        year = date.toString().replaceAll(" ", ",").split(",").last;
        break;
      case "July":
        day = date.toString().replaceAll(" ", ",").split(",")[0];
        month = "7";
        year = date.toString().replaceAll(" ", ",").split(",").last;
        break;
      case "Aug":
        day = date.toString().replaceAll(" ", ",").split(",")[0];
        month = "8";
        year = date.toString().replaceAll(" ", ",").split(",").last;

        break;
      case "Sep":
        day = date.toString().replaceAll(" ", ",").split(",")[0];
        month = "9";
        year = date.toString().replaceAll(" ", ",").split(",").last;
        break;
      case "Oct":
        day = date.toString().replaceAll(" ", ",").split(",")[0];
        month = "10";
        year = date.toString().replaceAll(" ", ",").split(",").last;
        break;
      case "Nov":
        day = date.toString().replaceAll(" ", ",").split(",")[0];
        month = "11";
        year = date.toString().replaceAll(" ", ",").split(",").last;
        break;
      case "Dec":
        day = date.toString().replaceAll(" ", ",").split(",")[0];
        month = "12";
        year = date.toString().replaceAll(" ", ",").split(",").last;
        break;

      default:
    }

    return DateTime(int.parse(year.toString()), int.parse(month.toString()),
        int.parse(day.toString()));
  }

  void getUsersAlbums() {
    controller.photoStory.value.photoStory?.clear();
    ApiRepository().getUserAlbums().then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            if (jsonData['data'].isNotEmpty == true) {
              userchildAlbum = UsersChildAlbums.fromJson(jsonData);
              controller.updatealbumDetail(userchildAlbum?.data ?? []);
              controller.updatephotoStory(userchildAlbum?.sildeContent ?? []);
              controller.updatefirstVisit(true);
              log("response data ${value}");
              // userchildAlbum?.data?.forEach((album) {
              //   if ((album.postType.toString() == "album")) {
              //     print(
              //         "album id  ${album.id}  and created date ${album.date}");
              //     final oldAlbumDate = DateTime(
              //         getAlbumLastYearDate("${album.date.toString()}").year,
              //         getAlbumLastYearDate("${album.date.toString()}").month,
              //         getAlbumLastYearDate("${album.date.toString()}").day);
              //     final todayDate = DateTime.now();
              //     final difference = todayDate.difference(oldAlbumDate).inDays;

              //     if (todayDate.day == oldAlbumDate.day &&
              //         oldAlbumDate.month == todayDate.month &&
              //         difference == 365) {
              //       print(
              //           "1 year ago album available ${album.contentsDetail?.toList()}");
              //       //getAlbumContent(album.id, album.child_id);
              //     } else {
              //       print("1 year ago album Not available");
              //     }
              //   }
              // });
            } else {
              userchildAlbum = UsersChildAlbums.fromJson(jsonData);
              controller.updatealbumDetail(userchildAlbum?.data ?? []);
              controller.updatephotoStory(userchildAlbum?.sildeContent ?? []);
              controller.updatefirstVisit(true);
            }
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
            controller.updatefirstVisit(false);
          }
        }
      } else {
        controller.updatefirstVisit(false);
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void getChildrens() {
    controller.updateuserChildrensDelete();
    ApiRepository().getUserChilds().then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        // log(value.toString());

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            UserChildrens userchildrens = UserChildrens.fromJson(jsonData);

            controller.updateuserChildrens(userchildrens.data);
            controller.updatelengthChecked(userchildrens.data.length);
            //getUSerTimelineAlbums(userchildrens.data[0].childsId);
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  Future<bool> _promptPermissionSetting() async {
    // &&
//            await Permission.manageExternalStorage.request().isGranted

    final deviceInfoPlugin = DeviceInfoPlugin();
    final String ipv4json;
    var map;
    try {
      ipv4json = await Ipify.ipv4(format: Format.TEXT);

      if (Platform.isAndroid) {
        final deviceInfo = await deviceInfoPlugin.androidInfo;
        map = deviceInfo.toMap();
      } else if (Platform.isIOS) {
        final deviceInfo = await deviceInfoPlugin.iosInfo;
        map = deviceInfo.toMap();
      }
    } catch (e) {
      if (e == null) {}
    }

    if (Platform.isIOS &&
                await Permission.storage.request().isGranted &&
                await Permission.photos.request().isGranted ||
            int.parse(map['version']['release'].toString()) <= 10
        ? (Platform.isAndroid && await Permission.storage.request().isGranted)
        : (Platform.isAndroid &&
            await Permission.storage.request().isGranted &&
            await Permission.manageExternalStorage.request().isGranted)) {
      return true;
    }
    return _promptPermissionSetting();
  }

  Future checkVideoDirectory() async {
    print("check path exist $littlestShortVideo");
    if ((await littlestShortVideo.exists())) {
      _oldfiles =
          littlestShortVideo.listSync(recursive: true, followLinks: false);

      if (littlestShortVideo.listSync().isNotEmpty) {
        // littlestShortVideo.deleteSync(recursive: true);
        //  littlestShortVideo.create();
        print("video path exist ${littlestShortVideo.listSync()}");
        return true;
      }
    } else {
      print("video  pathnot exist $littlestShortVideo");
      littlestShortVideo.create();
      return true;
    }
  }

  Future checkDirectoryPath() async {
    List<FileSystemEntity>? _files;
    if ((await albumImages.exists())) {
      List<FileSystemEntity> _oldfiles;

      _oldfiles = albumImages.listSync(recursive: true, followLinks: false);

      if (albumImages.listSync().isNotEmpty) {
        // albumImages.deleteSync(recursive: true);
        // albumImages.create();
        print("exist");
        return true;
      }
    } else {
      print("not exist");
      await albumImages.create();
      return true;
    }
  }

  Future<bool> checkShortVideo(var albumId) async {
    bool checkAlbumAvailable = false;
    for (FileSystemEntity entity in _oldfiles ?? []) {
      String path = entity.path;
      if (path.toString().split("/").last.toString() == "Album$albumId.mp4") {
        print("videopath $albumId path $path ");
        checkAlbumAvailable = true;
      } else {
        // checkAlbumAvailable = false;
        // print("videopath not match $albumId path $path  ");
      }
    }
    return checkAlbumAvailable;
  }

  Future<File> getFilePath(var imgbytes1, var id, var i) async {
    Directory newPAth = Directory("/storage/emulated/0/ShortVideo/Album$id/");
    if (await newPAth.existsSync()) {
    } else {
      newPAth.create();
    }
    File decodedimgfile =
        await File("/storage/emulated/0/ShortVideo/Album$id/$i.jpg")
            .writeAsBytes(imgbytes1);
    return decodedimgfile;
  }

  Future createShortVideo(UserChildAlbumContent userChildAlbumContent,
      var albumId, var childId) async {
    for (var i = 0;
        (i < int.parse(userChildAlbumContent.data.length.toString()) && i < 15);
        i++) {
      if (userChildAlbumContent.data[i].url.toString().endsWith("mp4")) {
      } else {
        checkDirectoryPath().then((value) async {
          Uint8List imgbytes1 =
              fileFromDocsDir(userChildAlbumContent.data[i].url)
                  .readAsBytesSync();
          // print(imgbytes1.toString());
          await getFilePath(imgbytes1, albumId, i);
        });
      }
    }

    String pathName = path.join(
        Directory("/storage/emulated/0/Download").path.toString(), "audio.mp3");

    try {
      ByteData bytes =
          await rootBundle.load(soundPath); //load sound from assets
      Uint8List soundbytes =
          bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes);
      File decodedimgfile = await File(pathName).writeAsBytes(soundbytes);
      sound = decodedimgfile.path.toString();
    } catch (e) {}
    Directory directory = Directory("${albumImages.path}/Album$albumId");
    videoLength = 0.0;
    ByteData logo = await rootBundle.load('assets/images/AppIcon.png');
    Uint8List logobytes =
        logo.buffer.asUint8List(logo.offsetInBytes, logo.lengthInBytes);

    File logofile = await File("/storage/emulated/0/Download/logo.png")
        .writeAsBytes(logobytes);

    print("length is : - ${int.parse(directory.listSync().length.toString())}");

    videoLength = displayDurationSecond *
        int.parse(directory.listSync().length.toString());

    checkShortVideo(albumId).then((value) async {
      if (value == false) {
        try {
          String commandExe =
              '-r 1/$displayDurationSecond -framerate 1 -i ${'storage/emulated/0/ShortVideo/Album${albumId}/%d.jpg'} -f mp3 -stream_loop -1 -i ${sound.toString()}  -movflags use_metadata_tags -s 480x320 -shortest -movflags +faststart -t $videoLength  "/storage/emulated/0/LittlestShortVideo/Album$albumId.mp4" -stream_loop -1 -i ${logofile.path.toString()} -filter_complex "overlay=x=(main_w-overlay_w)-5:y=(main_h-overlay_h)-5" -max_muxing_queue_size 9999 ';

          await fFmpeg.executeAsync(commandExe, (c) {});
          Future.delayed(Duration(seconds: 1)).then((value) async {
            if (await littlestShortVideo.exists()) {
              print(" directory exits");
              for (FileSystemEntity entity
                  in Directory('/storage/emulated/0/LittlestShortVideo/')
                      .listSync()) {
                String path = entity.path;
                print(" directory path is $path");
                if (path.toString().split("/").last.toString() ==
                    "Album$albumId.mp4") {
                  print("FileSystemEntity is $albumId path $path ");
                  autoUploadShortVideo(
                      '/storage/emulated/0/LittlestShortVideo/Album$albumId.mp4',
                      displayDurationSecond *
                          int.parse(directory.listSync().length.toString()),
                      Directory(
                              'storage/emulated/0/ShortVideo/Album${albumId}/')
                          .listSync()
                          .first,
                      childId);
                } else {
                  // checkAlbumAvailable = false;
                  // print("videopath not match $albumId path $path  ");
                }
              }
            }
          });
        } catch (e) {}
        // autoUploadShortVideo(
        //     '/storage/emulated/0/LittlestShortVideo/video$albumId.mp4',
        //     videoLength);
      } else {
        print("already created short video");
      }
    });
  }

  Future<String>? getThumb(videoFile) async {
    print("thumbnail file $videoFile");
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

  void uploadAlbum(Object modal) {
    // List shortVideos = [];
    // shortVideos.add(modal);
    // print("shortVideoDetail $shortVideos");
    // Future.delayed(Duration(milliseconds: 300)).then((value) {
    //   ApiRepository().addShortVideo(shortVideos.first).then((value) async {
    //     if (value != null) {
    //       var jsonData = jsonDecode(value.body);
    //       if (jsonData['message'].toString() == "Unauthenticated.") {
    //         Get.offAllNamed("/Login");
    //       } else {
    //         if (jsonData['status'] == 200 && jsonData['success'] == true) {
    //           log("short video upload successfully :- ${jsonData}");
    //         } else {}
    //       }
    //     } else {}
    //   });
    // });
  }

  void autoUploadShortVideo(
      var shortVideoPath, var duration, var thumbnail, var childId) async {
//work will continue from this function from tommorow before start read requirment doc.

    final videoInfo = FlutterVideoInfo();

    File shortVideoFile = File(shortVideoPath.toString());

    videoInfo.getVideoInfo(shortVideoFile.path.toString()).then((info) {
      // print("videoInfo : -${info?.date} shortVideoFile ${shortVideoFile} ");
      int seconds = duration;
      var videoCreationdate =
          File(info?.path ?? '').lastModifiedSync().toString().substring(0, 10);
      //  String videoDuration = seconds.toStringAsFixed(2);
      print(
          "already${videoCreationdate} seconds ${seconds} thumbnail ${thumbnail.path}  ");

      Map shortVideoDetail = {
        "date": videoCreationdate.toString(),
        "description": "",
        "visible": "",
        "thumb": thumbnail.path.toString(),
        "content": shortVideoFile,
        "duration": seconds.toString(),
        "tags": [],
        "childs_id": [childId]
      };

      uploadAlbum(shortVideoDetail);
      // });
    });
  }

  // void autoCreateShortVideo(var albumId) async {
  //   Directory shortVideo =
  //       Directory('/storage/emulated/0/LittlestShortVideo/video');

  //   if (await shortVideo.exists()) {}
  //   {
  //     shortVideo.create();
  //   }

  //   for (FileSystemEntity entity
  //       in Directory('/storage/emulated/0/LittlestShortVideo/').listSync()) {
  //     String path = entity.path;
  //     // print(" directory path is $path");
  //     if (path.toString().split("/").last.toString() == "video$albumId.mp4") {
  //       print("directory path is $albumId path $path ");
  //       String attachLogo =
  //           '-i ${path.toString()} -i ${logofile.path.toString()} -filter_complex "overlay=x=(main_w-overlay_w)-5:y=(main_h-overlay_h)-5" -max_muxing_queue_size 9999 "${shortVideo.path}/$albumId.mp4"';
  //       print("attachLogo $attachLogo created short video");
  //       fFmpeg
  //           .executeAsync(attachLogo, (e) {})
  //           .then((value) => print("rc value data $value"));
  //     } else {
  //       // checkAlbumAvailable = false;
  //       // print("videopath not match $albumId path $path  ");
  //     }
  //   }
  //   // File videoinput =
  //   //     File('/storage/emulated/0/LittlestShortVideo/video$albumId.mp4');
  // }

  void getAlbumContent(albumId, var childId) async {
    await ApiRepository().getUserChildContentByAlbumID(albumId).then((value) {
      if (value != null) {
        controller.updateuserChildAlbumContent(null);
        var jsonData = jsonDecode(value);

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            UserChildAlbumContent userChildAlbumContent =
                UserChildAlbumContent.fromJson(jsonData);

            print(
                "userChildAlbumContent ${userChildAlbumContent.data.toList()}");
            //  createShortVideo(userChildAlbumContent, albumId, childId);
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

    _promptPermissionSetting();
    checkVideoDirectory();
    getFollowers();
    getChildrens();
    //getAllSearchUsers();
    Future.delayed(Duration(milliseconds: 50)).then((v) {
      controller.updatefirstVisit(false);
    });
    getUsersAlbums();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context);
    return WillPopScope(
      onWillPop: () => Constant.applicationExit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          toolbarHeight: 80,
          bottomOpacity: 0,
          automaticallyImplyLeading: true,
          actions: [
            // IconButton(
            //   splashRadius: 22,
            //   constraints: const BoxConstraints(maxWidth: 40),
            //   onPressed: () {
            //     // Get.toNamed("/Favorites");
            //     Overlay.of(context)!.insert(loader!);
            //     getFollowersRequest(loader);
            //   },
            //   alignment: Alignment.centerLeft,
            //   visualDensity: VisualDensity.comfortable,
            //   icon:
            //       const Image(image: AssetImage("assets/images/followers.png")),
            // ),
            GestureDetector(
              onTap: () {
                Overlay.of(context)!.insert(loader!);
                getFollowersRequest(loader);
              },
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image(
                    image: AssetImage("assets/images/followers.png"),
                    height: 20,
                    width: 25,
                  ),
                  Obx(() {
                    return Positioned(
                      left: 19.5,
                      bottom: 45,
                      child: Text(
                        controller.followerRequest.value.followerRequest
                                ?.userRequest.length
                                .toString() ??
                            '',
                        style: TextStyle(
                          color: Color(0xFF6790D3),
                          fontSize: 14,
                        ),
                      ),
                    );
                  })
                ],
              ),
            ),

            IconButton(
              splashRadius: 22,
              constraints: const BoxConstraints(maxWidth: 40),
              onPressed: () {
                // Get.toNamed("/Favorites");
                Overlay.of(context)!.insert(loader!);
                getUSerFavouriteAlbums(loader);
              },
              alignment: Alignment.centerLeft,
              visualDensity: VisualDensity.comfortable,
              icon: const Image(image: AssetImage("assets/images/Fav.png")),
            ),
          ],
          leading: Container(
            height: 70,
            // color: Colors.amber,
            alignment: Alignment.centerRight,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                IconButton(
                  splashRadius: 25,
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    Overlay.of(context)!.insert(loader!);
                    searchUser(context, loader);
                  },
                  icon: const CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.transparent,
                    child:
                        Image(image: AssetImage("assets/images/AddChild.png")),
                  ),
                ),
                const Text("",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Color(0xFF818181),
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.w400,
                        letterSpacing: 1,
                        fontSize: 14))
              ],
            ),
          ),
          title: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.65,
                height: 70,
                child: Obx(() {
                  return ListView.builder(
                      itemCount: controller
                              .userChildrens.value.userChildrens?.length ??
                          0,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, indexing) {
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 5),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              CircleAvatar(
                                radius: 24,
                                backgroundImage:
                                    AssetImage("assets/images/Circle.png"),
                                child: CircleAvatar(
                                  backgroundColor: Colors.transparent,
                                  foregroundImage: getImagesWidget(controller
                                      .userChildrens
                                      .value
                                      .userChildrens?[indexing]
                                      .icon),
                                ),
                              ),
                              Text(
                                  "${controller.userChildrens.value.userChildrens?[indexing].name.toString()}",
                                  textAlign: TextAlign.center,
                                  softWrap: true,
                                  style: TextStyle(
                                      color: Color(0xFF818181),
                                      fontFamily: "Montserrat",
                                      fontWeight: FontWeight.w400,
                                      //letterSpacing: 1,
                                      fontSize: 12))
                            ],
                          ),
                        );
                      });
                })),
          ),
        ),
        body: ListView(
          shrinkWrap: true,
          children: [
            Obx(() {
              return (controller.firstVisitd.value.firstVisit == false)
                  ? SizedBox(
                      height: height,
                      width: width,
                      // color: Colors.yellow,
                      child: Center(
                          child: Material(
                        color: Theme.of(context).primaryColor.withOpacity(0),
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            backgroundColor: Color(0xFF6790D3),
                          ),
                        ),
                      )),
                    )
                  : (controller.albumDetail.value.albumDetail!.isEmpty ==
                              true &&
                          controller.firstVisitd.value.firstVisit == true)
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Obx(() {
                              return Visibility(
                                visible: controller.photoStory.value.photoStory
                                        ?.isNotEmpty ==
                                    true,
                                child: Container(
                                  //color: Colors.red,
                                  height: height * 0.3,
                                  width: width * 0.98,
                                  padding: EdgeInsets.symmetric(vertical: 2),
                                  child: ListView.builder(
                                      physics: BouncingScrollPhysics(),
                                      scrollDirection: Axis.horizontal,
                                      shrinkWrap: true,
                                      itemCount: int.parse(controller.photoStory
                                              .value.photoStory?.length
                                              .toString() ??
                                          ''),
                                      itemBuilder: ((context, index) {
                                        return InkWell(
                                          onTap: () {
                                            Get.toNamed("/ShowStoryView",
                                                parameters: {
                                                  "index": index.toString()
                                                });
                                          },
                                          child: Container(
                                              margin: EdgeInsets.symmetric(
                                                  horizontal: 5),
                                              // color: Colors.green,
                                              foregroundDecoration:
                                                  BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  20)),
                                                      color: Colors.black12
                                                          .withOpacity(0.05)),
                                              decoration: BoxDecoration(
                                                  //color: Colors.green,

                                                  borderRadius:
                                                      BorderRadius.all(
                                                          Radius.circular(20))),
                                              width: width * 0.4,
                                              child: Obx(() {
                                                return ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                          Radius.circular(20)),
                                                  child: Stack(
                                                    fit: StackFit.expand,
                                                    children: [
                                                      getImages(
                                                          '${controller.photoStory.value.photoStory?[index].content.first.toString()}'),
                                                      Align(
                                                        alignment: Alignment
                                                            .bottomCenter,
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                      .symmetric(
                                                                  vertical: 5),
                                                          child: Obx(() {
                                                            return Column(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .end,
                                                              children: [
                                                                Text(
                                                                    "${controller.photoStory.value.photoStory?[index].agoDate.toString()} Today",
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .white,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontSize:
                                                                          16,
                                                                      fontFamily:
                                                                          "Montserrat",
                                                                      letterSpacing:
                                                                          0.5,

                                                                      //letterSpacing: 0.5,
                                                                    )),
                                                                Text(
                                                                    "${controller.photoStory.value.photoStory?[index].creationdate.toString()}",
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .white,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontSize:
                                                                          16,
                                                                      fontFamily:
                                                                          "Montserrat",
                                                                      letterSpacing:
                                                                          0.5,

                                                                      //letterSpacing: 0.5,
                                                                    )),
                                                              ],
                                                            );
                                                          }),
                                                        ),
                                                      ),
                                                      Align(
                                                        alignment:
                                                            Alignment.topRight,
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(4.0),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .end,
                                                            children: [
                                                              CircleAvatar(
                                                                radius: 18,
                                                                backgroundImage:
                                                                    AssetImage(
                                                                        "assets/images/Circle.png"),
                                                                child:
                                                                    CircleAvatar(
                                                                  radius: 16,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .transparent,
                                                                  foregroundImage: getImagesWidget(controller
                                                                      .photoStory
                                                                      .value
                                                                      .photoStory?[
                                                                          index]
                                                                      .icon),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              })),
                                        );
                                      })),
                                  margin: EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 5),
                                ),
                              );
                            }),
                            Obx(() {
                              return ListView.builder(
                                  physics: const ScrollPhysics(),
                                  addAutomaticKeepAlives: true,
                                  shrinkWrap: true,
                                  itemCount: controller.albumDetail.value
                                          .albumDetail?.length ??
                                      0,
                                  itemBuilder: ((context, index) {
                                    return Container(
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 4, horizontal: 10),
                                        //height: height * 0.75,
                                        width: width,
                                        child: Column(children: [
                                          ListTile(
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: 5,
                                                      vertical: 0),
                                              minVerticalPadding: 0,
                                              visualDensity:
                                                  VisualDensity.comfortable,
                                              minLeadingWidth: 10,
                                              horizontalTitleGap: 10,
                                              leading: CircleAvatar(
                                                backgroundColor:
                                                    Colors.transparent,
                                                foregroundImage:
                                                    getImagesWidget(controller
                                                        .albumDetail
                                                        .value
                                                        .albumDetail?[index]
                                                        .icon),
                                              ),
                                              title: Text(
                                                "${controller.albumDetail.value.albumDetail?[index].childName.capitalizeFirst} (${controller.albumDetail.value.albumDetail?[index].oldDate.toString()})",
                                                style: TextStyle(
                                                  color: Color(0xFF6790D3),
                                                  fontFamily: "Montserrat",
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              subtitle: Text(
                                                "Upload By : ${controller.albumDetail.value.albumDetail?[index].userName.capitalizeFirst}",
                                                style: const TextStyle(
                                                  //color: Color(0xFF818181),
                                                  fontFamily: "Montserrat",
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              trailing: Container(
                                                // color: Colors.red,
                                                margin:
                                                    EdgeInsets.only(bottom: 15),
                                                child: Text(
                                                    "${controller.albumDetail.value.albumDetail?[index].date.toString() ?? "........"} ",
                                                    style: TextStyle(
                                                      fontFamily: "Montserrat",
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      letterSpacing: 0.5,
                                                    )),
                                              )),
                                          InkWell(
                                            onTap: () {
                                              Overlay.of(context)!
                                                  .insert(loader!);

                                              getUserChildAlbumById(
                                                  controller.albumDetail.value
                                                      .albumDetail?[index].id
                                                      .toString(),
                                                  controller.albumDetail.value
                                                      .albumDetail?[index].date
                                                      .toString(),
                                                  userchildAlbum
                                                      ?.data?[index].oldDate
                                                      .toString(),
                                                  controller
                                                              .albumDetail
                                                              .value
                                                              .albumDetail?[
                                                                  index]
                                                              .description
                                                              .toString() ==
                                                          "null"
                                                      ? ""
                                                      : controller
                                                          .albumDetail
                                                          .value
                                                          .albumDetail?[index]
                                                          .description
                                                          .toString(),
                                                  controller
                                                      .albumDetail
                                                      .value
                                                      .albumDetail?[index]
                                                      .postType
                                                      .toString(),
                                                  controller
                                                      .albumDetail
                                                      .value
                                                      .albumDetail?[index]
                                                      .isLike,
                                                  controller.albumDetail.value
                                                      .albumDetail?[index].like,
                                                  controller
                                                      .albumDetail
                                                      .value
                                                      .albumDetail?[index]
                                                      .commentCount);
                                            },
                                            child: Card(
                                              elevation: 1,
                                              shape:
                                                  const RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  8))),
                                              margin: const EdgeInsets.all(0),
                                              child: Container(
                                                  //height: height * 0.4,

                                                  width: width,
                                                  // color: Colors.orange,
                                                  padding: EdgeInsets.all(2),
                                                  child: Column(
                                                      // mainAxisAlignment:
                                                      //     MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        FutureBuilder(
                                                            future: getMultiImageViewListData(
                                                                controller
                                                                    .albumDetail
                                                                    .value
                                                                    .albumDetail?[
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
                                                                          .albumDetail
                                                                          .value
                                                                          .albumDetail?[
                                                                              index]
                                                                          .content_count,
                                                                      width,
                                                                      data.data,
                                                                      loader,
                                                                      controller
                                                                          .albumDetail
                                                                          .value
                                                                          .albumDetail?[
                                                                              index]
                                                                          .id
                                                                          .toString(),
                                                                      controller
                                                                          .albumDetail
                                                                          .value
                                                                          .albumDetail?[
                                                                              index]
                                                                          .date
                                                                          .toString(),
                                                                      controller
                                                                          .albumDetail
                                                                          .value
                                                                          .albumDetail?[
                                                                              index]
                                                                          .oldDate
                                                                          .toString(),
                                                                      controller.albumDetail.value.albumDetail?[index].contentsDetail.toString() ==
                                                                              "null"
                                                                          ? ""
                                                                          : controller
                                                                              .albumDetail
                                                                              .value
                                                                              .albumDetail?[
                                                                                  index]
                                                                              .description
                                                                              .toString(),
                                                                      height,
                                                                      controller
                                                                          .albumDetail
                                                                          .value
                                                                          .albumDetail?[
                                                                              index]
                                                                          .postType,
                                                                      controller
                                                                          .albumDetail
                                                                          .value
                                                                          .albumDetail?[
                                                                              index]
                                                                          .contentsDetail,
                                                                      controller
                                                                          .albumDetail
                                                                          .value
                                                                          .albumDetail?[
                                                                              index]
                                                                          .isLike,
                                                                      controller
                                                                          .albumDetail
                                                                          .value
                                                                          .albumDetail?[
                                                                              index]
                                                                          .like,
                                                                      controller
                                                                          .albumDetail
                                                                          .value
                                                                          .albumDetail?[
                                                                              index]
                                                                          .commentCount);
                                                            }),
                                                        Container(
                                                          // color: Colors.green,
                                                          margin: EdgeInsets
                                                              .symmetric(
                                                                  vertical: 2),
                                                          //height: height * 0.02,
                                                          width: width * 0.95,
                                                          child: Text(
                                                              "${controller.albumDetail.value.albumDetail?[index].description.toString() == "null" ? "" : controller.albumDetail.value.albumDetail?[index].description.toString()}",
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
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      5),
                                                          height: height * 0.05,
                                                          width: width * 0.95,
                                                          //color: Colors.pink,
                                                          child: (controller
                                                                      .albumDetail
                                                                      .value
                                                                      .albumDetail?[
                                                                          index]
                                                                      .postType
                                                                      .toString() ==
                                                                  "journal")
                                                              ? Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .end,
                                                                  children: [
                                                                    SizedBox(
                                                                        height: height *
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
                                                                            return onLikeButtonTapped(isLiked,
                                                                                controller.albumDetail.value.albumDetail?[index].id);
                                                                          }),
                                                                          isLiked: controller
                                                                              .albumDetail
                                                                              .value
                                                                              .albumDetail?[index]
                                                                              .isLike,
                                                                          likeCount:
                                                                              int.parse(controller.albumDetail.value.albumDetail?[index].like.toString() ?? ""),
                                                                        )),
                                                                    SizedBox(
                                                                        height: height *
                                                                            0.05,
                                                                        //color: Colors.yellow,
                                                                        child:
                                                                            Stack(
                                                                          alignment:
                                                                              Alignment.centerRight,
                                                                          children: [
                                                                            IconButton(
                                                                                onPressed: () {
                                                                                  Overlay.of(context)!.insert(loader!);
                                                                                  getUSerTimelineAlbumsComments(controller.albumDetail.value.albumDetail?[index].id, controller.albumDetail.value.albumDetail?[index].child_id);
                                                                                  print(controller.albumDetail.value.albumDetail?[index].commentCount.toString());
                                                                                  // Get.toNamed(
                                                                                  //     "/AllUserAlbum");
                                                                                },
                                                                                icon: Image(
                                                                                  image: const AssetImage("assets/images/Comment.png"),
                                                                                  alignment: Alignment.center,
                                                                                  height: height * 0.03,
                                                                                ),
                                                                                padding: const EdgeInsets.all(0)),
                                                                            Padding(
                                                                              padding: const EdgeInsets.only(left: 42),
                                                                              child: Text(controller.albumDetail.value.albumDetail?[index].commentCount.toString() ?? "", style: TextStyle(color: Color(0xFF818181), fontFamily: "Montserrat", fontWeight: FontWeight.w400, fontSize: 15)),
                                                                            )
                                                                          ],
                                                                        )),
                                                                    // SizedBox(
                                                                    //     height: height *
                                                                    //         0.05,
                                                                    //     // color: Colors.blueAccent,
                                                                    //     child: IconButton(
                                                                    //         onPressed: () {
                                                                    //           Get.defaultDialog(
                                                                    //               barrierDismissible: false,
                                                                    //               radius: 10,
                                                                    //               contentPadding: EdgeInsets.all(0),
                                                                    //               actions: [
                                                                    //                 Container(
                                                                    //                   margin: EdgeInsets.all(5),
                                                                    //                   child: Row(
                                                                    //                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                    //                     children: [
                                                                    //                       FlatButton(
                                                                    //                           onPressed: () {
                                                                    //                             Get.back();
                                                                    //                             Overlay.of(context)!.insert(loader!);
                                                                    //                             albumDelete(controller.albumDetail.value.albumDetail?[index].id, controller.albumDetail.value.albumDetail?[index].child_id);
                                                                    //                           },
                                                                    //                           child: Text(
                                                                    //                             "YES",
                                                                    //                             style: TextStyle(color: Color(0xFF818181), fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 1, fontSize: 18),
                                                                    //                           )),
                                                                    //                       FlatButton(
                                                                    //                           onPressed: () {
                                                                    //                             Get.back();
                                                                    //                           },
                                                                    //                           child: Text(
                                                                    //                             "NO",
                                                                    //                             style: TextStyle(color: Color(0xFF818181), fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 1, fontSize: 18),
                                                                    //                           ))
                                                                    //                     ],
                                                                    //                   ),
                                                                    //                 )
                                                                    //               ],
                                                                    //               titlePadding: EdgeInsets.all(0),
                                                                    //               title: "",
                                                                    //               content: Container(
                                                                    //                 //color: Colors.yellow,
                                                                    //                 // height: constraints
                                                                    //                 //         .maxHeight *
                                                                    //                 //     0.15,
                                                                    //                 // width: constraints
                                                                    //                 //         .maxWidth *
                                                                    //                 //     0.9,
                                                                    //                 child: Column(
                                                                    //                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                    //                   children: [
                                                                    //                     Container(
                                                                    //                       // color:
                                                                    //                       // Colors.pink,
                                                                    //                       // width: constraints
                                                                    //                       //         .maxWidth *
                                                                    //                       //     0.7,
                                                                    //                       child: FittedBox(
                                                                    //                         child: Text(
                                                                    //                           "Are you sure want to delete?",
                                                                    //                           style: TextStyle(color: Color(0xFF6790D3), fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 1, fontSize: 18),
                                                                    //                         ),
                                                                    //                       ),
                                                                    //                     )
                                                                    //                   ],
                                                                    //                 ),
                                                                    //               ));
                                                                    //         },
                                                                    //         icon: Image(
                                                                    //           image: AssetImage("assets/images/delete.png"),
                                                                    //           alignment: Alignment.center,
                                                                    //           height: height * 0.03,
                                                                    //         ),
                                                                    //         padding: EdgeInsets.all(0))),
                                                                  ],
                                                                )
                                                              : Row(
                                                                  children: [
                                                                    Expanded(
                                                                      child: SizedBox(
                                                                          height: height * 0.05,
                                                                          //color: Colors.blue,
                                                                          child: LikeButton(
                                                                            // isLiked: controller
                                                                            //     .albumDetail
                                                                            //     .value
                                                                            //     .albumDetail?[
                                                                            //         index]
                                                                            //     .isLike,
                                                                            onTap:
                                                                                ((isLiked) {
                                                                              return onLikeButtonTapped(isLiked, controller.albumDetail.value.albumDetail?[index].id);
                                                                            }),
                                                                            isLiked:
                                                                                controller.albumDetail.value.albumDetail?[index].isLike,
                                                                            likeCount:
                                                                                int.parse(controller.albumDetail.value.albumDetail?[index].like.toString() ?? ""),
                                                                          )),
                                                                    ),
                                                                    Expanded(
                                                                      child: SizedBox(
                                                                          height: height * 0.05,
                                                                          //color: Colors.yellow,
                                                                          child: Stack(
                                                                            alignment:
                                                                                Alignment.center,
                                                                            children: [
                                                                              IconButton(
                                                                                  onPressed: () {
                                                                                    Overlay.of(context)!.insert(loader!);
                                                                                    getUSerTimelineAlbumsComments(controller.albumDetail.value.albumDetail?[index].id, controller.albumDetail.value.albumDetail?[index].child_id);
                                                                                    print(controller.albumDetail.value.albumDetail?[index].commentCount.toString());
                                                                                    // Get.toNamed(
                                                                                    //     "/AllUserAlbum");
                                                                                  },
                                                                                  icon: Image(
                                                                                    image: const AssetImage("assets/images/Comment.png"),
                                                                                    alignment: Alignment.center,
                                                                                    height: height * 0.03,
                                                                                  ),
                                                                                  padding: const EdgeInsets.all(0)),
                                                                              Padding(padding: const EdgeInsets.only(left: 42), child: Text(controller.albumDetail.value.albumDetail?[index].commentCount.toString() ?? "", style: TextStyle(color: Color(0xFF818181), fontFamily: "Montserrat", fontWeight: FontWeight.w400, fontSize: 12)))
                                                                            ],
                                                                          )),
                                                                    ),
                                                                    Expanded(
                                                                      child: SizedBox(
                                                                          height: height * 0.05,
                                                                          //color: Colors.deepPurple,
                                                                          child: IconButton(
                                                                              onPressed: () {
                                                                                // print(controller
                                                                                //     .albumDetail
                                                                                //     .value
                                                                                //     .albumDetail?[index]
                                                                                //     .contentsDetail);
                                                                                // Share.shareFilesWithResult(paths)
                                                                                //     Share.shareFiles(paths)
                                                                                Share.share("${controller.albumDetail.value.albumDetail?[index].share.toString()}");
                                                                              },
                                                                              icon: Image(
                                                                                image: const AssetImage("assets/images/Share.png"),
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
                                                                          child: (controller.albumDetail.value.albumDetail?[index].isFavourite == false)
                                                                              ? IconButton(
                                                                                  onPressed: () {
                                                                                    Overlay.of(context)!.insert(loader!);
                                                                                    // controller
                                                                                    //     .updateaddToFav("Inactive");
                                                                                    albumAddToFav(controller.albumDetail.value.albumDetail?[index].id, controller.albumDetail.value.albumDetail?[index].child_id);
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
                                                                                    albumRemoveToFav(controller.albumDetail.value.albumDetail?[index].id, controller.albumDetail.value.albumDetail?[index].child_id);
                                                                                  },
                                                                                  icon: Image(
                                                                                    image: const AssetImage("assets/images/FavActive.png"),
                                                                                    alignment: Alignment.center,
                                                                                    height: height * 0.03,
                                                                                  ),
                                                                                  padding: const EdgeInsets.all(0))),
                                                                    ),
                                                                    // Expanded(
                                                                    //   child: Container(
                                                                    //       height: height * 0.05,
                                                                    //       // color: Colors.green,
                                                                    //       child: IconButton(
                                                                    //           onPressed: () {
                                                                    //             controller.updateuserChildAlbumvisiblitySelected(controller.albumDetail.value.albumDetail?[index].visible.toString());
                                                                    //             Get.bottomSheet(BottomSheet(
                                                                    //                 enableDrag: false,
                                                                    //                 onClosing: () {},
                                                                    //                 builder: (cnt) {
                                                                    //                   return Container(
                                                                    //                       color: Colors.white,
                                                                    //                       width: width,
                                                                    //                       height: height * 0.4,
                                                                    //                       child: ListView.builder(
                                                                    //                           shrinkWrap: true,
                                                                    //                           itemCount: visiblityAccess.length,
                                                                    //                           itemBuilder: (cnt, visiblityindex) {
                                                                    //                             return Obx(() {
                                                                    //                               return RadioListTile(
                                                                    //                                 contentPadding: EdgeInsets.zero,
                                                                    //                                 isThreeLine: false,
                                                                    //                                 visualDensity: VisualDensity.comfortable,
                                                                    //                                 groupValue: controller.visiblitySelected.value.visiblitySelected.toString(),
                                                                    //                                 subtitle: Text(visiblityAccess[visiblityindex].description.toString(),
                                                                    //                                     style: TextStyle(
                                                                    //                                       color: Color(0xFF818181),
                                                                    //                                       fontFamily: "Montserrat",
                                                                    //                                       fontWeight: FontWeight.w600,
                                                                    //                                       letterSpacing: 1,
                                                                    //                                     )),
                                                                    //                                 title: Text(visiblityAccess[visiblityindex].title.toString(), //818181
                                                                    //                                     style: TextStyle(
                                                                    //                                       color: Color(0xFF6790D3),
                                                                    //                                       fontFamily: "Montserrat",
                                                                    //                                       fontWeight: FontWeight.w600,
                                                                    //                                       letterSpacing: 1,
                                                                    //                                     )),
                                                                    //                                 value: visiblityAccess[visiblityindex].value.toString(),
                                                                    //                                 activeColor: Colors.blue,
                                                                    //                                 onChanged: (value) {
                                                                    //                                   Get.back();

                                                                    //                                   controller.updateuserChildAlbumvisiblitySelected(value);
                                                                    //                                   print(controller.albumDetail.value.albumDetail?[index].id);
                                                                    //                                   Overlay.of(context)!.insert(loader!);
                                                                    //                                   albumVisiblityChange(controller.albumDetail.value.albumDetail?[index].id, controller.visiblitySelected.value.visiblitySelected.toString());

                                                                    //                                   //print(selectAnswers.toString());
                                                                    //                                 },
                                                                    //                               );
                                                                    //                               ;
                                                                    //                             });
                                                                    //                           }));
                                                                    //                 })).then((value) {
                                                                    //               print(value);
                                                                    //             });
                                                                    //           },
                                                                    //           icon: Image(
                                                                    //             image: AssetImage("assets/images/Hide.png"),
                                                                    //             alignment: Alignment.center,
                                                                    //             height: height * 0.03,
                                                                    //           ),
                                                                    //           padding: EdgeInsets.all(0))),
                                                                    // ),
                                                                    // Expanded(
                                                                    //   child: Container(
                                                                    //       height: height * 0.05,
                                                                    //       // color: Colors.blueAccent,
                                                                    //       child: IconButton(
                                                                    //           onPressed: () {
                                                                    //             Get.defaultDialog(
                                                                    //                 barrierDismissible: false,
                                                                    //                 radius: 10,
                                                                    //                 contentPadding: EdgeInsets.all(0),
                                                                    //                 actions: [
                                                                    //                   Container(
                                                                    //                     margin: EdgeInsets.all(5),
                                                                    //                     child: Row(
                                                                    //                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                    //                       children: [
                                                                    //                         FlatButton(
                                                                    //                             onPressed: () {
                                                                    //                               Get.back();
                                                                    //                               Overlay.of(context)!.insert(loader!);
                                                                    //                               albumDelete(controller.albumDetail.value.albumDetail?[index].id, controller.albumDetail.value.albumDetail?[index].child_id);
                                                                    //                             },
                                                                    //                             child: Text(
                                                                    //                               "YES",
                                                                    //                               style: TextStyle(color: Color(0xFF818181), fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 1, fontSize: 18),
                                                                    //                             )),
                                                                    //                         FlatButton(
                                                                    //                             onPressed: () {
                                                                    //                               Get.back();
                                                                    //                             },
                                                                    //                             child: Text(
                                                                    //                               "NO",
                                                                    //                               style: TextStyle(color: Color(0xFF818181), fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 1, fontSize: 18),
                                                                    //                             ))
                                                                    //                       ],
                                                                    //                     ),
                                                                    //                   )
                                                                    //                 ],
                                                                    //                 titlePadding: EdgeInsets.all(0),
                                                                    //                 title: "",
                                                                    //                 content: Container(
                                                                    //                   //color: Colors.yellow,
                                                                    //                   // height: constraints
                                                                    //                   //         .maxHeight *
                                                                    //                   //     0.15,
                                                                    //                   // width: constraints
                                                                    //                   //         .maxWidth *
                                                                    //                   //     0.9,
                                                                    //                   child: Column(
                                                                    //                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                    //                     children: [
                                                                    //                       Container(
                                                                    //                         // color:
                                                                    //                         // Colors.pink,
                                                                    //                         // width: constraints
                                                                    //                         //         .maxWidth *
                                                                    //                         //     0.7,
                                                                    //                         child: FittedBox(
                                                                    //                           child: Text(
                                                                    //                             "Are you sure want to delete?",
                                                                    //                             style: TextStyle(color: Color(0xFF6790D3), fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 1, fontSize: 18),
                                                                    //                           ),
                                                                    //                         ),
                                                                    //                       )
                                                                    //                     ],
                                                                    //                   ),
                                                                    //                 ));
                                                                    //           },
                                                                    //           icon: Image(
                                                                    //             image: AssetImage("assets/images/delete.png"),
                                                                    //             alignment: Alignment.center,
                                                                    //             height: height * 0.03,
                                                                    //           ),
                                                                    //           padding: EdgeInsets.all(0))),
                                                                    // ),
                                                                  ],
                                                                ),
                                                        ),
                                                      ])),
                                            ),
                                          ),
                                        ]));
                                    //color: Colors.green,)
                                  }));
                            })
                          ],
                        );
            }),
            SizedBox(
              height: 100,
            )
          ],
        ),
        bottomNavigationBar: bottomAppBar(1),
        // floatingActionButton: SpeedDial(
        //   closedForegroundColor: Colors.white,
        //   openForegroundColor: Colors.white,
        //   closedBackgroundColor: Colors.white,
        //   openBackgroundColor: Colors.white,

        //   //  labelsStyle: /* Your label TextStyle goes here */,
        //   labelsBackgroundColor: Colors.white,
        //   // controller: /* Your custom animation controller goes here */,
        //   speedDialChildren: <SpeedDialChild>[
        //     SpeedDialChild(
        //       child: Image(
        //         image: const AssetImage("assets/images/Photos.png"),
        //         alignment: Alignment.center,
        //         height: height * 0.03,
        //       ),
        //       foregroundColor: Colors.white,
        //       backgroundColor: const Color(0xFFFFA02F),
        //       label: 'Create Short Video',
        //       onPressed: () {
        //         Get.toNamed("/GalleryMultiImages");
        //       },
        //     ),
        //     //  Your other SpeedDialChildren go here.
        //   ],
        //   child: const Icon(Icons.add, size: 30, color: Color(0xFF8AB6FF)),
        // ),
      ),
    );
  }
}
