import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';
import 'package:dart_ipify/dart_ipify.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/services.dart';
import 'package:flutter_ffmpeg/completed_ffmpeg_execution.dart';
import 'package:flutter_ffmpeg/flutter_ffmpeg.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path/path.dart' as path;
import '../Api_Repository/ApiRepository.dart';
import '../TimelineUser/AlbumImages/UserChildAlbumContent.dart';
import '../TimelineUser/ShortVideoYearImage.dart';
import '../TimelineUser/UserChildrens/UserChildrens.dart';
import '../TimelineUser/UserTimeline.dart';
import '../TimelineUser/UsersChildAlbums/UserChildAlbum.dart';
import 'dart:math' as math;

import '../UserProfile/UserProfileResponse.dart';

class ConstantFunction {
  static Future<bool> promptPermissionSetting() async {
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
    return promptPermissionSetting();
  }

  static Directory? childShortVideo;
  static String soundPathBirthday = "assets/images/Birthday.mp3";
  static String soundPathShortVideo = "assets/images/ShortVideo.mp3";
  static var sound;
  static var birthDaysound;
  static MyController controller = Get.put(MyController());
  static final albumImages = Directory("storage/emulated/0/ShortVideo");
  static final littlestShortVideo =
      Directory("storage/emulated/0/LittlestShortVideo");

  static int displayDurationSecond = 2;
  static final FlutterFFmpeg fFmpeg = FlutterFFmpeg();
  static List<FileSystemEntity>? _oldfiles;
  static List childID = [];
  static List albumID = [];
  static var videoLength;
  static List<FileSystemEntity> allFiles = [];
  static UsersChildAlbums? userchildAlbum;
  static File fileFromDocsDir(String filename) {
    String pathName = path.join(
        appDocsDir?.path ?? '', filename.toString().split("/").last.toString());
    return File(pathName);
  }

  static void uploadAlbum(
      Object modal, Directory directoryPath, childID, var bdayKey) async {
    List shortVideos = [];
    shortVideos.add(modal);
    List<FileSystemEntity> directoryfiles = directoryPath.listSync();

    await Future.delayed(Duration(milliseconds: 500)).then((value) {
      ApiRepository()
          .addShortVideo(shortVideos.first, bdayKey)
          .then((value) async {
        if (value != null) {
          var jsonData = jsonDecode(value.body);
          if (jsonData['message'].toString() == "Unauthenticated.") {
            // Get.offAllNamed("/Login");
          } else {
            if (jsonData['status'] == 200 && jsonData['success'] == true) {
              log(jsonData.toString());
            } else {
              log(jsonData.toString());
            }
          }
        } else {}
      });
      // Future.delayed(Duration(minutes: 1)).then((value) {
      //   Directory? shortVideoDirectory =
      //       Directory('${littlestShortVideo.path}');
      //   Directory? videoStoredPath =
      //       Directory('/storage/emulated/0/LittlestFiles');
      //   Directory? shortVideoalbumImages = Directory('${albumImages.path}');

      //   if (shortVideoDirectory.existsSync()) {
      //     shortVideoDirectory.deleteSync(recursive: true);
      //   }
      //   if (videoStoredPath.existsSync()) {
      //     videoStoredPath.deleteSync(recursive: true);
      //   }
      //   if (shortVideoalbumImages.existsSync()) {
      //     shortVideoalbumImages.deleteSync(recursive: true);
      //   }
      // });
    });
  }

  static void autoUploadShortVideo(var duration, var thumbnail, var childId,
      var videoCreationdate, File shortVideoFile, Directory directoryPath) {
    Map shortVideoDetail = {
      "date": videoCreationdate.toString(),
      "description": "",
      "visible": "",
      "thumb": thumbnail.toString(),
      "content": shortVideoFile,
      "duration": duration.toString(),
      "tags": [],
      "childs_id": [childId]
    };
    uploadAlbum(shortVideoDetail, directoryPath, childId, "1");
  }

  static void autoUploadShortVideoYEar(
      var duration,
      var thumbnail,
      List childId,
      var videoCreationdate,
      File shortVideoFile,
      Directory directoryPath) {
    Map shortVideoDetail = {
      "date": videoCreationdate.lastModifiedSync().toString().substring(0, 10),
      "description": "",
      "visible": "",
      "thumb": thumbnail.toString(),
      "content": shortVideoFile,
      "duration": duration.toString(),
      "tags": [],
      "childs_id": [childId.last]
    };

    uploadAlbum(shortVideoDetail, directoryPath, childId,
        "${childId.first.toString()}");
  }

  static DateTime getAlbumLastYearDate(var date) {
    print("date date : $date");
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

  static void getShortVideoImages(var modal) {
    print("modal is ${modal}");
    ApiRepository().getShortVideoYearlyFiles(modal).then((value) {
      if (value != null) {
        var jsonDataShortVideoImages = jsonDecode(value.body);
        if (jsonDataShortVideoImages['message'].toString() ==
            "Unauthenticated.") {
          // Get.offAllNamed("/Login");
        } else {
          if (jsonDataShortVideoImages['status'] == 200 &&
              jsonDataShortVideoImages['success'] == true) {
            ShortVideoImages shortVideoYearImages =
                ShortVideoImages.fromJson(jsonDataShortVideoImages);
            Directory? videoStoredPath =
                Directory('/storage/emulated/0/LittlestFiles');
            if (littlestShortVideo.existsSync()) {
              littlestShortVideo.deleteSync(recursive: true);
              littlestShortVideo.createSync();
            } else {
              littlestShortVideo.createSync();
            }
            if (videoStoredPath.existsSync()) {
              videoStoredPath.deleteSync(recursive: true);
              videoStoredPath.createSync();
            } else {
              videoStoredPath.createSync();
            }
            Directory? shortVideoDirectory =
                Directory('${littlestShortVideo.path}');

            Directory? videoChilds;
            File? logofile;
            Future.delayed(Duration(seconds: 5)).then((value) async {
              String pathName = path.join(
                  Directory("/storage/emulated/0/Download").path.toString(),
                  "audio.mp3");
              String birthdaySongpathName = path.join(
                  Directory("/storage/emulated/0/Download").path.toString(),
                  "birthdayaudio.mp3");
              try {
                ByteData bytes = await rootBundle.load(
                    soundPathShortVideo); //load sound from assets birthDaysound
                Uint8List soundbytes = bytes.buffer
                    .asUint8List(bytes.offsetInBytes, bytes.lengthInBytes);
                File decodedimgfile =
                    await File(pathName).writeAsBytes(soundbytes);
                sound = decodedimgfile.path.toString();

                ByteData bytesbirthDaysound = await rootBundle.load(
                    soundPathBirthday); //load sound from assets birthDaysound
                Uint8List soundbytesbirthDaysound = bytesbirthDaysound.buffer
                    .asUint8List(bytesbirthDaysound.offsetInBytes,
                        bytesbirthDaysound.lengthInBytes);
                File birthDaysounddecodedimgfile =
                    await File(birthdaySongpathName)
                        .writeAsBytes(soundbytesbirthDaysound);
                birthDaysound = birthDaysounddecodedimgfile.path.toString();
                ByteData logo =
                    await rootBundle.load('assets/images/AppIcon.png');
                Uint8List logobytes = logo.buffer
                    .asUint8List(logo.offsetInBytes, logo.lengthInBytes);

                logofile = await File("/storage/emulated/0/Download/logo.png")
                    .writeAsBytes(logobytes);

                print("birthday song ${birthDaysound}");
                print("shortvideo song ${sound}");
              } catch (e) {
                print("errors song ${e}");
              }

              for (var i = 0;
                  i < shortVideoYearImages.shortVideoYearImages.length;
                  i++) {
                for (var j = 0;
                    j < shortVideoYearImages.shortVideoYearImages[i].url.length;
                    j++) {
                  videoChilds = Directory(
                      '${shortVideoDirectory.path}/${shortVideoYearImages.shortVideoYearImages[i].short}.${shortVideoYearImages.shortVideoYearImages[i].childsId}');
                  if (videoChilds?.existsSync() == true) {
                  } else {
                    videoChilds?.createSync();
                  }
                  print(
                      "check urls :-${shortVideoYearImages.shortVideoYearImages[i].childsId} ${shortVideoYearImages.shortVideoYearImages[i].short}");
                  File renameFile = fileFromDocsDir(shortVideoYearImages
                      .shortVideoYearImages[i].url[j]
                      .toString());

                  if (renameFile.path.endsWith("mp4")) {
                  } else {
                    try {
                      Uint8List imgbytes1 = renameFile.readAsBytesSync();
                      File('${videoChilds?.path}/${j}.jpg')
                          .writeAsBytes(imgbytes1);
                    } catch (e) {}
                  }
                }
              }
            }).then((value) {
              Future.delayed(Duration(seconds: 30)).then((value) async {
                List<FileSystemEntity> littlestPath =
                    Directory('${shortVideoDirectory.path}').listSync();
                for (FileSystemEntity entity in littlestPath) {
                  String videoShortFile = entity.path;

                  if (Directory('${videoShortFile}').listSync().isNotEmpty ==
                      true) {
                    try {
                      print("videoShortFile ${videoShortFile}");
                      // original command working

                      String commandExe =
                          '-r 1/$displayDurationSecond -framerate 1 -i "${videoShortFile}/%d.jpg" -f mp3 -stream_loop -1 -i ${videoShortFile.split("/").last.split(".").toList().first.toString() == "0" ? birthDaysound.toString() : sound.toString()}  -movflags use_metadata_tags -s 480x320 -shortest -movflags +faststart -t ${displayDurationSecond * int.parse(Directory('${videoShortFile}').listSync().length.toString())} -c:v libx264 -preset veryslow -crf 24 "${videoStoredPath.path}/${videoShortFile.split("/").last.toString()}.mp4" -stream_loop -1 -i ${logofile?.path.toString()} -filter_complex "overlay=x=(main_w-overlay_w)-5:y=(main_h-overlay_h)-5,scale=320:240:force_original_aspect_ratio=decrease,pad=320:240:(ow-iw)/2:(oh-ih)/2:color=WhiteSmoke" -max_muxing_queue_size 9999 '; //'scale=320:240
//fully working command with proper images
//     String commandExe =
//                          '-r 1/$displayDurationSecond -framerate 1 -i "${videoShortFile}/%d.jpg" -f mp3 -stream_loop -1 -i ${sound.toString()}  -movflags use_metadata_tags -s 480x320 -shortest -movflags +faststart -t ${displayDurationSecond * int.parse(Directory('${videoShortFile}').listSync().length.toString())} -c:v libx264 -preset veryslow -crf 24 "${videoStoredPath.path}/${videoShortFile.split("/").last.toString()}.mp4" -stream_loop -1 -i ${logofile?.path.toString()} -filter_complex "overlay=x=(main_w-overlay_w)-5:y=(main_h-overlay_h)-5,scale=320:240:force_original_aspect_ratio=decrease,pad=320:240:(ow-iw)/2:(oh-ih)/2" -max_muxing_queue_size 9999 '; //'scale=320:240

//testing command
                      // String commandExe =
                      //     '-r 1/$displayDurationSecond -framerate 1 -i "${videoShortFile}/%d.jpg" -f mp3 -stream_loop -1 -i ${sound.toString()} -t ${displayDurationSecond * int.parse(Directory('${videoShortFile}').listSync().length.toString())} -vf scale=1280:-1 -c:v libx264 -preset veryslow -crf 24 "${videoStoredPath.path}/${videoShortFile.split("/").last.toString()}.mp4" -max_muxing_queue_size 9999'; //

                      Future<int> executionID = fFmpeg.executeAsync(
                          commandExe, (CompletedFFmpegExecution c) {});

                      await executionID.then((ID) async {
                        if (0 < ID) {
                          Future.delayed(Duration(seconds: 30)).then((value) {
                            // print(
                            //     "files of video $ID ${videoStoredPath.listSync().toList()}  commandExe ${Directory('${videoShortFile}').listSync().toList().toString()}");
                            autoUploadShortVideoYEar(
                              "${displayDurationSecond * int.parse(Directory('${videoShortFile}').listSync().toList().length.toString())}",
                              "${Directory('${videoShortFile.toString()}').listSync().first.path}", //before "." has 0 and 1 .. 0 => birthday video and 1=> current year video.
                              videoShortFile
                                  .split("/")
                                  .last
                                  .split(".")
                                  .toList(),
                              File(
                                  '${videoStoredPath.path}/${videoShortFile.split("/").last.toString()}.mp4'),
                              File(
                                  '${videoStoredPath.path}/${videoShortFile.split("/").last.toString()}.mp4'),
                              Directory('${videoStoredPath.path}'),
                            );
                            ////239 girl
                          });
                        }
                      });
                    } catch (e) {
                      print("Errors comming $e");
                    }
                  }
                }
              }).then((value) {});
            });
          } else {}
        }
      } else {}
    });
  }

  static void getShortVideoAndBirthdayVideoImages(List childId) {
    getShortVideoImages({
      "child_id": childId.toList(),
      "year": "${DateTime.now().year.toString()}"
    });
    getLastYearShortVideoImages({"child_id": childId.toList()});
  }

  static void getLastYearShortVideoImages(var modal) {
    print("modal is ${modal}");
    ApiRepository().getLastYEarShortVideoYearlyFiles(modal).then((value) {
      if (value != null) {
        var jsonDataShortVideoImages = jsonDecode(value.body);
        print("value is ${jsonDataShortVideoImages}");
        if (jsonDataShortVideoImages['message'].toString() ==
            "Unauthenticated.") {
          // Get.offAllNamed("/Login");
        } else {
          if (jsonDataShortVideoImages['status'] == 200 &&
              jsonDataShortVideoImages['success'] == true) {
            ShortVideoImages shorVideotLastYearImages =
                ShortVideoImages.fromJson(jsonDataShortVideoImages);
            print(
                "shorVideotLastYearImages ${shorVideotLastYearImages.toJson()}");
            Directory? videoStoredPath =
                Directory('/storage/emulated/0/PYShortVideo');
            if (ConstantFunction.albumImages.existsSync()) {
              ConstantFunction.albumImages.deleteSync(recursive: true);
              ConstantFunction.albumImages.createSync();
            } else {
              ConstantFunction.albumImages.createSync();
            }
            if (videoStoredPath.existsSync()) {
              videoStoredPath.deleteSync(recursive: true);
              videoStoredPath.createSync();
            } else {
              videoStoredPath.createSync();
            }
            Directory? shortVideoDirectory = Directory('${albumImages.path}');

            Directory? shortVideoChilds;
            File? logofile;
            Future.delayed(Duration(seconds: 5)).then((value) async {
              String pathName = path.join(
                  Directory("/storage/emulated/0/Download").path.toString(),
                  "audio.mp3");
              String birthdaySongpathName = path.join(
                  Directory("/storage/emulated/0/Download").path.toString(),
                  "birthdayaudio.mp3");
              try {
                ByteData bytes = await rootBundle.load(
                    soundPathShortVideo); //load sound from assets birthDaysound
                Uint8List soundbytes = bytes.buffer
                    .asUint8List(bytes.offsetInBytes, bytes.lengthInBytes);
                File decodedimgfile =
                    await File(pathName).writeAsBytes(soundbytes);
                sound = decodedimgfile.path.toString();

                ByteData bytesbirthDaysound = await rootBundle.load(
                    soundPathBirthday); //load sound from assets birthDaysound
                Uint8List soundbytesbirthDaysound = bytesbirthDaysound.buffer
                    .asUint8List(bytesbirthDaysound.offsetInBytes,
                        bytesbirthDaysound.lengthInBytes);
                File birthDaysounddecodedimgfile =
                    await File(birthdaySongpathName)
                        .writeAsBytes(soundbytesbirthDaysound);
                birthDaysound = birthDaysounddecodedimgfile.path.toString();
                ByteData logo =
                    await rootBundle.load('assets/images/AppIcon.png');
                Uint8List logobytes = logo.buffer
                    .asUint8List(logo.offsetInBytes, logo.lengthInBytes);

                logofile = await File("/storage/emulated/0/Download/logo.png")
                    .writeAsBytes(logobytes);

                print("birthday song ${birthDaysound}");
                print("shortvideo song ${sound}");
              } catch (e) {
                print("errors song ${e}");
              }

              for (var i = 0;
                  i < shorVideotLastYearImages.shortVideoYearImages.length;
                  i++) {
                for (var j = 0;
                    j <
                        shorVideotLastYearImages
                            .shortVideoYearImages[i].url.length;
                    j++) {
                  shortVideoChilds = Directory(
                      '${shortVideoDirectory.path}/${shorVideotLastYearImages.shortVideoYearImages[i].short}.${shorVideotLastYearImages.shortVideoYearImages[i].childsId}');
                  if (shortVideoChilds?.existsSync() == true) {
                  } else {
                    shortVideoChilds?.createSync();
                  }
                  print(
                      "check urls :-${shorVideotLastYearImages.shortVideoYearImages[i].childsId} ${shorVideotLastYearImages.shortVideoYearImages[i].short}");
                  File renameFile = fileFromDocsDir(shorVideotLastYearImages
                      .shortVideoYearImages[i].url[j]
                      .toString());

                  if (renameFile.path.endsWith("mp4")) {
                  } else {
                    try {
                      Uint8List imgbytes1 = renameFile.readAsBytesSync();
                      File('${shortVideoChilds?.path}/${j}.jpg')
                          .writeAsBytes(imgbytes1);
                    } catch (e) {}
                  }
                }
              }
            }).then((value) {
              Future.delayed(Duration(seconds: 30)).then((value) async {
                List<FileSystemEntity> littlestPath =
                    Directory('${shortVideoDirectory.path}').listSync();
                for (FileSystemEntity entity in littlestPath) {
                  String videoShortFile = entity.path;

                  if (Directory('${videoShortFile}').listSync().isNotEmpty ==
                      true) {
                    try {
                      print("videoShortFile ${videoShortFile}");
                      // original command working

                      String commandExe =
                          '-r 1/$displayDurationSecond -framerate 1 -i "${videoShortFile}/%d.jpg" -f mp3 -stream_loop -1 -i ${videoShortFile.split("/").last.split(".").toList().first.toString() == "0" ? birthDaysound.toString() : sound.toString()}  -movflags use_metadata_tags -s 480x320 -shortest -movflags +faststart -t ${displayDurationSecond * int.parse(Directory('${videoShortFile}').listSync().length.toString())} -c:v libx264 -preset veryslow -crf 24 "${videoStoredPath.path}/${videoShortFile.split("/").last.toString()}.mp4" -stream_loop -1 -i ${logofile?.path.toString()} -filter_complex "overlay=x=(main_w-overlay_w)-5:y=(main_h-overlay_h)-5,scale=320:240:force_original_aspect_ratio=decrease,pad=320:240:(ow-iw)/2:(oh-ih)/2:color=WhiteSmoke" -max_muxing_queue_size 9999 '; //'scale=320:240
//fully working command with proper images
//     String commandExe =
//                          '-r 1/$displayDurationSecond -framerate 1 -i "${videoShortFile}/%d.jpg" -f mp3 -stream_loop -1 -i ${sound.toString()}  -movflags use_metadata_tags -s 480x320 -shortest -movflags +faststart -t ${displayDurationSecond * int.parse(Directory('${videoShortFile}').listSync().length.toString())} -c:v libx264 -preset veryslow -crf 24 "${videoStoredPath.path}/${videoShortFile.split("/").last.toString()}.mp4" -stream_loop -1 -i ${logofile?.path.toString()} -filter_complex "overlay=x=(main_w-overlay_w)-5:y=(main_h-overlay_h)-5,scale=320:240:force_original_aspect_ratio=decrease,pad=320:240:(ow-iw)/2:(oh-ih)/2" -max_muxing_queue_size 9999 '; //'scale=320:240

//testing command
                      // String commandExe =
                      //     '-r 1/$displayDurationSecond -framerate 1 -i "${videoShortFile}/%d.jpg" -f mp3 -stream_loop -1 -i ${sound.toString()} -t ${displayDurationSecond * int.parse(Directory('${videoShortFile}').listSync().length.toString())} -vf scale=1280:-1 -c:v libx264 -preset veryslow -crf 24 "${videoStoredPath.path}/${videoShortFile.split("/").last.toString()}.mp4" -max_muxing_queue_size 9999'; //

                      Future<int> executionID = fFmpeg.executeAsync(
                          commandExe, (CompletedFFmpegExecution c) {});

                      await executionID.then((ID) async {
                        if (0 < ID) {
                          Future.delayed(Duration(seconds: 30)).then((value) {
                            // print(
                            //     "files of video $ID ${videoStoredPath.listSync().toList()}  commandExe ${Directory('${videoShortFile}').listSync().toList().toString()}");
                            autoUploadShortVideoYEar(
                              "${displayDurationSecond * int.parse(Directory('${videoShortFile}').listSync().toList().length.toString())}",
                              "${Directory('${videoShortFile.toString()}').listSync().first.path}", //before "." has 0 and 1 .. 0 => birthday video and 1=> current year video.
                              videoShortFile
                                  .split("/")
                                  .last
                                  .split(".")
                                  .toList(),
                              File(
                                  '${videoStoredPath.path}/${videoShortFile.split("/").last.toString()}.mp4'),
                              File(
                                  '${videoStoredPath.path}/${videoShortFile.split("/").last.toString()}.mp4'),
                              Directory('${videoStoredPath.path}'),
                            );
                          });
                        }
                      });
                    } catch (e) {
                      print("Errors comming $e");
                    }
                  }
                }
              }).then((value) {});
            });
          } else {}
        }
      } else {}
    });
  }

  //0 not available and 1 is already uploaded short video and birthday video
  static void getChildrens() {
    controller.updateuserChildrensDelete();
    ApiRepository().getUserChilds().then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          // Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            UserChildrens userchildrens = UserChildrens.fromJson(jsonData);

            controller.updateuserChildrens(userchildrens.data);
            controller.updatelengthChecked(userchildrens.data.length);

            List childId = [];
            childId.clear();
            for (var i = 0;
                i < int.parse(userchildrens.data.length.toString());
                i++) {
              if (userchildrens.data[i].isSort != 0 &&
                  userchildrens.data[i].isBirthday != 0) {
                print("already upload video ");
                // print(
                //     "Short video have to  upload for this child  ${userchildrens.data[i].isSort} and isBirthday ${userchildrens.data[i].isBirthday}");

                //if isSort =1 || isBirthday=1 means videos already uploaded
                // if (ConstantFunction.albumImages.existsSync()) {
                //   ConstantFunction.albumImages.deleteSync(recursive: true);
                //   ConstantFunction.albumImages.createSync();
                //   ConstantFunction.getUsersAlbums();
                // } else {
                //   ConstantFunction.albumImages.createSync();
                //   ConstantFunction.getUsersAlbums();
                // }
              } else {
                print(
                    "not uploaded video ${userchildrens.data[i].childs_id} isSort ${userchildrens.data[i].isSort} isBirthday ${userchildrens.data[i].isBirthday}");
                childId.add(userchildrens.data[i].childs_id);
              }
            }
            //past year same month short video

            // year short video and birthday video...
            if (childId.isNotEmpty) {
              getShortVideoAndBirthdayVideoImages(childId);
            }

            // getShortVideoImages({
            //   "child_id": childId.toList(),
            //   "year": "${DateTime.now().year.toString()}"
            // });
          } else {}
        }
      } else {}
    });
  }

  static void getUserProfile() {
    Future.delayed(Duration(milliseconds: 50)).then((value) {
      controller.updateuserProfileRespons(null);
    });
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

  static Future<File> getFilePath(var imgbytes1, var id, var i,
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

  static Future checkVideoDirectory() async {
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

  static Future checkDirectoryPath(
      Directory childDirectory, var albumId) async {
    Directory childAlbumImages = Directory('${childDirectory.path}/$albumId');
    List<FileSystemEntity>? _files;
    if ((await childAlbumImages.exists())) {
      List<FileSystemEntity> _oldfiles;

      _oldfiles =
          childAlbumImages.listSync(recursive: true, followLinks: false);

      if (childAlbumImages.listSync().isNotEmpty) {
        // albumImages.deleteSync(recursive: true);
        // albumImages.create();
        print("exist");
        return true;
      }
    } else {
      print("not exist");
      await childAlbumImages.create();
      return true;
    }
  }

  static Future createShortVideo(UserChildAlbumContent userChildAlbumContent,
      var albumId, var childId) async {
    Directory childDirectory = Directory('${albumImages.path}/$childId');
    if ((await childDirectory.exists())) {
      if (childDirectory.listSync().isNotEmpty) {
        // albumImages.deleteSync(recursive: true);
        // albumImages.create();
        print("exist $childDirectory");
      }
    } else {
      print("not exist");
      await childDirectory.create();
    }

    print("exist ${childDirectory.path}");
    if (childId.toString() ==
        userChildAlbumContent.data.first.childId.toString()) {
      for (var i = 0;
          (i < int.parse(userChildAlbumContent.data.length.toString()) &&
              i < 15);
          i++) {
        if (userChildAlbumContent.data[i].url.toString().endsWith("mp4")) {
        } else {
          checkDirectoryPath(childDirectory, albumId).then((value) async {
            Uint8List imgbytes1 =
                fileFromDocsDir(userChildAlbumContent.data[i].url.toString())
                    .readAsBytesSync();
            print(imgbytes1.toString());
            await getFilePath(imgbytes1, albumId, i, childDirectory, childId);
          });
        }
      }
    } else {
      for (var i = 0;
          (i < int.parse(userChildAlbumContent.data.length.toString()) &&
              i < 15);
          i++) {
        if (userChildAlbumContent.data[i].url.toString().endsWith("mp4")) {
        } else {
          checkDirectoryPath(childDirectory, albumId).then((value) async {
            Uint8List imgbytes1 =
                fileFromDocsDir(userChildAlbumContent.data[i].url.toString())
                    .readAsBytesSync();
            print(imgbytes1.toString());
            await getFilePath(imgbytes1, albumId, i, childDirectory, childId);
          });
        }
      }
    }

    Future.delayed(Duration(seconds: 5)).then((value) async {
      String pathName = path.join(
          Directory("/storage/emulated/0/Download").path.toString(),
          "audio.mp3");

      try {
        ByteData bytes =
            await rootBundle.load(soundPathShortVideo); //load sound from assets
        Uint8List soundbytes =
            bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes);
        File decodedimgfile = await File(pathName).writeAsBytes(soundbytes);
        sound = decodedimgfile.path.toString();
      } catch (e) {}

      Directory childDirectory = Directory('${albumImages.path}');
      print("childDirectory ${childDirectory.path}");
      videoLength = 0.0;
      ByteData logo = await rootBundle.load('assets/images/AppIcon.png');
      Uint8List logobytes =
          logo.buffer.asUint8List(logo.offsetInBytes, logo.lengthInBytes);

      File logofile = await File("/storage/emulated/0/Download/logo.png")
          .writeAsBytes(logobytes);

      List<FileSystemEntity> childs = childDirectory.listSync();
      for (FileSystemEntity child in childs) {
        Directory childDirectory = Directory('${child.path}');
        print("Child and there albums ${childDirectory.listSync()}");
        List<FileSystemEntity> childAlbums = childDirectory.listSync();
        //   print("Child and there albums ${childAlbums}");

        for (FileSystemEntity album in childAlbums) {
          Directory childalbumDirectory = Directory('${album.path}');

          List<FileSystemEntity> albumFiles = childalbumDirectory.listSync();

          videoLength = displayDurationSecond *
              int.parse(childalbumDirectory.listSync().length.toString());
          childShortVideo = Directory('${childDirectory.path}/video');
          for (FileSystemEntity files in albumFiles) {
            if (childShortVideo?.existsSync() == true) {
            } else {
              childShortVideo?.createSync();
            }

            if (childDirectory.path.split("/").skip(4).first.toString() ==
                files.path.split("/").skip(4).first.toString()) {
              if (files.path.endsWith("video")) {
              } else {
                var rng = math.Random.secure();

                File renameFile = File(files.path.toString());

                Uint8List imgbytes1 = renameFile.readAsBytesSync();

                await File(
                        '${childShortVideo?.path}/${files.path.split("/").last.split(".").first}${rng.nextInt(100)}.jpg')
                    .writeAsBytes(imgbytes1);
              }
            }
          }

          // autoUploadShortVideo(
          //     '/storage/emulated/0/LittlestShortVideo/video$albumId.mp4',
          //     videoLength);

        }
        List<FileSystemEntity>? shortVideos = childShortVideo?.listSync();

        for (var i = 0;
            i < int.parse(shortVideos?.length.toString() ?? '');
            i++) {
          shortVideos?[i].rename("${childShortVideo?.path}/$i.jpg");
        }
        //  log("Directory Checking allimages ${}");
        try {
          //original command

          String commandExe =
              '-r 1/$displayDurationSecond -framerate 1 -i "${childDirectory.path}/video/%d.jpg" -f mp3 -stream_loop -1 -i ${sound.toString()}  -movflags use_metadata_tags -s 480x320 -shortest -movflags +faststart -t ${displayDurationSecond * int.parse(Directory('${childDirectory.path}/video/').listSync().length.toString())} -c:v libx264 -preset veryslow -crf 24 "${childShortVideo?.path}/shortvideo.mp4" -stream_loop -1 -i ${logofile.path.toString()} -filter_complex "overlay=x=(main_w-overlay_w)-5:y=(main_h-overlay_h)-5,scale=320:240:force_original_aspect_ratio=decrease,pad=320:240:(ow-iw)/2:(oh-ih)/2:color=WhiteSmoke" -max_muxing_queue_size 9999';
          print("childShortVideocommandExe  ${commandExe}");
          // String commandExe =
          //     '-r 1/$displayDurationSecond -framerate 1 -i "${childDirectory.path}/video/%d.jpg" -f mp3 -stream_loop -1 -i ${sound.toString()}  -movflags use_metadata_tags -s 480x320 -shortest -movflags +faststart -t ${displayDurationSecond * int.parse(Directory('${childDirectory.path}/video/').listSync().length.toString())}  "${childShortVideo?.path}/shortvideo.mp4"';

          //testing but working for logo below command
          // String commandExe =
          //     "-i '/storage/emulated/0/DCIM/Camera/Video.mp4' -i ${logofile.path.toString()} -filter_complex 'overlay=10:main_h-overlay_h-10' '${littlestShortVideo.path}/video.mp4'";

          Future<int> executionid =
              fFmpeg.executeAsync(commandExe, (CompletedFFmpegExecution c) {});
          print(
              "Completed execution of ffmpeg ${executionid.whenComplete(() => null)} :");

          await executionid.then((ID) {
            if (0 < ID) {
              Future.delayed(Duration(seconds: 30)).then((value) {
                List<FileSystemEntity> videospath =
                    Directory('${albumImages.path}').listSync();
                for (FileSystemEntity entity in videospath) {
                  String videoShort = entity.path;
                  // Directory('${videoShort}/video/').listSync();
                  print(
                      " directory videospath is ${File('${videoShort}/video/shortvideo.mp4')} createdate :- ${File('${videoShort}/video/shortvideo.mp4').lastModifiedSync().toString().substring(0, 10)} videoLEngth ${displayDurationSecond * (int.parse(Directory('${videoShort}/video/').listSync().length.toString()) - 1)}  thumbnail ${Directory('${videoShort}/video/').listSync().first.path}");
                  autoUploadShortVideo(
                      "${displayDurationSecond * (int.parse(Directory('${videoShort}/video/').listSync().length.toString()) - 1)}",
                      "${Directory('${videoShort}/video/').listSync().first.path}",
                      "${Directory('${videoShort}/video/').listSync().first.path.split("/").skip(4).first.toString()}",
                      "${File('${videoShort}/video/shortvideo.mp4').lastModifiedSync().toString().substring(0, 10)}",
                      File('${videoShort}/video/shortvideo.mp4'),
                      Directory('${videoShort}/video/'));
                }
              });
            }
          });
        } catch (e) {}
      }
    });
  }

  static void getAllAlbums(albumId, var childId) async {
    await ApiRepository().getUserChildContentByAlbumID(albumId).then((value) {
      if (value != null) {
        //controller.updateuserChildAlbumContent(null);
        var jsonData = jsonDecode(value);

        if (jsonData['message'].toString() == "Unauthenticated.") {
          // Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            UserChildAlbumContent userChildAlbumContent =
                UserChildAlbumContent.fromJson(jsonData);

            createShortVideo(userChildAlbumContent, albumId, childId);
          }
        }
      } else {}
    });
  }

  static void getUsersAlbums() async {
    allFiles.clear();
    childID.clear();
    albumID.clear();
    if ((await albumImages.exists())) {
      if (albumImages.listSync().isNotEmpty) {
        // albumImages.deleteSync(recursive: true);
        // albumImages.create();
        print("exist");
      }
    } else {
      print("not exist");
      await albumImages.create();
    }
    ApiRepository().getUserAlbums().then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          // Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            if (jsonData['data'].isNotEmpty == true) {
              userchildAlbum = UsersChildAlbums.fromJson(jsonData);

              userchildAlbum?.data?.forEach((album) {
                if ((album.postType.toString() == "album")) {
                  final oldAlbumDate = DateTime(
                      getAlbumLastYearDate("${album.date.toString()}").year,
                      getAlbumLastYearDate("${album.date.toString()}").month,
                      getAlbumLastYearDate("${album.date.toString()}").day);

                  final todayDate = DateTime.now();
                  final difference = todayDate.subtract(Duration(days: 365));
                  print(
                      "oldAlbumDate album id  ${album.id}  and created date ${album.date} oldAlbumDate $oldAlbumDate todayDate $todayDate difference ${difference.year}:${difference.month}");
                  if (difference.year == oldAlbumDate.year &&
                      difference.month == oldAlbumDate.month) {
                    print(
                        "oldAlbumDate match this albums ${album.toString()} one year : ${difference}");

                    getAllAlbums(album.id, album.child_id);
                  } else {
                    print(
                        "oldAlbumDate not match this album : ${album.id} : childid :- ${album.child_id} ");
                  }
                }
              });
            } else {}
          } else {}
        }
      } else {}
    });
  }
}

void shortVideoGenerate() {
  ConstantFunction.checkVideoDirectory();

  ConstantFunction.getChildrens();
}
