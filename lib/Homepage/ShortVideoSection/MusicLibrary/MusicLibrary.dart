import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_ffmpeg/flutter_ffmpeg.dart';
import 'package:flutter_video_info/flutter_video_info.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/Constant/ConstantDetail.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

import '../../../Constant/LoaderClass.dart';
import '../../../StateManagement/MyController.dart';
import '../../../VoiceMessanger/Voice_message.dart';

class SoundTrack extends StatefulWidget {
  SoundTrack({Key? key}) : super(key: key);

  @override
  State<SoundTrack> createState() => _SoundTrackState();
}

class _SoundTrackState extends State<SoundTrack> {
  MyController controller = Get.put(MyController());
  OverlayEntry? loader;
  AudioPlayer? player;
  Future<String>? getThumb(videoFile) async {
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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    player = AudioPlayer(playerId: "1");
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    player?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context,
        text: "Please Wait Short Video is Creating");
    Widget body() {
      return Container(
          height: height,
          width: width,
          color: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 5),
          child: Obx(() {
            return controller.soundTracks.value.soundTracks?.length == 0
                ? Container(
                    alignment: Alignment.center,
                    child: Text(
                      "Sound Tracks Not Available in Download Folder",
                      softWrap: true,
                      style: TextStyle(
                        color: Color(0xFF818181),
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                      ),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    itemCount:
                        controller.soundTracks.value.soundTracks?.length ?? 0,
                    itemBuilder: ((context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: ListTile(
                          contentPadding: EdgeInsets.symmetric(horizontal: 0),
                          horizontalTitleGap: 0,
                          onTap: () async {
                            player?.pause();

                            player = AudioPlayer(playerId: "1");

                            Overlay.of(context)!.insert(loader!);
                            print(controller
                                .soundTracks.value.soundTracks?[index].path
                                .toString()
                                .split("/")
                                .skip(5)
                                .first
                                .split(".")
                                .first
                                .toString());
                            Directory dir = Directory(
                                '/storage/emulated/0/LittlestShortVideo/');
                            if ((await dir.exists())) {
                              dir.deleteSync(recursive: true);
                              dir.create();
                            } else {
                              dir.create();
                            }
                            final path =
                                Directory("storage/emulated/0/ShortVideo/");

                            ///storage/emulated/0/ShortVideo/0.jpg
                            if ((await path.exists())) {
                              if (path.listSync().isNotEmpty) {
                                final FlutterFFmpeg fFmpeg = FlutterFFmpeg();
                                print(int.parse(
                                    path.listSync().length.toString()));

                                var videoLength;
                                String soundPath = "";
                                int displayDurationSecond = 5;
                                soundPath = controller.soundTracks.value
                                        .soundTracks?[index].path
                                        .toString() ??
                                    "";
                                videoLength = displayDurationSecond *
                                    int.parse(
                                        path.listSync().length.toString());

                                String videoStoragePath = "";
                                String commandExe =
                                    '-r 1/$displayDurationSecond -framerate 1 -i ${'storage/emulated/0/ShortVideo/%d.jpg'} -f mp3 -stream_loop -1 -i $soundPath -vf scale=500:-1 -movflags use_metadata_tags -s 480x320 -vf "pad=ceil(iw/2)*2:ceil(ih/2)*2,format=yuv420p" -shortest -movflags +faststart  -t $videoLength "/storage/emulated/0/LittlestShortVideo/${controller.soundTracks.value.soundTracks?[index].path.toString().split("/").skip(5).first.split(".").first.toString()}.mp4" ';
                                print(commandExe);
                                fFmpeg.execute(commandExe).then((rc) async {
                                  print("execute with rc $rc");
                                  if (int.parse(rc.toString()) == 0) {
                                    videoStoragePath =
                                        "/storage/emulated/0/LittlestShortVideo/${controller.soundTracks.value.soundTracks?[index].path.toString().split("/").skip(5).first.split(".").first.toString()}.mp4";
                                    File shortVideoFile =
                                        File(videoStoragePath.toString());

                                    print(shortVideoFile.toString());
                                    Loader.hideLoader(loader!);

                                    final videoInfo = FlutterVideoInfo();

                                    var info = videoInfo.getVideoInfo(
                                        shortVideoFile.path.toString());
                                    var information = await info;
                                    print(information?.duration.toString());
                                    double seconds =
                                        ((information!.duration! / 1000) / 60);

                                    // double minutes = 0.0;

                                    // if (seconds >= 60.0) {
                                    //   minutes = (seconds / 60);
                                    //   print(minutes.toStringAsFixed(2));
                                    // }

                                    // // String minutesStr =
                                    // //     (minutes % 60).toString().padLeft(2, '0');

                                    // print(seconds);

                                    var videoCreationdate = shortVideoFile
                                        .lastModifiedSync()
                                        .toString()
                                        .substring(0, 10);
                                    String videoDuration =
                                        seconds.toStringAsFixed(2);
                                    print(videoDuration.toString());
                                    print(seconds.toString());

//200
                                    getThumb(shortVideoFile.path)
                                        ?.then((thumnailPath) {
                                      // print(videoCreationdate);
                                      // print(information.toString());
                                      Loader.hideLoader(loader!);
                                      Get.toNamed("/UploadShortVideo",
                                          arguments: shortVideoFile,
                                          parameters: {
                                            "shortVideoFileDuration":
                                                videoDuration,
                                            "shortVideoFilevideoCreationdate":
                                                videoCreationdate,
                                            "shortVideoFileThumbnail":
                                                thumnailPath.toString()
                                          });
                                    });
                                  } else {
                                    Constant.showSnackbar(
                                        msg: "Creation Failed");
                                    Loader.hideLoader(loader!);
                                  }
                                });
                              } else {
                                Constant.showSnackbar(
                                    msg:
                                        "Selected Files Deleted Please Reselect Images");
                                Loader.hideLoader(loader!);
                              }
                            } else {
                              Constant.showSnackbar(
                                  msg:
                                      "Folder Not Found Please Reselect Images");
                              Loader.hideLoader(loader!);
                            }
                            // //Logic for creating short video
                            // //1 image = 5 sec fix duration to show image
                            // // 4 images = User can select lots of images.
                            // // 5*100 = 500 sec
                            // log(availableAlbums.toList().toString());
                            // final FlutterFFmpeg fFmpeg = FlutterFFmpeg();
                            // if (await Permission.storage
                            //     .request()
                            //     .isGranted) {
                            //   String commandExe =
                            //       '-r 1/5 -framerate 1 -i ${'/storage/emulated/0/Documents/*'} -f mp3 -stream_loop -1 -i ${'/storage/emulated/0/Download/Song.mp3'} -pix_fmt yuv420p -t 50 "/storage/emulated/0/Movies/output.mp4"';

                            //   fFmpeg.execute(commandExe).then((rc) {
                            //     print("execute with rc $rc");
                            //     Share.shareFiles([
                            //       '/storage/emulated/0/Movies/output.mp4'
                            //     ]);
                            //   });
                            // }
                          },
                          title: VoiceMessage(
                              onPlay: () {}, // Do something when voice played.
                              player: player!,
                              meBgColor: Colors.blue,
                              audioSrc: controller
                                  .soundTracks.value.soundTracks?[index].path,
                              me: true,
                              played: true),
                        ),
                      );
                    }));
          }));
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
        title: const Text("Sound Track",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF6790D3),
              fontFamily: "Montserrat",
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            )),
      ),
      body: body(),
    );
  }
}
