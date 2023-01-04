// import 'dart:io';

// import 'package:chip_list/chip_list.dart';
// import 'package:comment_box/comment/comment.dart';
// import 'package:flick_video_player/flick_video_player.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:like_button/like_button.dart';
// import 'package:network_to_file_image/network_to_file_image.dart';
// import 'package:photo_view/photo_view.dart';
// import 'package:share_plus/share_plus.dart';

// import 'package:path/path.dart' as path;
// import 'package:video_player/video_player.dart';
// import '../../UserTimeline.dart';

// class JournalPreviewAlbumImageAndVideo extends StatefulWidget {
//   const JournalPreviewAlbumImageAndVideo({Key? key}) : super(key: key);

//   @override
//   State<JournalPreviewAlbumImageAndVideo> createState() =>
//       _JournalPreviewAlbumImageAndVideoState();
// }

// class _JournalPreviewAlbumImageAndVideoState
//     extends State<JournalPreviewAlbumImageAndVideo> {
//   final formKeydata = GlobalKey<FormState>();

//   FlickManager? flickManager;

//   VideoPlayerController? videoPlayerController;
//   final TextEditingController commentControllers = TextEditingController();

//   List filedata = [
//     {
//       'name': 'Adeleye Ayodeji',
//       'pic': 'https://picsum.photos/300/30',
//       'message': 'I love to code'
//     },
//     {
//       'name': 'Biggi Man',
//       'pic': 'https://picsum.photos/300/30',
//       'message': 'Very cool'
//     },
//     {
//       'name': 'Biggi Man',
//       'pic': 'https://picsum.photos/300/30',
//       'message': 'Very cool'
//     },
//     {
//       'name': 'Biggi Man',
//       'pic': 'https://picsum.photos/300/30',
//       'message': 'Very cool'
//     },
//     {
//       'name': 'Adeleye Ayodeji',
//       'pic': 'https://picsum.photos/300/30',
//       'message': 'I love to code'
//     },
//     {
//       'name': 'Biggi Man',
//       'pic': 'https://picsum.photos/300/30',
//       'message': 'Very cool'
//     },
//     {
//       'name': 'Biggi Man',
//       'pic': 'https://picsum.photos/300/30',
//       'message': 'Very cool'
//     },
//     {
//       'name': 'Biggi Man',
//       'pic': 'https://picsum.photos/300/30',
//       'message': 'Very cool'
//     },
//     {
//       'name': 'Adeleye Ayodeji',
//       'pic': 'https://picsum.photos/300/30',
//       'message': 'I love to code'
//     },
//     {
//       'name': 'Biggi Man',
//       'pic': 'https://picsum.photos/300/30',
//       'message': 'Very cool'
//     },
//     {
//       'name': 'Biggi Man',
//       'pic': 'https://picsum.photos/300/30',
//       'message': 'Very cool'
//     },
//     {
//       'name': 'Biggi Man',
//       'pic': 'https://picsum.photos/300/30',
//       'message': 'Very cool'
//     },
//   ];

//   List<String> options = [
//     'family trip',
//     'walking for the first time',
//     'Birthday'
//   ];
//   File fileFromDocsDir(String filename) {
//     // log("filename $filename  and appDocsDir!.path ${appDocsDir!.path}");
//     String pathName = path.join(appDocsDir!.path, filename);
//     return File(pathName);
//   }

//   NetworkToFileImage getImages(var url) {
//     return NetworkToFileImage(
//       url: "${url}",
//       file: fileFromDocsDir("${url.toString()}"),
//       debug: true,
//     );
//   }

//   Widget getVideo(var url) {
//     flickManager = FlickManager(
//       videoPlayerController: VideoPlayerController.network(url.toString(),
//           videoPlayerOptions: VideoPlayerOptions(
//               mixWithOthers: true, allowBackgroundPlayback: false)),
//       autoPlay: true,
//     );

//     if (flickManager == null) {
//       return Text("data");
//     } else {
//       return FlickVideoPlayer(
//         flickVideoWithControls: FlickVideoWithControls(
//           controls: FlickPortraitControls(
//             progressBarSettings:
//                 FlickProgressBarSettings(playedColor: Colors.blue),
//           ),
//           videoFit: BoxFit.contain,
//           backgroundColor: Colors.transparent,
//         ),
//         flickManager: flickManager!,
//       );
//       ;
//     }
//   }

//   Widget body(var url) {
//     return Container(
//       color: Colors.black,
//       child: (url.toString().endsWith("mp4"))
//           ? Center(
//               child: Container(
//                   alignment: Alignment.center,
//                   color: Colors.black,
//                   height: Get.size.height * 0.8,
//                   width: Get.size.width,
//                   child: getVideo(url)),
//             )
//           : Center(
//               child: Container(
//                 //color: Colors.red,
//                 height: Get.size.height * 0.8,
//                 width: Get.size.width,
//                 child: PhotoView(
//                   basePosition: Alignment.center,
//                   customSize: Size(Get.size.width, Get.size.height * 0.8),
//                   minScale: PhotoViewComputedScale.contained,
//                   maxScale: PhotoViewComputedScale.contained,
//                   imageProvider: getImages(url),
//                 ),
//               ),
//             ),
//     );
//   }

//   Widget commentChild(data) {
//     return ListView(
//       children: [
//         for (var i = 0; i < data.length; i++)
//           Padding(
//             padding: const EdgeInsets.fromLTRB(2.0, 8.0, 2.0, 0.0),
//             child: ListTile(
//               trailing: const Text("1 hour ago",
//                   // textAlign: TextAlign.center,
//                   style: TextStyle(
//                     color: Color(0xFF818181),
//                     fontFamily: "Montserrat",
//                     fontWeight: FontWeight.w400,
//                     letterSpacing: 1,
//                   )),
//               leading: GestureDetector(
//                 onTap: () async {
//                   // Display the image in large form.
//                   print("Comment Clicked");
//                 },
//                 child: Container(
//                   height: 50.0,
//                   width: 50.0,
//                   decoration: const BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.all(Radius.circular(50))),
//                   child: CircleAvatar(
//                       backgroundColor: Colors.white,
//                       radius: 50,
//                       backgroundImage: NetworkImage(data[i]['pic'] + "$i")),
//                 ),
//               ),
//               title: Text(
//                 data[i]['name'],
//                 style: const TextStyle(fontWeight: FontWeight.bold),
//               ),
//               subtitle: Text(data[i]['message']),
//             ),
//           )
//       ],
//     );
//   }

//   getVideoInitialize() async {
//     await videoPlayerController?.initialize();
//   }

//   @override
//   void dispose() {
//     // TODO: implement dispose
//     super.dispose();
//     videoPlayerController?.dispose();
//     flickManager?.dispose();
//   }

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();

//     print(Get.arguments.toString());
//     getVideoInitialize();
//   }

//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//         extendBodyBehindAppBar: true,
//         // backgroundColor: Colors.transparent,
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           centerTitle: true,
//           // actions: [
//           //   IconButton(
//           //     splashRadius: 22,
//           //     constraints: const BoxConstraints(maxWidth: 40),
//           //     onPressed: () {},
//           //     alignment: Alignment.centerLeft,
//           //     visualDensity: VisualDensity.comfortable,
//           //     icon: const Image(
//           //       image: AssetImage("assets/images/Menu.png"),
//           //       color: Colors.white,
//           //     ),
//           //   ),
//           // ],
//           iconTheme: const IconThemeData(color: Colors.white),
//           title: Text("Preview",
//               style: TextStyle(
//                   color: Colors.white,
//                   fontFamily: "Montserrat",
//                   fontWeight: FontWeight.w600,
//                   letterSpacing: 1,
//                   fontSize: 14)),
//         ),
//         body: body(Get.arguments));
//   }
// }
