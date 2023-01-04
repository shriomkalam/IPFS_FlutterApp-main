import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui';
import 'package:audioplayers/audioplayers.dart';
import 'package:chip_list/chip_list.dart';
import 'package:collection/collection.dart';
import 'package:dart_ipify/dart_ipify.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_ffmpeg/completed_ffmpeg_execution.dart';
import 'package:flutter_ffmpeg/flutter_ffmpeg.dart';
import 'package:flutter_masonry_view/flutter_masonry_view.dart';
import 'package:flutter_video_info/flutter_video_info.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/BackgroundServices/ShortVideoGenerate.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:ipfs_family_album/TimelineUser/ShortVideoYearImage.dart';
import 'package:ipfs_family_album/TimelineUser/uploadAlbum/AccessVisiblity.dart';
import 'package:jiffy/jiffy.dart';
import 'package:like_button/like_button.dart';
import 'package:multi_image_layout/multi_image_layout.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:search_page/search_page.dart';
import 'package:share_plus/share_plus.dart';
import 'package:simple_speed_dial/simple_speed_dial.dart';
import 'package:video_player/video_player.dart';

import '../../../Constant/ConstantDetail.dart';
import '../Api_Repository/ApiRepository.dart';
import '../Constant/ImageCollage/src/models/image.dart';
import '../Constant/ImageCollage/src/models/image_source.dart';
import '../Constant/ImageCollage/src/widgets/collaged_widget.dart';
import '../Constant/LoaderClass.dart';
import '../Constant/flutter_datetime_picker/flutter_datetime_picker.dart';
import '../Constant/flutter_datetime_picker/src/i18n_model.dart';
import '../Homepage/DynamicSection/AllSearchUsers/AllSearchUsers.dart';
import '../Homepage/DynamicSection/UserDetail/SearchUser.dart';
import '../UserProfile/UserProfileResponse.dart';
import '../VoiceMessanger/Voice_message.dart';
import '../main.dart';
import 'AlbumImages/UserChildAlbumContent.dart';
import 'ChildUploadedFiles/ChildUploadedFiles.dart';
import 'ChildrenProfile/ChildProfileDetail.dart';
import 'FavoriteAlbums/FavoriteAlbums.dart';
import 'TimeCapsule/ChildLetters.dart';
import 'UserAlbumComments/UserAlbumComments.dart';
import 'UserChildrens/UserChildrens.dart';
import 'UsersChildAlbums/UserChildAlbum.dart';

import 'package:network_to_file_image/network_to_file_image.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

class UserTimeline extends StatefulWidget {
  const UserTimeline({Key? key}) : super(key: key);

  @override
  State<UserTimeline> createState() => _UserTimelineState();
}

Directory? appDocsDir;

class _UserTimelineState extends State<UserTimeline> {
  int tag = 1;
  UsersChildAlbums? userchildAlbum;
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  bool visible = false;
  FlickManager? flickManager;
  OverlayEntry? loader;
  MyController controller = Get.put(MyController());
  VideoPlayerController? videoPlayerController;
  DateTime? _lastQuitTime;

  File fileFromDocsDir(String filename) {
    // log("filename $filename  and appDocsDir!.path ${appDocsDir!.path}");
    String pathName = path.join(
        appDocsDir!.path, filename.toString().split("/").last.toString());
    return File(pathName);
  }

  void clearOldDetail() {
    controller.batchSelectId.update((v) {
      v?.batchSelectId?.clear();
    });
    controller.batchIsSelect.update((v) {
      v?.batchIsSelect?.clear();
    });
    controller
        .updatebatchIsSelect(controller.albumDetail.value.albumDetail?.length);
  }

  void getUSerTimelineAlbums(var id) {
    controller.updatebatchIsSelect(0);
    print("my user child id is :- $id");
    ApiRepository().getUserChildAlbums(id).then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            if (jsonData['data'].isNotEmpty == true) {
              log("userchildAlbum ${value}");

              userchildAlbum = UsersChildAlbums.fromJson(jsonData);
              controller.updatealbumDetail(userchildAlbum?.data ?? []);

              controller.updatebatchIsSelect(
                  int.parse(userchildAlbum?.data?.length.toString() ?? ''));
            } else {
              userchildAlbum = UsersChildAlbums.fromJson(jsonData);
              controller.updatealbumDetail(userchildAlbum?.data ?? []);

              controller.updatebatchIsSelect(0);
              controller.updatefirstVisit(true);
            }
            if (userchildAlbum?.data?.isNotEmpty == true) {
              var random =
                  math.Random().nextInt(userchildAlbum?.data?.length ?? 0);
              print(
                  "element at ${userchildAlbum?.data?[random].contentsDetail?.take(1).single.url}");
              Shared.pref?.setString(
                  "randomImage",
                  userchildAlbum?.data?[random].contentsDetail
                          ?.take(1)
                          .single
                          .url
                          .toString() ??
                      '');
              // print(
              //     "element at particular image ${userchildAlbum?.data?.elementAt(math.Random().nextInt(userchildAlbum?.data?.first.content_count)).contentsDetail?.elementAt(math.Random().nextInt(userchildAlbum?.data?.first.content_count)).albumId} ");

            }
            Loader.hideLoader(loader!);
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
              print("response ${jsonData.toString()}");
              UsersFavouriteAlbums userFavAlbum =
                  UsersFavouriteAlbums.fromJson(jsonData);
              controller.updatefavouriteAlbumDetail(userFavAlbum);

              Get.toNamed("/UserFavouriteAlbums")?.then((value) =>
                  getUSerTimelineAlbums(Shared.pref?.getString("childId")));
            } else {
              UsersFavouriteAlbums userFavAlbum =
                  UsersFavouriteAlbums.fromJson(jsonData);
              controller.updatefavouriteAlbumDetail(userFavAlbum);
              Get.toNamed("/UserFavouriteAlbums")?.then((value) =>
                  getUSerTimelineAlbums(Shared.pref?.getString("childId")));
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

  void getChildrens() {
    controller.updateuserChildrensDelete();
    ApiRepository().getUserChilds().then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            UserChildrens userchildrens = UserChildrens.fromJson(jsonData);
            log("children detail ${value}");
            if (Get.parameters['getAlbumById'] == null) {
              Shared.get().then((sharedPreference) {
                if (Shared.pref?.getString("childId") != null &&
                    Shared.pref?.getString("childName") != null &&
                    Shared.pref?.getString("type") != null &&
                    Shared.pref?.getString("id") != null) {
                  Shared.pref?.setString("childName",
                      "${Shared.pref?.getString("childName")}"); //type
                  Shared.pref
                      ?.setString("type", "${Shared.pref?.getString("type")}");
                  Shared.pref
                      ?.setString("id", "${Shared.pref?.getString("id")}");

                  Shared.pref?.setBool(
                      "permission",
                      userchildrens.data
                          .singleWhere((element) =>
                              element.id ==
                              int.parse(
                                  Shared.pref?.getString("id").toString() ??
                                      ""))
                          .edit_option);
                  Shared.pref?.setString(
                      "icon",
                      userchildrens.data
                          .singleWhere((element) =>
                              element.id ==
                              int.parse(
                                  Shared.pref?.getString("id").toString() ??
                                      ""))
                          .icon);
                  Future.delayed(Duration(milliseconds: 100))
                      .then((value) => setState(() {}));
                  getUSerTimelineAlbums(Shared.pref?.getString("childId"));
                } else {
                  print(
                      "child is not available ${userchildrens.data.toList().isEmpty}");

                  if (userchildrens.data.toList().isEmpty) {
                    //Constant.showSnackbar(msg: "Add New Child");
                  } else {
                    Shared.pref?.setString("childId",
                        "${userchildrens.data[0].childs_id.toString()}");
                    Shared.pref?.setString("childName",
                        "${userchildrens.data[0].name.toString()}");
                    Shared.pref?.setString(
                        "type", "${userchildrens.data[0].type.toString()}");
                    Shared.pref?.setString(
                        "id", "${userchildrens.data[0].id.toString()}");
                    Shared.pref?.setBool(
                        "permission", userchildrens.data[0].edit_option);

                    Shared.pref?.setString("icon", userchildrens.data[0].icon);
                    Future.delayed(Duration(milliseconds: 100))
                        .then((value) => setState(() {}));
                    getUSerTimelineAlbums(Shared.pref?.getString("childId"));
                  }
                }
              });
            }

            controller.updateuserChildrens(userchildrens.data);
            controller.updatelengthChecked(userchildrens.data.length);
            // List childId = [];
            // childId.clear();
            // for (var i = 0;
            //     i < int.parse(userchildrens.data.length.toString());
            //     i++) {
            //   childId.add(userchildrens.data[i].childs_id);
            // }
            // // getShortVideoImages uncomment it after api done

          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  Future<UserChildAlbumContent?> getAlbumContent(albumId) async {
    var value = await ApiRepository().getUserChildContentByAlbumID(albumId);
    UserChildAlbumContent? userChildAlbumContent;

    if (value != null) {
      // controller.updateuserChildAlbumContent(null);
      var jsonData = jsonDecode(value);
      log(value.toString());
      if (jsonData['message'].toString() == "Unauthenticated.") {
        Get.offAllNamed("/Login");
      } else {
        if (jsonData['status'] == 200 && jsonData['success'] == true) {
          Loader.hideLoader(loader!);
          userChildAlbumContent = UserChildAlbumContent.fromJson(jsonData);
          // controller.updateuserChildAlbumContent(userChildAlbumContent);

          return userChildAlbumContent;
        }
      }
    }
    return userChildAlbumContent;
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
        log(value.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Loader.hideLoader(loader!);
            UserChildAlbumContent userChildAlbumContent =
                UserChildAlbumContent.fromJson(jsonData);
            controller.updateuserChildAlbumContent(userChildAlbumContent);

            if (postType.toString() == "album") {
              Get.toNamed("/TimelineUsersAlbumImages", parameters: {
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
                    print("journal particular ${getLikesJournal}");
                    if (getLikesJournal['status'] == 200 &&
                        getLikesJournal['success'] == true) {
                      Get.toNamed("/JournalDisplayAndEdit", parameters: {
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
                        getUSerTimelineAlbums(
                            Shared.pref?.getString("childId"));
                      });
                    } else {
                      Get.toNamed("/JournalDisplayAndEdit", parameters: {
                        "albumDate": "${albumDate}",
                        "albumID": "${albumID}",
                        "childTillNowDate": "${childBirthDate}",
                        "description": "${description.toString()}",
                        "isLiked": isLiked.toString(),
                        "likeCounts": likeCounts.toString(),
                        "commentCount": commentCount.toString()
                      })?.then((value) {
                        getUSerTimelineAlbums(
                            Shared.pref?.getString("childId"));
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
                        log(value.toString());
                      }
                    } else {}
                  }
                } else {}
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

//albumRemoveToFav
  void albumAddToFav(albumId, childID) {
    ApiRepository().addAlbumToFav(
        {"album_id": albumId.toString(), "action": "0"}).then((value) {
      if (value != null) {
        Loader.hideLoader(loader!);
        var jsonData = jsonDecode(value);

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            getUSerTimelineAlbums(childID.toString());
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
            getUSerTimelineAlbums(childID.toString());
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

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            getUSerTimelineAlbums(Shared.pref?.getString("childId"));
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

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);

            getUSerTimelineAlbums(childID.toString());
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

  void getChildProfile(var childId, var childType, loader) {
    controller.updateuserchildProfileDetail(null);

    ApiRepository().getChildProfile(childId, childType).then((value) {
      if (value != null) {
        Loader.hideLoader(loader);
        var jsonData = jsonDecode(value);

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            ChildProfileDetail childProfileDetail =
                ChildProfileDetail.fromJson(jsonData);
            controller.updateuserchildProfileDetail(childProfileDetail);
            Get.toNamed("/ChildAndPetsProfile",
                parameters: {"childType": childType})?.then((value) {
              Overlay.of(context)!.insert(loader!);
              ApiRepository()
                  .getChildProfile(childId, childType)
                  .then((valuedata) {
                Loader.hideLoader(loader);
                if (valuedata != null) {
                  print("detail child : - ${valuedata.toString()}");
                  print(valuedata);
                  var childProfile = jsonDecode(valuedata);
                  ChildProfileDetail childProfileDetail =
                      ChildProfileDetail.fromJson(childProfile);
                  controller.updateuserchildProfileDetail(childProfileDetail);

                  Shared.pref?.setBool(
                      "permission", childProfileDetail.childProfile.editOption);
                  setState(() {});
                } else {
                  Constant.showSnackbar(msg: "Please Retry");
                }
              });
            });
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void getChildLetters(var childId, var loader) {
    //controller.userChildrens.value.userChildrens?.clear();
    controller.updateuserchildLetters(null);
    ApiRepository().getUserChildLetters(childId).then((value) {
      Loader.hideLoader(loader);
      if (value != null) {
        var jsonData = jsonDecode(value);
        log("lettters ${jsonData.toString()}");
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            ChildLetters childLetter = ChildLetters.fromJson(jsonData);

            controller.updateuserchildLetters(childLetter);
            Get.toNamed("/Letters");
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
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

  NetworkToFileImage getImagesWidget(var url) {
    return NetworkToFileImage(
      url: "${url}",
      file: fileFromDocsDir("${url.toString()}"),
      debug: true,
    );
  }

  void getAllSearchUsers(var loader) {
    controller.updateAllSearchUsers(null);
    ApiRepository().getAllSearchUsers().then((value) {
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
                        onQueryUpdate: (userName) {},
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
                            Overlay.of(context)!.insert(this.loader!);
                            getSearchUser(user.id.toString(), this.loader);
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
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
          } else {}
        }
      } else {}
    });
  }

  void getDeviceInformation() async {
    final deviceInfoPlugin = DeviceInfoPlugin();
    final String ipv4json;
    try {
      ipv4json = await Ipify.ipv4(format: Format.TEXT);

      if (Platform.isAndroid) {
        final deviceInfo = await deviceInfoPlugin.androidInfo;
        final map = deviceInfo.toMap();

        getAcceptInvitationLink({
          "deviceName": "Android ${map['version']['release']}", //
          "deviceModel": "${map['model']}",
          "userIp": ipv4json.toString()
        });
      } else if (Platform.isIOS) {
        final deviceInfo = await deviceInfoPlugin.iosInfo;
        final map = deviceInfo.toMap();

        getAcceptInvitationLink({
          "deviceName": "${map['systemName']} ${map['systemVersion']} ", //
          "deviceModel": "${map['model']}",
          "userIp": ipv4json.toString()
        });
      }
    } catch (e) {
      if (e == null) {}
    }
  }

  //Batch Operations perform.

  void batchAlbumDateChange(var modal) {
    print("modal is that : $modal");
    ApiRepository().batchAlbumsDateChange(modal).then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value.body);
        //log(jsonData.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Loader.hideLoader(loader!);
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            controller.batchSelectId.update((v) {
              v?.batchSelectId?.clear();
            });
            controller.batchIsSelect.update((v) {
              v?.batchIsSelect?.clear();
            });

            Constant.showSnackbar(msg: jsonData['message']);

            getUSerTimelineAlbums(modal['child_id'].toString());
          } else {
            Loader.hideLoader(loader!);
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
        Loader.hideLoader(loader!);
      }
    });
  }

  void batchAlbumDelete(var modal) {
    ApiRepository().batchAlbumsDelete(modal).then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value.body);
        log(jsonData.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Loader.hideLoader(loader!);
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            controller.batchSelectId.update((v) {
              v?.batchSelectId?.clear();
            });
            controller.batchIsSelect.update((v) {
              v?.batchIsSelect?.clear();
            });

            Constant.showSnackbar(msg: jsonData['message']);

            getUSerTimelineAlbums(modal['child_id'].toString());
          } else {
            Loader.hideLoader(loader!);
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
        Loader.hideLoader(loader!);
      }
    });
  }

  void batchAlbumVisiblityChange(var modal) {
    ApiRepository().batchAlbumsVisiblityChange(modal).then((value) {
      if (value != null) {
        Loader.hideLoader(loader!);
        var jsonData = jsonDecode(value.body);
        log(jsonData.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            clearOldDetail();
            getUSerTimelineAlbums(modal['child_id'].toString());
          } else {
            Loader.hideLoader(loader!);
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
        Loader.hideLoader(loader!);
      }
    });
  }

  Future<File> getFilePath(var imgbytes1, var id, var i,
      Directory childDiretory, var childID) async {
    // Directory newPAth = Directory("${childDiretory.path}/$id/Album$id/");
    // if (await newPAth.existsSync()) {
    // } else {
    //   newPAth.create();
    // }
    File decodedimgfile =
        await File("${childDiretory.path}/$id/$i.jpg").writeAsBytes(imgbytes1);
    return decodedimgfile;
  }

  // void getUsersAlbums() async {
  //   allFiles.clear();
  //   childID.clear();
  //   albumID.clear();
  //   if ((await albumImages.exists())) {
  //     if (albumImages.listSync().isNotEmpty) {
  //       // albumImages.deleteSync(recursive: true);
  //       // albumImages.create();
  //       print("exist");
  //     }
  //   } else {
  //     print("not exist");
  //     await albumImages.create();
  //   }
  //   ApiRepository().getUserAlbums().then((value) {
  //     if (value != null) {
  //       var jsonData = jsonDecode(value);
  //       if (jsonData['message'].toString() == "Unauthenticated.") {
  //         Get.offAllNamed("/Login");
  //       } else {
  //         if (jsonData['status'] == 200 && jsonData['success'] == true) {
  //           if (jsonData['data'].isNotEmpty == true) {
  //             userchildAlbum = UsersChildAlbums.fromJson(jsonData);
  //             log("userAlbums : - ${jsonData.toString()}");
  //             userchildAlbum?.data?.forEach((album) {
  //               if ((album.postType.toString() == "album")) {
  //                 final oldAlbumDate = DateTime(
  //                     getAlbumLastYearDate("${album.date.toString()}").year,
  //                     getAlbumLastYearDate("${album.date.toString()}").month,
  //                     getAlbumLastYearDate("${album.date.toString()}").day);

  //                 final todayDate = DateTime.now();
  //                 final difference = todayDate.subtract(Duration(days: 365));
  //                 print(
  //                     "oldAlbumDate album id  ${album.id}  and created date ${album.date} oldAlbumDate $oldAlbumDate todayDate $todayDate difference ${difference.year}:${difference.month}");
  //                 if (difference.year == oldAlbumDate.year &&
  //                     difference.month == oldAlbumDate.month) {
  //                   print(
  //                       "oldAlbumDate match this albums ${album.toString()} one year : ${difference}");
  //                   print(
  //                       "oldAlbumDate  match this album : ${album.id} : childid :- ${album.child_id} ");

  //                   getAllAlbums(album.id, album.child_id);
  //                 } else {
  //                   print(
  //                       "oldAlbumDate not match this album : ${album.id} : childid :- ${album.child_id} ");
  //                 }
  //               }
  //             });

  //             Future.delayed(Duration(seconds: 5)).then((value) async {
  //               String pathName = path.join(
  //                   Directory("/storage/emulated/0/Download").path.toString(),
  //                   "audio.mp3");

  //               try {
  //                 ByteData bytes =
  //                     await rootBundle.load(soundPath); //load sound from assets
  //                 Uint8List soundbytes = bytes.buffer
  //                     .asUint8List(bytes.offsetInBytes, bytes.lengthInBytes);
  //                 File decodedimgfile =
  //                     await File(pathName).writeAsBytes(soundbytes);
  //                 sound = decodedimgfile.path.toString();
  //               } catch (e) {}

  //               Directory childDirectory = Directory('${albumImages.path}');
  //               print("childDirectory ${childDirectory.path}");
  //               videoLength = 0.0;
  //               ByteData logo =
  //                   await rootBundle.load('assets/images/AppIcon.png');
  //               Uint8List logobytes = logo.buffer
  //                   .asUint8List(logo.offsetInBytes, logo.lengthInBytes);

  //               File logofile =
  //                   await File("/storage/emulated/0/Download/logo.png")
  //                       .writeAsBytes(logobytes);

  //               List<FileSystemEntity> childs = childDirectory.listSync();
  //               for (FileSystemEntity child in childs) {
  //                 Directory childDirectory = Directory('${child.path}');
  //                 print("Child and there albums ${childDirectory.listSync()}");
  //                 List<FileSystemEntity> childAlbums =
  //                     childDirectory.listSync();
  //                 //   print("Child and there albums ${childAlbums}");

  //                 for (FileSystemEntity album in childAlbums) {
  //                   Directory childalbumDirectory = Directory('${album.path}');

  //                   List<FileSystemEntity> albumFiles =
  //                       childalbumDirectory.listSync();

  //                   videoLength = displayDurationSecond *
  //                       int.parse(
  //                           childalbumDirectory.listSync().length.toString());
  //                   childShortVideo = Directory('${childDirectory.path}/video');
  //                   for (FileSystemEntity files in albumFiles) {
  //                     if (childShortVideo?.existsSync() == true) {
  //                     } else {
  //                       childShortVideo?.createSync();
  //                     }

  //                     if (childDirectory.path
  //                             .split("/")
  //                             .skip(4)
  //                             .first
  //                             .toString() ==
  //                         files.path.split("/").skip(4).first.toString()) {
  //                       if (files.path.endsWith("video")) {
  //                       } else {
  //                         var rng = math.Random.secure();

  //                         File renameFile = File(files.path.toString());

  //                         Uint8List imgbytes1 = renameFile.readAsBytesSync();

  //                         await File(
  //                                 '${childShortVideo?.path}/${files.path.split("/").last.split(".").first}${rng.nextInt(100)}.jpg')
  //                             .writeAsBytes(imgbytes1);
  //                       }
  //                     }
  //                   }

  //                   // autoUploadShortVideo(
  //                   //     '/storage/emulated/0/LittlestShortVideo/video$albumId.mp4',
  //                   //     videoLength);

  //                 }
  //                 List<FileSystemEntity>? shortVideos =
  //                     childShortVideo?.listSync();

  //                 for (var i = 0;
  //                     i < int.parse(shortVideos?.length.toString() ?? '');
  //                     i++) {
  //                   shortVideos?[i].rename("${childShortVideo?.path}/$i.jpg");
  //                 }
  //                 //  log("Directory Checking allimages ${}");
  //                 try {
  //                   //original command

  //                   String commandExe =
  //                       '-r 1/$displayDurationSecond -framerate 1 -i "${childDirectory.path}/video/%d.jpg" -f mp3 -stream_loop -1 -i ${sound.toString()}  -movflags use_metadata_tags -s 480x320 -shortest -movflags +faststart -t ${displayDurationSecond * int.parse(Directory('${childDirectory.path}/video/').listSync().length.toString())} -c:v libx264 -preset veryslow -crf 24 "${childShortVideo?.path}/shortvideo.mp4" -stream_loop -1 -i ${logofile.path.toString()} -filter_complex "overlay=x=(main_w-overlay_w)-5:y=(main_h-overlay_h)-5,scale=1280:-1" -max_muxing_queue_size 9999';
  //                   print("childShortVideocommandExe  ${commandExe}");
  //                   // String commandExe =
  //                   //     '-r 1/$displayDurationSecond -framerate 1 -i "${childDirectory.path}/video/%d.jpg" -f mp3 -stream_loop -1 -i ${sound.toString()}  -movflags use_metadata_tags -s 480x320 -shortest -movflags +faststart -t ${displayDurationSecond * int.parse(Directory('${childDirectory.path}/video/').listSync().length.toString())}  "${childShortVideo?.path}/shortvideo.mp4"';

  //                   //testing but working for logo below command
  //                   // String commandExe =
  //                   //     "-i '/storage/emulated/0/DCIM/Camera/Video.mp4' -i ${logofile.path.toString()} -filter_complex 'overlay=10:main_h-overlay_h-10' '${littlestShortVideo.path}/video.mp4'";

  //                   Future<int> executionid = fFmpeg.executeAsync(
  //                       commandExe, (CompletedFFmpegExecution c) {});
  //                   print(
  //                       "Completed execution of ffmpeg ${executionid.whenComplete(() => null)} :");

  //                   await executionid.then((ID) {
  //                     if (0 < ID) {
  //                       Future.delayed(Duration(seconds: 30)).then((value) {
  //                         List<FileSystemEntity> videospath =
  //                             Directory('${albumImages.path}').listSync();
  //                         for (FileSystemEntity entity in videospath) {
  //                           String videoShort = entity.path;
  //                           // Directory('${videoShort}/video/').listSync();
  //                           print(
  //                               " directory videospath is ${File('${videoShort}/video/shortvideo.mp4')} createdate :- ${File('${videoShort}/video/shortvideo.mp4').lastModifiedSync().toString().substring(0, 10)} videoLEngth ${displayDurationSecond * (int.parse(Directory('${videoShort}/video/').listSync().length.toString()) - 1)}  thumbnail ${Directory('${videoShort}/video/').listSync().first.path}");
  //                           autoUploadShortVideo(
  //                               "${displayDurationSecond * (int.parse(Directory('${videoShort}/video/').listSync().length.toString()) - 1)}",
  //                               "${Directory('${videoShort}/video/').listSync().first.path}",
  //                               "${Directory('${videoShort}/video/').listSync().first.path.split("/").skip(4).first.toString()}",
  //                               "${File('${videoShort}/video/shortvideo.mp4').lastModifiedSync().toString().substring(0, 10)}",
  //                               File('${videoShort}/video/shortvideo.mp4'),
  //                               Directory('${videoShort}/video/'));
  //                         }
  //                       });
  //                     }
  //                   });
  //                 } catch (e) {}
  //               }
  //             });
  //           } else {}
  //         } else {
  //           Constant.showSnackbar(msg: jsonData['message']);
  //         }
  //       }
  //     } else {}
  //   });
  // }
  List<Map<String, dynamic>> uploadedFiles = [];
  void getUploadedFiles() {
    uploadedFiles.clear();
    //controller.userChildrens.value.userChildrens?.clear();
    // controller.updateuserchildLetters(null);
    ApiRepository().getUserChildUploadFiles().then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            print("something issue ${jsonData}");
            ChildUploadedFiles childUploadedFiles =
                ChildUploadedFiles.fromJson(jsonData);

            // controller.updateuserchildLetters(childLetter);
            var groupByFileID = groupBy(childUploadedFiles.childsProfiles,
                (ChildsProfiles childContent) {
              return childContent.contentId;
            });
            groupByFileID.forEach((key, value) {
              uploadedFiles
                  .add({"FileId": key, "ChildProfile": value.toList()});
            });

            print(" childUploadedFiles ${uploadedFiles}");
          } else {}
        }
      } else {}
    });
  }

  void getUserProfile() {
    // Future.delayed(Duration(milliseconds: 50)).then((value) {
    //   controller.updateuserProfileRespons(null);
    // });
    ApiRepository().getUserProfile().then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        log("userprofile details ${jsonData}");

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            UserProfileResponse userProfileResponse =
                UserProfileResponse.fromJson(jsonData);
            controller.updateuserProfileRespons(userProfileResponse);
            // controller.updateuserchildLetters(childLetter);

          } else {}
        }
      } else {}
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // shortVideoGenerate();
    getUserProfile();
    getUploadedFiles();
    controller.updatealbumID(0);
    Future.delayed(Duration(milliseconds: 100)).then((v) {
      controller.updatefirstVisit(false);
      controller.batchSelectId.value.batchSelectId?.clear();
      controller.batchSelectUrl.value.batchSelectUrl?.clear();
      getChildrens();
      ConstantFunction.promptPermissionSetting();

      ConstantFunction.checkVideoDirectory();
    });
    getDeviceInformation();
    getVideoInitialize();

    // controller.updateuserChildAlbumvisiblitySelected("parents");
    if (Get.parameters['getAlbumById']?.isNotEmpty == true) {
      getUSerTimelineAlbums(Get.parameters['getAlbumById']);
    }
    if (Get.parameters['SearchUser']?.isNotEmpty == true) {
      getAllSearchUsers(loader);
    }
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
  }

  Widget getImages(var url) {
    return Image(
      fit: BoxFit.cover,
      image: NetworkToFileImage(
        url: "${url}",
        file: fileFromDocsDir("${url.toString()}"),
        debug: true,
      ),
      errorBuilder: (context, error, stackTrace) {
        try {
          print("Not Exception boss ");
          return Text("");
        } catch (e) {
          print("Exception boss $e");
          return Text("");
        }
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
    print("content_count $content_count");
    return Column(
      children: [
        Visibility(
          visible: urlList['audio'].isNotEmpty ? true : false,
          child: Container(
            width: width,
            child: ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(horizontal: 5),
                itemCount:
                    (urlList['audio'].length > 2) ? 2 : urlList['audio'].length,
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
                visible: urlList['images'].isNotEmpty ? true : false,
                child: ImageCollage(
                  widthSize: width,
                  images: urlList['images'],
                  showMoreBackgroundOpacity: 0.1,
                  showMore: int.parse(content_count.toString()) > 7
                      ? "$content_count"
                      : "0",
                  onClick: (clickedImage, images) {
                    print("id is that  :-${id.toString()} ");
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
                      isVideo: link.contentType == "video" ? true : false,
                      source: ImageSource.network),
                );
        }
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

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
          } else {}
        }
      } else {}
    });
  }

  Future<bool> onLikeButtonTapped(bool isLiked, albumID) async {
    albumLike(albumID);
    return !isLiked;
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context);
    print(
        "child check available or noot ${controller.userProfileRespons.value.userProfileRespons?.userProfileDetail.childs?.isEmpty}");
    return WillPopScope(
      onWillPop: () => Constant.applicationExit(),
      child: Scaffold(
        key: _key,
        backgroundColor: Colors.white,
        drawer: drawer(controller),
        appBar: AppBar(
            backgroundColor: Colors.white,
            toolbarHeight: 80,
            bottomOpacity: 0,
            automaticallyImplyLeading: true,
            actions: [
              Obx(() {
                return Visibility(
                  visible: controller
                          .userProfileRespons
                          .value
                          .userProfileRespons
                          ?.userProfileDetail
                          .childs
                          ?.isNotEmpty ==
                      true,
                  child: Visibility(
                    visible: Shared.pref?.getBool("permission") == true
                        ? true
                        : false,
                    child: IconButton(
                      splashRadius: 1,
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerRight,
                      onPressed: () {
                        print(controller.batchSelectId.value.batchSelectId);
                        controller.batchSelectId.update((v) {
                          v?.batchSelectId?.clear();
                        });
                        controller.batchIsSelect.update((v) {
                          v?.batchIsSelect?.clear();
                        });
                        controller.updatebatchIsSelect(
                            controller.albumDetail.value.albumDetail?.length);
                        Overlay.of(context)!.insert(loader!);
                        getChildLetters(
                            Shared.pref?.getString("childId"), loader);
                        getChildrens();
                      },
                      icon: Image(
                        image: AssetImage("assets/images/letters.png"),
                        height: 25,
                      ),
                    ),
                  ),
                );
              }),
              IconButton(
                splashRadius: 1,
                padding: EdgeInsets.zero,
                alignment: Alignment.center,
                onPressed: () {
                  print("Faverate");
                  print(controller.batchSelectId.value.batchSelectId);
                  controller.batchSelectId.update((v) {
                    v?.batchSelectId?.clear();
                  });
                  controller.batchIsSelect.update((v) {
                    v?.batchIsSelect?.clear();
                  });
                  controller.updatebatchIsSelect(
                      controller.albumDetail.value.albumDetail?.length);
                  Overlay.of(context)!.insert(loader!);
                  getUSerFavouriteAlbums(loader);
                },
                icon: Image(
                  image: AssetImage("assets/images/Fav.png"),
                  height: 30,
                ),
              ),
            ],
            leading: Container(
              height: 70,
              alignment: Alignment.centerRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  IconButton(
                    splashRadius: 25,
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      _key.currentState!.openDrawer();
                    },
                    icon: const CircleAvatar(
                      radius: 24,
                      backgroundColor: Colors.transparent,
                      child: Image(
                          image: AssetImage("assets/images/AddChild.png")),
                    ),
                  ),
                ],
              ),
            ),
            title: Obx(() {
              return Visibility(
                visible: controller.userProfileRespons.value.userProfileRespons
                        ?.userProfileDetail.childs?.isNotEmpty ==
                    true,
                child: GestureDetector(
                  onTap: () {
                    getChildProfile(
                      Shared.pref?.getString("id"),
                      Shared.pref?.getString("type"),
                      loader,
                    );
                  },
                  child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.65,
                      height: 70,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundImage:
                                  AssetImage("assets/images/Circle.png"),
                              child: CircleAvatar(
                                radius: 21,
                                backgroundColor: Colors.transparent,
                                foregroundImage: getImagesWidget(
                                    Shared.pref?.getString("icon")),
                              ),
                            ),
                            Text("${Shared.pref?.getString("childName") ?? ""}",
                                textAlign: TextAlign.center,
                                softWrap: true,
                                style: TextStyle(
                                    color: Color(0xFF818181),
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: 1,
                                    fontSize: 14))
                          ],
                        ),
                      )),
                ),
              );
            })),
        body: Obx(() {
          return SingleChildScrollView(
            physics: controller.albumDetail.value.albumDetail!.isEmpty
                ? NeverScrollableScrollPhysics()
                : ScrollPhysics(),
            child: Container(
              height: height,
              child:
                  controller.userProfileRespons.value.userProfileRespons
                              ?.userProfileDetail.childs?.isEmpty ==
                          true
                      ? Center(
                          child: MaterialButton(
                            visualDensity: VisualDensity.comfortable,
                            minWidth: Get.width * 0.5,
                            hoverElevation: 0,
                            hoverColor: Colors.grey.shade100,
                            padding: EdgeInsets.zero,
                            shape: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.circular(13)),
                            splashColor: Colors.grey.shade100,
                            onPressed: (() {
                              // getRelations();

                              Get.toNamed("/AddAlbumChildPet");
                            }),
                            child: Container(
                                height: Get.height * 0.06,
                                width: Get.width * 0.5,
                                decoration: BoxDecoration(
                                    gradient: const LinearGradient(colors: [
                                      Color(0xFFBDB2FF),
                                      Color(0xFF8AB6FF),
                                    ]),
                                    boxShadow: const [
                                      BoxShadow(
                                          blurRadius: 0.5,
                                          color: Color(0xFFA0C4FF))
                                    ],
                                    borderRadius: BorderRadius.circular(20)),
                                alignment: Alignment.center,
                                child: const Text("Add Child",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontFamily: "Montserrat",
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 1,
                                        fontSize: 18))),
                          ),
                        )
                      : controller.albumDetail.value.albumDetail!.isEmpty
                          ? Column(
                              mainAxisAlignment: controller
                                              .firstVisitd.value.firstVisit ==
                                          false &&
                                      controller
                                              .progressAlbumUploadVisiblity
                                              .value
                                              .progressAlbumUploadVisiblity ==
                                          false
                                  ? MainAxisAlignment.center
                                  : MainAxisAlignment.start,
                              children: [
                                Obx(() {
                                  return Visibility(
                                    visible: (controller.albumDetail.value
                                                .albumDetail!.isEmpty &&
                                            controller
                                                    .progressAlbumUploadVisiblity
                                                    .value
                                                    .progressAlbumUploadVisiblity ==
                                                false &&
                                            controller.firstVisitd.value
                                                    .firstVisit ==
                                                true)
                                        ? true
                                        : false,
                                    child: Container(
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
                                    ),
                                  );
                                }),
                                Obx(() {
                                  return Visibility(
                                    visible: (controller.firstVisitd.value
                                                    .firstVisit ==
                                                false &&
                                            controller
                                                    .progressAlbumUploadVisiblity
                                                    .value
                                                    .progressAlbumUploadVisiblity ==
                                                false)
                                        ? true
                                        : false,
                                    child: Center(
                                      child: Material(
                                        color: Theme.of(context)
                                            .primaryColor
                                            .withOpacity(0),
                                        child: const Center(
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                            backgroundColor: Color(0xFF6790D3),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                                Obx(() {
                                  return Visibility(
                                    visible: (controller
                                                .progressAlbumUploadVisiblity
                                                .value
                                                .progressAlbumUploadVisiblity ==
                                            true)
                                        ? true
                                        : false,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: ListTile(
                                        dense: true,
                                        isThreeLine: false,
                                        tileColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                            side: BorderSide(
                                                color: Colors.blue, width: 0.6),
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(30))),
                                        minVerticalPadding: 0,
                                        visualDensity:
                                            VisualDensity.comfortable,
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 5, vertical: 0),
                                        minLeadingWidth: 5,
                                        horizontalTitleGap: 1,
                                        leading: CircleAvatar(
                                          radius: 25,
                                          backgroundColor: Colors.transparent,
                                          backgroundImage: AssetImage(
                                            "assets/images/upload.gif",
                                          ),
                                        ),
                                        title: Obx(() {
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8),
                                            child: Text(
                                                "Uploading Album : ${controller.albumUplodedcounting.value.counting.toString()}/${controller.albumUplodgroupByDatemedia.value.albumUplodgroupByDatemedia.toString()}",
                                                style: TextStyle(
                                                  color: Color(0xFF818181),
                                                  fontFamily: "Montserrat",
                                                  fontWeight: FontWeight.w400,
                                                  letterSpacing: 1,
                                                )),
                                          );
                                        }),
                                        subtitle: Obx(() {
                                          return Center(
                                            child: LinearPercentIndicator(
                                              barRadius: Radius.circular(20),
                                              alignment: MainAxisAlignment.end,
                                              // width: Get.width * 0.83,
                                              lineHeight: 5.0,
                                              percent: double.parse(((0.1 *
                                                      ((controller
                                                                  .albumUplodedcounting
                                                                  .value
                                                                  .counting
                                                                  .toString() ==
                                                              controller
                                                                  .albumUplodgroupByDatemedia
                                                                  .value
                                                                  .albumUplodgroupByDatemedia
                                                                  .toString())
                                                          ? 10
                                                          : int.parse(controller
                                                              .albumUplodedcounting
                                                              .value
                                                              .counting
                                                              .toString()))))
                                                  .toString()),
                                              linearStrokeCap:
                                                  LinearStrokeCap.roundAll,
                                              backgroundColor:
                                                  Colors.grey.shade200,
                                              progressColor: Colors.blue,
                                            ),
                                          );
                                        }),
                                      ),
                                    ),
                                  );
                                }),
                              ],
                            )
                          : Column(
                              children: [
                                Obx(() {
                                  return Visibility(
                                    visible: (controller
                                                .progressAlbumUploadVisiblity
                                                .value
                                                .progressAlbumUploadVisiblity ==
                                            true)
                                        ? true
                                        : false,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: ListTile(
                                        dense: true,
                                        isThreeLine: false,
                                        tileColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                            side: BorderSide(
                                                color: Colors.blue, width: 0.6),
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(30))),
                                        minVerticalPadding: 0,
                                        visualDensity:
                                            VisualDensity.comfortable,
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 5, vertical: 0),
                                        minLeadingWidth: 5,
                                        horizontalTitleGap: 1,
                                        leading: CircleAvatar(
                                          radius: 25,
                                          backgroundColor: Colors.transparent,
                                          backgroundImage: AssetImage(
                                            "assets/images/upload.gif",
                                          ),
                                        ),
                                        title: Obx(() {
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8),
                                            child: Text(
                                                "Uploading Album : ${controller.albumUplodedcounting.value.counting.toString()}/${controller.albumUplodgroupByDatemedia.value.albumUplodgroupByDatemedia.toString()}",
                                                style: TextStyle(
                                                  color: Color(0xFF818181),
                                                  fontFamily: "Montserrat",
                                                  fontWeight: FontWeight.w400,
                                                  letterSpacing: 1,
                                                )),
                                          );
                                        }),
                                        subtitle: Obx(() {
                                          return Center(
                                            child: LinearPercentIndicator(
                                              barRadius: Radius.circular(20),
                                              alignment: MainAxisAlignment.end,
                                              // width: Get.width * 0.83,
                                              lineHeight: 5.0,
                                              percent: double.parse(((0.1 *
                                                      ((controller
                                                                  .albumUplodedcounting
                                                                  .value
                                                                  .counting
                                                                  .toString() ==
                                                              controller
                                                                  .albumUplodgroupByDatemedia
                                                                  .value
                                                                  .albumUplodgroupByDatemedia
                                                                  .toString())
                                                          ? 10
                                                          : int.parse(controller
                                                              .albumUplodedcounting
                                                              .value
                                                              .counting
                                                              .toString()))))
                                                  .toString()),
                                              linearStrokeCap:
                                                  LinearStrokeCap.roundAll,
                                              backgroundColor:
                                                  Colors.grey.shade200,
                                              progressColor: Colors.blue,
                                            ),
                                          );
                                        }),
                                      ),
                                    ),
                                  );
                                }),
                                Expanded(child: Obx(() {
                                  return Visibility(
                                    visible: controller.albumDetail.value
                                            .albumDetail!.isNotEmpty
                                        ? true
                                        : false,
                                    child: ListView(
                                      children: [
                                        ListView.builder(
                                            physics: const ScrollPhysics(),
                                            addAutomaticKeepAlives: true,
                                            shrinkWrap: true,
                                            itemCount: controller
                                                    .albumDetail
                                                    .value
                                                    .albumDetail
                                                    ?.length ??
                                                0,
                                            itemBuilder: ((context, index) {
                                              return Visibility(
                                                visible: controller
                                                            .albumDetail
                                                            .value
                                                            .albumDetail?[index]
                                                            .contentsDetail
                                                            ?.isNotEmpty ==
                                                        true
                                                    ? true
                                                    : false,
                                                child: Container(
                                                  margin: const EdgeInsets
                                                          .symmetric(
                                                      vertical: 4,
                                                      horizontal: 10),
                                                  width: width,
                                                  child: Column(
                                                    children: [
                                                      ListTile(
                                                          minVerticalPadding: 0,
                                                          visualDensity:
                                                              VisualDensity
                                                                  .comfortable,
                                                          minLeadingWidth: 10,
                                                          horizontalTitleGap:
                                                              10,
                                                          contentPadding:
                                                              EdgeInsets.all(0),
                                                          isThreeLine: false,
                                                          title: Text(
                                                              "${controller.albumDetail.value.albumDetail?[index].date.toString() ?? "........"}",
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF818181),
                                                                fontFamily:
                                                                    "Montserrat",
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                letterSpacing:
                                                                    1,
                                                              )),
                                                          trailing: Container(
                                                            width: width * 0.5,
                                                            //color: Colors.red,
                                                            alignment: Alignment
                                                                .centerRight,
                                                            child: FittedBox(
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .end,
                                                                children: [
                                                                  Text(
                                                                      "${controller.albumDetail.value.albumDetail?[index].oldDate.toString() ?? "........"} ",
                                                                      style:
                                                                          TextStyle(
                                                                        fontFamily:
                                                                            "Montserrat",
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        letterSpacing:
                                                                            0.5,
                                                                      )),
                                                                  Obx(() {
                                                                    return Visibility(
                                                                      visible: (int.parse(controller.batchIsSelect.value.batchIsSelect?.length.toString() ?? '') > 0 &&
                                                                              controller.albumDetail.value.albumDetail?[index].postType.toString() == 'album' &&
                                                                              controller.albumDetail.value.albumDetail?[index].editDeleteOption == true)
                                                                          ? true
                                                                          : false,
                                                                      child: Obx(
                                                                          () {
                                                                        return controller.batchIsSelect.value.batchIsSelect?[index] ==
                                                                                false
                                                                            ? IconButton(
                                                                                splashRadius: 15,
                                                                                padding: EdgeInsets.all(0),
                                                                                onPressed: () {
                                                                                  controller.updatebatchSelection(true, index);
                                                                                  print("Select ${controller.albumDetail.value.albumDetail?[index].share}");

                                                                                  controller.updatebatchSelectId(controller.albumDetail.value.albumDetail?[index].id);
                                                                                  controller.updatebatchSelectUrl(controller.albumDetail.value.albumDetail?[index].share);
                                                                                  print("Select ${controller.batchSelectId.value.batchSelectId?.toList()}");
                                                                                },
                                                                                icon: CircleAvatar(
                                                                                  foregroundColor: Colors.black,
                                                                                  backgroundColor: Colors.white,
                                                                                  radius: 12.5,
                                                                                  child: CircleAvatar(
                                                                                    backgroundColor: Colors.black45.withOpacity(0.2),
                                                                                    radius: 10,
                                                                                  ),
                                                                                ),
                                                                              )
                                                                            : IconButton(
                                                                                splashRadius: 15,
                                                                                padding: EdgeInsets.all(0),
                                                                                onPressed: () {
                                                                                  print("DeSelect ${controller.albumDetail.value.albumDetail?[index].share}");
                                                                                  controller.updatebatchSelection(false, index);
                                                                                  controller.updatebatchSelectIdRemove(controller.albumDetail.value.albumDetail?[index].id);
                                                                                  controller.updatebatchSelectUrlRemove(controller.albumDetail.value.albumDetail?[index].share);
                                                                                  print("Select ${controller.batchSelectId.value.batchSelectId?.toList()}");
                                                                                },
                                                                                icon: CircleAvatar(
                                                                                  foregroundColor: Colors.black,
                                                                                  backgroundColor: Colors.white,
                                                                                  radius: 12.5,
                                                                                  child: CircleAvatar(
                                                                                      backgroundColor: Colors.green,
                                                                                      radius: 10,
                                                                                      child: Icon(
                                                                                        Icons.done,
                                                                                        color: Colors.white,
                                                                                        size: 14,
                                                                                      )),
                                                                                ),
                                                                              );
                                                                      }),
                                                                    );
                                                                  })
                                                                ],
                                                              ),
                                                            ),
                                                          )),
                                                      InkWell(
                                                        onTap: () {
                                                          Overlay.of(context)!
                                                              .insert(loader!);

                                                          getUserChildAlbumById(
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
                                                              userchildAlbum
                                                                  ?.data?[index]
                                                                  .oldDate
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
                                                                      .albumDetail?[
                                                                          index]
                                                                      .description
                                                                      .toString(),
                                                              controller
                                                                  .albumDetail
                                                                  .value
                                                                  .albumDetail?[
                                                                      index]
                                                                  .postType
                                                                  .toString(),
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
                                                        },
                                                        child: Card(
                                                          elevation: 5,
                                                          shape:
                                                              const RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .all(
                                                              Radius.circular(
                                                                  8),
                                                            ),
                                                          ),
                                                          margin:
                                                              const EdgeInsets
                                                                  .all(0),
                                                          child: Container(
                                                            width: width,
                                                            padding:
                                                                EdgeInsets.all(
                                                                    2),
                                                            child: Column(
                                                              children: [
                                                                FutureBuilder(
                                                                    future: getMultiImageViewListData(controller
                                                                        .albumDetail
                                                                        .value
                                                                        .albumDetail?[
                                                                            index]
                                                                        .contentsDetail),
                                                                    builder: (cnt,
                                                                        data) {
                                                                      return (data.connectionState ==
                                                                              ConnectionState
                                                                                  .waiting)
                                                                          ? CircularProgressIndicator()
                                                                          : getMultiImageView(
                                                                              controller.albumDetail.value.albumDetail?[index].content_count,
                                                                              width,
                                                                              data.data,
                                                                              loader,
                                                                              controller.albumDetail.value.albumDetail?[index].id.toString(),
                                                                              controller.albumDetail.value.albumDetail?[index].date.toString(),
                                                                              controller.albumDetail.value.albumDetail?[index].oldDate.toString(),
                                                                              controller.albumDetail.value.albumDetail?[index].contentsDetail.toString() == "null" ? "" : controller.albumDetail.value.albumDetail?[index].description.toString(),
                                                                              height,
                                                                              controller.albumDetail.value.albumDetail?[index].postType,
                                                                              controller.albumDetail.value.albumDetail?[index].contentsDetail,
                                                                              controller.albumDetail.value.albumDetail?[index].isLike,
                                                                              controller.albumDetail.value.albumDetail?[index].like,
                                                                              controller.albumDetail.value.albumDetail?[index].commentCount);
                                                                    }),
                                                                Container(
                                                                  // color: Colors.green,
                                                                  margin: EdgeInsets
                                                                      .symmetric(
                                                                          vertical:
                                                                              2),
                                                                  //height: height * 0.02,
                                                                  width: width *
                                                                      0.95,
                                                                  child: Text(
                                                                      "${controller.albumDetail.value.albumDetail?[index].description.toString() == "null" ? "" : controller.albumDetail.value.albumDetail?[index].description.toString()}",
                                                                      style:
                                                                          TextStyle(
                                                                        color: Color(
                                                                            0xFF818181),
                                                                        fontFamily:
                                                                            "Montserrat",
                                                                        letterSpacing:
                                                                            0.5,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        //letterSpacing: 0.5,
                                                                      )),
                                                                ),
                                                                Container(
                                                                  margin: EdgeInsets
                                                                      .symmetric(
                                                                          vertical:
                                                                              5),
                                                                  height:
                                                                      height *
                                                                          0.05,
                                                                  width: width *
                                                                      0.95,
                                                                  padding: EdgeInsets
                                                                      .symmetric(
                                                                          horizontal:
                                                                              5),
                                                                  //color: Colors.pink,
                                                                  child: (controller
                                                                              .albumDetail
                                                                              .value
                                                                              .albumDetail?[index]
                                                                              .postType
                                                                              .toString() ==
                                                                          "journal")
                                                                      ? Row(
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.end,
                                                                          children: [
                                                                            SizedBox(
                                                                                height: height * 0.05,
                                                                                //color: Colors.blue,
                                                                                child: LikeButton(
                                                                                  // isLiked: controller
                                                                                  //     .albumDetail
                                                                                  //     .value
                                                                                  //     .albumDetail?[
                                                                                  //         index]
                                                                                  //     .isLike,
                                                                                  onTap: ((isLiked) {
                                                                                    return onLikeButtonTapped(isLiked, controller.albumDetail.value.albumDetail?[index].id);
                                                                                  }),
                                                                                  isLiked: controller.albumDetail.value.albumDetail?[index].isLike,
                                                                                  likeCount: int.parse(controller.albumDetail.value.albumDetail?[index].like.toString() ?? ""),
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
                                                                                      child: Text(controller.albumDetail.value.albumDetail?[index].commentCount.toString() ?? "", style: TextStyle(color: Color(0xFF818181), fontFamily: "Montserrat", fontWeight: FontWeight.w400, fontSize: 12)),
                                                                                    )
                                                                                  ],
                                                                                )),
                                                                            Visibility(
                                                                              visible: controller.albumDetail.value.albumDetail?[index].editDeleteOption == true ? true : false,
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
                                                                                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                                                  children: [
                                                                                                    FlatButton(
                                                                                                        onPressed: () {
                                                                                                          Get.back();
                                                                                                          Overlay.of(context)!.insert(loader!);
                                                                                                          albumDelete(controller.albumDetail.value.albumDetail?[index].id, controller.albumDetail.value.albumDetail?[index].child_id);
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
                                                                                        image: AssetImage("assets/images/delete.png"),
                                                                                        alignment: Alignment.center,
                                                                                        height: height * 0.03,
                                                                                      ),
                                                                                      padding: EdgeInsets.all(0))),
                                                                            ),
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
                                                                                    onTap: ((isLiked) {
                                                                                      return onLikeButtonTapped(isLiked, controller.albumDetail.value.albumDetail?[index].id);
                                                                                    }),
                                                                                    isLiked: controller.albumDetail.value.albumDetail?[index].isLike,
                                                                                    likeCount: int.parse(controller.albumDetail.value.albumDetail?[index].like.toString() ?? ""),
                                                                                  )),
                                                                            ),
                                                                            Expanded(
                                                                              child: Container(
                                                                                  height: height * 0.05,
                                                                                  //color: Colors.yellow,
                                                                                  child: Stack(
                                                                                    alignment: controller.albumDetail.value.albumDetail?[index].editDeleteOption == false ? Alignment.center : Alignment.centerRight,
                                                                                    children: [
                                                                                      IconButton(
                                                                                          onPressed: () {
                                                                                            clearOldDetail();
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
                                                                                        child: Text(controller.albumDetail.value.albumDetail?[index].commentCount.toString() ?? "", style: TextStyle(color: Color(0xFF818181), fontFamily: "Montserrat", fontWeight: FontWeight.w400, fontSize: 12)),
                                                                                      )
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
                                                                                            clearOldDetail();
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
                                                                                            clearOldDetail();
                                                                                            clearOldDetail();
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
                                                                            Visibility(
                                                                              visible: controller.albumDetail.value.albumDetail?[index].editDeleteOption == true ? true : false,
                                                                              child: Expanded(
                                                                                child: Container(
                                                                                    height: height * 0.05,
                                                                                    // color: Colors.green,
                                                                                    child: IconButton(
                                                                                        onPressed: () {
                                                                                          clearOldDetail();
                                                                                          controller.updateuserChildAlbumvisiblitySelected(controller.albumDetail.value.albumDetail?[index].visible.toString());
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
                                                                                                              title: Text(visiblityAccess[visiblityindex].title.toString(), //818181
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
                                                                                                                print(controller.albumDetail.value.albumDetail?[index].id);
                                                                                                                Overlay.of(context)!.insert(loader!);
                                                                                                                albumVisiblityChange(controller.albumDetail.value.albumDetail?[index].id, controller.visiblitySelected.value.visiblitySelected.toString());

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
                                                                                          image: AssetImage("assets/images/Hide.png"),
                                                                                          alignment: Alignment.center,
                                                                                          height: height * 0.03,
                                                                                        ),
                                                                                        padding: EdgeInsets.all(0))),
                                                                              ),
                                                                            ),
                                                                            Visibility(
                                                                              visible: controller.albumDetail.value.albumDetail?[index].editDeleteOption == true ? true : false,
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
                                                                                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                                                    children: [
                                                                                                      FlatButton(
                                                                                                          onPressed: () {
                                                                                                            clearOldDetail();
                                                                                                            Get.back();
                                                                                                            Overlay.of(context)!.insert(loader!);
                                                                                                            albumDelete(controller.albumDetail.value.albumDetail?[index].id, controller.albumDetail.value.albumDetail?[index].child_id);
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
                                                                                          image: AssetImage("assets/images/delete.png"),
                                                                                          alignment: Alignment.center,
                                                                                          height: height * 0.03,
                                                                                        ),
                                                                                        padding: EdgeInsets.all(0))),
                                                                              ),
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
                                                ),
                                              );
                                            })),
                                        SizedBox(
                                          height: 80,
                                        ),
                                      ],
                                    ),
                                  );
                                })),
                                SizedBox(
                                  height: 170,
                                ),
                              ],
                            ),
            ),
          );
        }),
        floatingActionButton: Visibility(
          visible: Shared.pref?.getBool("permission") == true ? true : false,
          child: SpeedDial(
            closedForegroundColor: Colors.white,
            openForegroundColor: Colors.white,
            closedBackgroundColor: Colors.white,
            openBackgroundColor: Colors.white,

            //  labelsStyle: /* Your label TextStyle goes here */,
            labelsBackgroundColor: Colors.white,
            // controller: /* Your custom animation controller goes here */,
            speedDialChildren: <SpeedDialChild>[
              SpeedDialChild(
                child: Image(
                  image: const AssetImage("assets/images/Photos.png"),
                  alignment: Alignment.center,
                  height: height * 0.03,
                ),
                foregroundColor: Colors.white,
                backgroundColor: const Color(0xFFFFA02F),
                label: ' Photos/videos',
                onPressed: () {
                  controller.updatealbumUplodedcounting(0);
                  clearOldDetail();
                  Get.toNamed("/AddAlbum", arguments: uploadedFiles.toList());
                },
              ),
              SpeedDialChild(
                child: Image(
                  image: const AssetImage("assets/images/Journal.png"),
                  alignment: Alignment.center,
                  height: height * 0.03,
                ),
                foregroundColor: Colors.black,
                backgroundColor: const Color(0xFFB3A6FF),
                label: 'Journal',
                onPressed: () {
                  clearOldDetail();
                  Get.toNamed("/AddJournal"); //AddLetter
                },
              ),
              SpeedDialChild(
                child: Image(
                  image: const AssetImage("assets/images/Letter.png"),
                  alignment: Alignment.center,
                  height: height * 0.03,
                ),
                foregroundColor: Colors.black,
                backgroundColor: const Color(0xFFFFA3A3),
                label: 'Time Capsule',
                onPressed: () {
                  clearOldDetail();
                  Get.toNamed("/AddLetter");
                },
              ),
            ],
            child: const Icon(Icons.add, size: 30, color: Color(0xFF8AB6FF)),
          ),
        ),
        bottomNavigationBar: Obx(() {
          return controller.batchSelectId.value.batchSelectId?.isEmpty == true
              ? bottomAppBar(0)
              : BottomSheet(
                  enableDrag: false,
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
                      height: height * 0.1,
                      width: width,

                      child: Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                                height: height * 0.05,
                                //color: Colors.deepPurple,
                                child: IconButton(
                                    onPressed: () {
                                      Share.share(
                                          "${controller.batchSelectUrl.value.batchSelectUrl?.toList().toString()}");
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

                                                            controller
                                                                .updateuserChildAlbumvisiblitySelectedParticularAlbum(
                                                                    value);
                                                            print(controller
                                                                .visiblitySelectedParticularAlbum
                                                                .value
                                                                .visiblitySelectedParticularAlbum
                                                                .toString()
                                                                .toString());
                                                            Get.back();
                                                            Overlay.of(context)!
                                                                .insert(
                                                                    loader!);
                                                            batchAlbumVisiblityChange({
                                                              "child_id": controller
                                                                  .albumDetail
                                                                  .value
                                                                  .albumDetail
                                                                  ?.first
                                                                  .child_id
                                                                  .toString(),
                                                              "visible": controller
                                                                  .visiblitySelectedParticularAlbum
                                                                  .value
                                                                  .visiblitySelectedParticularAlbum
                                                                  .toString(),
                                                              "album_id": controller
                                                                  .batchSelectId
                                                                  .value
                                                                  .batchSelectId
                                                                  ?.toList()
                                                            });
                                                            // Overlay.of(context)!
                                                            //     .insert(
                                                            //         loader!);
                                                            // albumParticularVisiblityChange(
                                                            //     Get.arguments
                                                            //         .albumId,
                                                            //     controller
                                                            //         .visiblitySelectedParticularAlbum
                                                            //         .value
                                                            //         .visiblitySelectedParticularAlbum
                                                            //         .toString(),
                                                            //     Get.arguments
                                                            //         .id);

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
                                                        batchAlbumDelete({
                                                          "child_id": controller
                                                              .albumDetail
                                                              .value
                                                              .albumDetail
                                                              ?.first
                                                              .child_id
                                                              .toString(),
                                                          "album_id": controller
                                                              .batchSelectId
                                                              .value
                                                              .batchSelectId
                                                              ?.toList()
                                                        });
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
                                        print('confirm $date');
                                        Overlay.of(context)!.insert(loader!);
                                        batchAlbumDateChange({
                                          "child_id": controller.albumDetail
                                              .value.albumDetail?.first.child_id
                                              .toString(),
                                          "date": selectDate.toString(),
                                          "album_id": controller
                                              .batchSelectId.value.batchSelectId
                                              ?.toList()
                                        });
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
                            child: Container(
                                height: height * 0.05,
                                // color: Colors.blueAccent,
                                child: IconButton(
                                    onPressed: () {
                                      controller.updateselectByEmail(0);
                                      Get.back();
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
                                                      groupValue: controller
                                                          .selectByEmail
                                                          .value
                                                          .selectByEmail,
                                                      onChanged: (v) {
                                                        controller
                                                            .updateselectByEmail(
                                                                v);

                                                        Get.toNamed(
                                                            "/MoveCopyBatchAlbums",
                                                            arguments: controller
                                                                .batchSelectId
                                                                .value
                                                                .batchSelectId
                                                                ?.toList(),
                                                            parameters: {
                                                              "action": "0",
                                                              "childID": controller
                                                                      .albumDetail
                                                                      .value
                                                                      .albumDetail
                                                                      ?.first
                                                                      .child_id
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
                                                      groupValue: controller
                                                          .selectByEmail
                                                          .value
                                                          .selectByEmail,
                                                      onChanged: (v) {
                                                        controller
                                                            .updateselectByEmail(
                                                                v);
                                                        Get.toNamed(
                                                            "/MoveCopyBatchAlbums",
                                                            arguments: controller
                                                                .batchSelectId
                                                                .value
                                                                .batchSelectId
                                                                ?.toList(),
                                                            parameters: {
                                                              "action": "1",
                                                              "childID": controller
                                                                      .albumDetail
                                                                      .value
                                                                      .albumDetail
                                                                      ?.first
                                                                      .child_id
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
                                              int.parse(controller
                                                      .batchSelectId
                                                      .value
                                                      .batchSelectId
                                                      ?.length
                                                      .toString() ??
                                                  '');
                                          i++) {
                                        UserChildAlbumContent?
                                            userChildAlbumContent =
                                            await getAlbumContent(controller
                                                .batchSelectId
                                                .value
                                                .batchSelectId?[i]);
                                        for (var j = 0;
                                            j <
                                                int.parse(userChildAlbumContent
                                                        ?.data.length
                                                        .toString() ??
                                                    '');
                                            j++) {
                                          if (paths.toList().contains(
                                              userChildAlbumContent?.data[j].url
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
                                                  userChildAlbumContent
                                                      ?.data[j].url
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
                                                      url: userChildAlbumContent
                                                          ?.data[j].url,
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
                                                "downloading start $j  ${userChildAlbumContent?.data.length}");
                                            final taskId =
                                                await FlutterDownloader.enqueue(
                                              url: userChildAlbumContent
                                                  ?.data[j].url,
                                              headers: {
                                                'auth': 'test_for_sql_encoding'
                                              }, // optional: header send with url (auth token etc)
                                              savedDir: dir.path.toString(),

                                              showNotification:
                                                  true, // show download progress in status bar (for Android)
                                              requiresStorageNotLow: true,

                                              fileName:
                                                  '${userChildAlbumContent?.data[j].url.toString().split("/").last.toString().trim()}',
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

                      // child: Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                      //     Padding(
                      //       padding: const EdgeInsets.symmetric(horizontal: 8),
                      //       child: Text(
                      //         "Selected Album",
                      //         textAlign: TextAlign.center,
                      //         style: TextStyle(
                      //           color: Color(0xFF818181),
                      //           fontFamily: "Montserrat",
                      //           fontWeight: FontWeight.w600,
                      //           letterSpacing: 1,
                      //         ),
                      //       ),
                      //     ),
                      //     Padding(
                      //       padding: const EdgeInsets.symmetric(horizontal: 8),
                      //       child: ElevatedButton(
                      //         style: ButtonStyle(
                      //             backgroundColor: MaterialStateProperty.all(
                      //                 Colors.green.shade600),
                      //             shape: MaterialStateProperty.all(
                      //                 StadiumBorder())),
                      //         onPressed: () {
                      //           print(controller
                      //                   .batchSelectId.value.batchSelectId
                      //                   ?.toList()
                      //                   .toString() ??
                      //               '');
                      //           print(controller.albumDetail.value.albumDetail
                      //               ?.first.child_id);

                      //           // Get.toNamed(
                      //           //   "/UploadAlbum",
                      //           //   arguments: availableAlbums,
                      //           // );
                      //         },
                      //         child: Text(
                      //             "Next (${controller.batchSelectId.value.batchSelectId?.length.toString()})",
                      //             style: TextStyle(
                      //               fontWeight: FontWeight.w600,
                      //               letterSpacing: 1,
                      //             )),
                      //       ),
                      //     ),
                      //   ],
                      // ),
                    );
                  });
        }),
      ),
    );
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

'email','facebook','instagram','google','twitter'
*/
