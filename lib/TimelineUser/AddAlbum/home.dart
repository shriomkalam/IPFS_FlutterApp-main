// import 'dart:async';
// import 'dart:convert';
// import 'dart:developer';
// import 'dart:io';
// import 'package:flutter_video_info/flutter_video_info.dart';
// import 'package:intl/intl.dart';
// import 'package:collection/collection.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:get/get.dart';
// import 'package:ipfs_family_album/Constant/ConstantDetail.dart';
// import 'package:ipfs_family_album/StateManagement/MyController.dart';
// import 'package:media_gallery2/media_gallery2.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:photo_gallery/photo_gallery.dart' as p;
// import 'package:photo_gallery/photo_gallery.dart';
// import 'package:transparent_image/transparent_image.dart';
// import 'package:video_player/video_player.dart';

// import 'package:media_gallery2/media_gallery2.dart' as m;

// import 'AddAlbum.dart';

// class MyApp extends StatefulWidget {
//   const MyApp({Key? key, required this.childId}) : super(key: key);

//   final String childId;
//   @override
//   _MyAppState createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   List<p.Album>? _albums;
//   List<p.Medium>? _media;
//   bool _loading = false;
//   List availableAlbums = [];
//   List<m.MediaCollection>? medialCollectionsAlbums;
//   // List albumImagDAta=[];
//   List data = [];
//   List<MediaCollection> mediaCollection = [];
//   MyController controller = Get.put(MyController());

//   @override
//   void initState() {
//     super.initState();
//     _loading = true;
//     initAsync();
//   }

//   Future<void> initAsync() async {
//     print(widget.childId.toString());

//     if (await _promptPermissionSetting()) {
//       List<p.Album> albums = await p.PhotoGallery.listAlbums(
//           mediumType: p.MediumType.image, hideIfEmpty: true);
//       final List collections = await MediaGallery.listMediaCollections(
//         mediaTypes: [MediaType.image, MediaType.video],
//       );

//       // for (var element in collections) {
//       //   mediaCollection.add(element);
//       // }

//       // collections.forEach((collection) {

//       //   log("Galler ${collection.getMedias()}}");
//       // });
//       setState(() {
//         // _albums = albums;
//         medialCollectionsAlbums = collections.cast<MediaCollection>();
//         _loading = false;
//       });

//       log("Galler ${medialCollectionsAlbums}}");
//     }
//     setState(() {
//       _loading = false;
//     });
//     availableAlbums.clear();
//     controller.updateselectedAlbumImagesCount(0);
//   }

//   Future<bool> _promptPermissionSetting() async {
//     if (Platform.isIOS &&
//             await Permission.storage.request().isGranted &&
//             await Permission.photos.request().isGranted ||
//         Platform.isAndroid && await Permission.storage.request().isGranted) {
//       return true;
//     }
//     return false;
//   }

//   getAlbum(m.MediaCollection album) async {
//     // m.MediaPage mediaPage = await album.getMedias(mediaType: MediaType.video);
//     // log(mediaPage.mediaType.toString());
//     final m.MediaPage imagePage = await album.getMedias(
//       mediaType: MediaType.image,
//     );

//     final m.MediaPage videoPage = await album.getMedias(
//       mediaType: MediaType.video,
//     );

//     // _media = mediaPage.items;
//     //controller.updateselectedAlbumlength(allMedias.length);

//     print("availableAlbums ${availableAlbums.toList().toString()}");
//     log(controller.selectedAlbumImages.value.selectedAlbumImages.toString());

//     Get.to(() => AlbumPage(album, controller))?.then((value) {
//       details.forEach((List<Map<dynamic, dynamic>> e) {
//         //   log(e.toString());
//         e.forEach((Map<dynamic, dynamic> element) {
//           //log(element.toString());
//           if (element.isNotEmpty) {
//             availableAlbums.add(element);

//             print("availableAlbums ${availableAlbums.toList().toString()}");
//           }
//         });
//       });
//       if (availableAlbums.isNotEmpty) {
//         controller.updateselectedAlbumImagesCount(availableAlbums.length);
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;

//     return Scaffold(
//         resizeToAvoidBottomInset: false,
//         backgroundColor: Colors.white,
//         // appBar: AppBar(
//         //   backgroundColor: Colors.white,
//         //   elevation: 0,
//         //   centerTitle: true,
//         //   iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
//         //   title: const Text("Folders",
//         //       textAlign: TextAlign.center,
//         //       style: TextStyle(
//         //         color: Color(0xFF6790D3),
//         //         fontFamily: "Montserrat",
//         //         fontWeight: FontWeight.w600,
//         //         letterSpacing: 1,
//         //       )),
//         // ),
//         body: _loading
//             ? Center(
//                 child: CircularProgressIndicator(),
//               )
//             : LayoutBuilder(
//                 builder: (context, constraints) {
//                   double gridWidth = (constraints.maxWidth - 20) / 3;
//                   double gridHeight = gridWidth + 33;
//                   double ratio = gridWidth / gridHeight;
//                   return Container(
//                     padding: EdgeInsets.all(5),
//                     child: GridView.count(
//                       childAspectRatio: ratio,
//                       crossAxisCount: 3,
//                       mainAxisSpacing: 5.0,
//                       crossAxisSpacing: 5.0,
//                       children: <Widget>[
//                         ...?medialCollectionsAlbums?.map((mediaDetail) {
//                           return GestureDetector(
//                             onTap: () {
//                               // mediaDetail.getMedias().then((e) {
//                               //   print(e.items.toString());
//                               // });
//                               print(mediaDetail.getMedias().toString());
//                               getAlbum(mediaDetail);
//                             },
//                             child: Column(
//                               children: <Widget>[
//                                 ClipRRect(
//                                   borderRadius: BorderRadius.circular(5.0),
//                                   child: Container(
//                                     color: Colors.grey[300],
//                                     height: gridWidth,
//                                     width: gridWidth,
//                                     child: FadeInImage(
//                                       fit: BoxFit.cover,
//                                       placeholder:
//                                           MemoryImage(kTransparentImage),
//                                       image: p.AlbumThumbnailProvider(
//                                         albumId: mediaDetail.id,
//                                         highQuality: true,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 Container(
//                                   alignment: Alignment.topLeft,
//                                   padding: EdgeInsets.only(left: 2.0),
//                                   child: Text(
//                                     mediaDetail.name,
//                                     maxLines: 1,
//                                     textAlign: TextAlign.start,
//                                     style: TextStyle(
//                                       height: 1.2,
//                                       fontSize: 16,
//                                     ),
//                                   ),
//                                 ),
//                                 Container(
//                                   alignment: Alignment.topLeft,
//                                   padding: EdgeInsets.only(left: 2.0),
//                                   child: Text(
//                                     mediaDetail.count.toString(),
//                                     textAlign: TextAlign.start,
//                                     style: TextStyle(
//                                       height: 1.2,
//                                       fontSize: 12,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           );
//                         }),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//         bottomSheet: Obx(() {
//           return int.parse(controller
//                       .selectedAlbumImagesCount.value.selectedAlbumImagesCount
//                       .toString()) >
//                   0
//               ? BottomSheet(
//                   enableDrag: false,
//                   onClosing: () {},
//                   builder: (cnt) {
//                     return Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         boxShadow: [
//                           BoxShadow(
//                               blurRadius: 1,
//                               color: Colors.grey.shade300,
//                               blurStyle: BlurStyle.outer,
//                               spreadRadius: 0)
//                         ],
//                         // borderRadius: const BorderRadius.only(
//                         //     topLeft: Radius.circular(0),
//                         //     topRight: Radius.circular(0))
//                       ),
//                       height: height * 0.07,
//                       width: width,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 8),
//                             child: ElevatedButton(
//                               style: ButtonStyle(
//                                   backgroundColor: MaterialStateProperty.all(
//                                       Colors.green.shade600),
//                                   shape: MaterialStateProperty.all(
//                                       StadiumBorder())),
//                               onPressed: () {
//                                 // if (controller
//                                 //     .selectChild.value.selectChild!.isEmpty) {
//                                 //   Constant.showSnackbar(
//                                 //       msg: "Please Select Child");
//                                 // } else {
//                                 //   print("available");
//                                 //   log(availableAlbums.toList().toString());
//                                 Get.toNamed(
//                                   "/UploadAlbum",
//                                   arguments: availableAlbums,
//                                 );
//                                 //}
//                               },
//                               child: Text(
//                                   "Next (${controller.selectedAlbumImagesCount.value.selectedAlbumImagesCount.toString()})",
//                                   style: TextStyle(
//                                     fontWeight: FontWeight.w600,
//                                     letterSpacing: 1,
//                                   )),
//                             ),
//                           ),
//                         ],
//                       ),
//                     );
//                   })
//               : const Text("");
//         }));
  
  
//   }
// }

// class AlbumPage extends StatefulWidget {
//   final m.MediaCollection album;
//   final MyController controller;

//   AlbumPage(m.MediaCollection album, this.controller) : album = album;

//   @override
//   State<StatefulWidget> createState() => AlbumPageState();
// }

// class AlbumPageState extends State<AlbumPage> {
//   List<m.Media>? _media;
//   List groupByDate_media = [];

//   var data = [[], []];
//   @override
//   void initState() {
//     super.initState();
//     initAsync();
//   }

//   void initAsync() async {
//     groupByDate_media.clear();
//     m.MediaPage mediaPageImage =
//         await widget.album.getMedias(mediaType: MediaType.image);
//     m.MediaPage mediaPageVideo =
//         await widget.album.getMedias(mediaType: MediaType.video, take: 1000);

//     setState(() {
//       _media = [...mediaPageImage.items, ...mediaPageVideo.items]
//         ..sort((x, y) => y.creationDate.compareTo(x.creationDate));
//       var groupByDate = groupBy(_media!, (m.Media obj) {
//         //  log(obj.creationDate.toString());
//         if (obj.mediaType.toString() == MediaType.image.toString()) {
//           if (obj.creationDate == null) {
//           } else {
//             print('my creation date is : ${int.parse(obj.creationDate)}');
//             var date = new DateTime.fromMillisecondsSinceEpoch(
//                 int.parse(obj.creationDate.toString()) * 1000);

// //video below
//             //DateTime.fromMillisecondsSinceEpoch(
// //              int.parse(obj.creationDate.toString())
//             // print('date: $date');
//             return date.toString().substring(0, 10);
//           }
//         } else {
// //video below
//           //have to check in rahul sir mobile phone of different dates.
//           // if (int.parse(obj.creationDate) == 0) {
//           //   // var dateOFVideo = obj.getFile().then((value) {
//           //   //   print('my video file is : ${value}');

//           //   //   return value?.lastModifiedSync();
//           //   // });
//           //   // var finalDate;
//           //   // {}
//           //   // return finalDate.toString();

//           //   // File? file = await obj.getFile();

//           //   // var modify = file?.lastModifiedSync().toString();

//           //   // print(
//           //   //     'my video file details is : ${modify.toString().substring(0, 10)}');
//           //   // return modify.toString().substring(0, 10);
//           // } else {}

//           var date = DateTime.fromMillisecondsSinceEpoch(
//               int.parse(obj.creationDate.toString()));
//           print('my video date data is : ${date.toString()}');
//           return date.toString().substring(0, 10);
//         }
//       });
//       groupByDate.forEach((key, value) {
//         var data = ({"Date": key, "details": value});
//         groupByDate_media.add(data);
//       });
//       //log(_media?.length.toString() ?? "");

//       //log(groupByDate_media.toList().toString());
//       details = List.generate(groupByDate_media.length,
//           (index) => List.generate(_media?.length ?? 0, (index) => {}));
//       widget.controller.updateselectedAlbumlength(groupByDate_media.length);
// //      log(groupByDate_media.toString());
//     });

//     //have to solve it ...

//     // log(_media.toString());

//     // groupByDate.forEach((date, list) {
//     //   // Header
//     //   print('${date}:');

//     //   // Group
//     //   list.forEach((listItem) {
//     //     // List item
//     //     print('${listItem.id}, ${listItem.creationDate}');
//     //   });
//     //   // day section divider
//     //   print('\n');
//     // });
//   }

//   getDurationOfVideo(var media) async {
//     final videoInfo = FlutterVideoInfo();
//     Media mediaData = media;
//     print(media.runtimeType);
//     var v = await mediaData.getFile();
//     var info = videoInfo.getVideoInfo(v!.path.toString());
//     var information = await info;
//     double minutes = ((information!.duration! / 1000) / 60);
//     String minutesStr = (minutes % 60).toString().padLeft(2, '0');

//     print("duration ${minutes.toStringAsFixed(2)} minutes");
//     // .then((v) {

//     //     info.then((t) {
//     //       print("duration ${t!.duration! / 1000} seconds");

//     //       double minutes = ((t.duration! / 1000) / 60);
//     //       String minutesStr = (minutes % 60).toString().padLeft(2, '0');

//     //       print("duration ${minutes.toStringAsFixed(2)} minutes");
//     //     });
//     //   });

//     return minutes.toStringAsFixed(2);
//   }

//   Future<String>? getImagesFiles(var albumId) async {
//     //  for (var element in albumImages ?? []) {
//     //   print(element['{id'].toString());
//     // }log
//     // log(albumId.toString());

//     final File file = await PhotoGallery.getFile(mediumId: albumId);
//     //log(file.path.toString());

//     return file.path.toString();
//   }

//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       resizeToAvoidBottomInset: false,
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         centerTitle: true,
//         iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
//         title: Text(widget.album.name,
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               color: Color(0xFF6790D3),
//               fontFamily: "Montserrat",
//               fontWeight: FontWeight.w600,
//               letterSpacing: 1,
//             )),
//       ),
//       // appBar: AppBar(
//       //   leading: IconButton(
//       //     icon: Icon(Icons.arrow_back_ios),
//       //     onPressed: () => Navigator.of(context).pop(),
//       //   ),
//       //   title: Text(widget.album.name ?? "Unnamed Album"),
//       // ),
//       body: Container(
//           // color: Colors.green,
//           height: height,
//           width: width,
//           child: groupByDate_media.isNotEmpty
//               ? ListView.builder(
//                   itemCount: groupByDate_media.length,
//                   itemBuilder: ((context, dataindex) {
//                     // print(dataindex);
//                     return Card(
//                       elevation: 0,
//                       // color: Colors.orange,
//                       child: Column(
//                         children: [
//                           ListTile(
//                               minLeadingWidth: 0,
//                               horizontalTitleGap: 0,
//                               contentPadding:
//                                   EdgeInsets.symmetric(horizontal: 5),
//                               title: Text(
//                                 "${groupByDate_media[dataindex]['Date']}",
//                                 style: TextStyle(
//                                   color: Color(0xFF818181),
//                                   fontFamily: "Montserrat",
//                                   fontWeight: FontWeight.w600,
//                                   letterSpacing: 1,
//                                 ),
//                               )
//                               // FutureBuilder(
//                               //     future: groupByDate_media[dataindex]['Date'],
//                               //     builder: (cnt, data) {
//                               //       return (data.connectionState ==
//                               //               ConnectionState.done)
//                               //           ? Text(
//                               //               "${groupByDate_media[dataindex]['Date']}",
//                               //               style: TextStyle(
//                               //                 color: Color(0xFF818181),
//                               //                 fontFamily: "Montserrat",
//                               //                 fontWeight: FontWeight.w600,
//                               //                 letterSpacing: 1,
//                               //               ),
//                               //             )
//                               //           : Text(
//                               //               "aman",
//                               //               style: TextStyle(
//                               //                 color: Color(0xFF818181),
//                               //                 fontFamily: "Montserrat",
//                               //                 fontWeight: FontWeight.w600,
//                               //                 letterSpacing: 1,
//                               //               ),
//                               //             );
//                               //     }),
//                               ),


//                           SingleChildScrollView(
//                             physics: ScrollPhysics(),
//                             child: Container(
//                                 // color: Colors.red,
//                                 width: width,
//                                 child: GridView.builder(
//                                     physics: NeverScrollableScrollPhysics(),
//                                     shrinkWrap: true,
//                                     itemCount: groupByDate_media[dataindex]
//                                                 ['details']
//                                             .length ??
//                                         0,
//                                     gridDelegate:
//                                         SliverGridDelegateWithFixedCrossAxisCount(
//                                       crossAxisCount: 3,
//                                       mainAxisSpacing: 1.5,
//                                       crossAxisSpacing: 1.5,
//                                     ),
//                                     itemBuilder: (cnt, index) {
//                                       return GestureDetector(
//                                           onTap: () {
//                                             getImagesFiles(
//                                                     groupByDate_media[dataindex]
//                                                             ['details']?[index]
//                                                         .id)
//                                                 ?.then((value) => {
//                                                       print("$value"),
//                                                       Get.toNamed(
//                                                           "/PreviewAlbumGallery",
//                                                           arguments:
//                                                               value.toString())
//                                                     });
//                                             print("object");
//                                           },
//                                           child:
//                                               (details[dataindex][index]
//                                                           ['id'] ==
//                                                       groupByDate_media[dataindex]
//                                                                   ['details']
//                                                               ?[index]
//                                                           .id)
//                                                   ? 
                                                  
                                                  
                                                  
                                                  
//                                                   GestureDetector(
//                                                       // onTap: () {
//                                                       //   // getImagesFiles( groupByDate_media[dataindex]
//                                                       //   //       ['details']?[index]
//                                                       //   //   .id)?.then((value) => null);
//                                                       //   //PreviewAlbumGallery
//                                                       //   //groupByDate_media[dataindex]['details']?[index].id
//                                                       // },
//                                                       onTap: () {
//                                                         getImagesFiles(groupByDate_media[
//                                                                         dataindex]
//                                                                     [
//                                                                     'details']?[index]
//                                                                 .id)
//                                                             ?.then((value) => {
//                                                                   print(
//                                                                       "$value"),
//                                                                   Get.toNamed(
//                                                                       "/PreviewAlbumGallery",
//                                                                       arguments:
//                                                                           value
//                                                                               .toString())
//                                                                 });
//                                                         print("object");
//                                                       },

//                                                       child: groupByDate_media[
//                                                                               dataindex]
//                                                                           [
//                                                                           'details']
//                                                                       ?[index]
//                                                                   .mediaType
//                                                                   .toString() ==
//                                                               MediaType.video
//                                                                   .toString()
//                                                           ? FutureBuilder(
//                                                               future: getDurationOfVideo(
//                                                                   groupByDate_media[
//                                                                               dataindex]
//                                                                           [
//                                                                           'details']
//                                                                       ?[index]),
//                                                               builder:
//                                                                   (cnt, data) {
//                                                                 return (data.connectionState ==
//                                                                         ConnectionState
//                                                                             .done)
//                                                                     ? Container(
//                                                                         // child: Text(data
//                                                                         //     .data
//                                                                         //     .toString()),
//                                                                         color: Colors
//                                                                             .grey[300],

//                                                                         child: Stack(
//                                                                             fit:
//                                                                                 StackFit.expand,
//                                                                             children: [
//                                                                               FadeInImage(
//                                                                                 fadeInCurve: Curves.bounceInOut,
//                                                                                 fit: BoxFit.cover,
//                                                                                 placeholder: MemoryImage(kTransparentImage),
//                                                                                 image: p.ThumbnailProvider(
//                                                                                   mediumId: groupByDate_media[dataindex]['details']?[index].id,
//                                                                                   // mediumType:
//                                                                                   //     groupByDate_media[dataindex]
//                                                                                   //             ['details']?[index]
//                                                                                   //         .mediumType,
//                                                                                   highQuality: true,
//                                                                                 ),
//                                                                               ),
//                                                                               Row(
//                                                                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                                                                 mainAxisAlignment: MainAxisAlignment.end,
//                                                                                 children: [
//                                                                                   GestureDetector(
//                                                                                     onTap: () {
//                                                                                       setState(() {
//                                                                                         details[dataindex][index] = {};
//                                                                                       });
//                                                                                       print(details.toString());
//                                                                                       // log(details[dataindex][index]
//                                                                                       //     ['id']);
//                                                                                       // print(groupByDate_media[dataindex]
//                                                                                       //         ['details']?[index]
//                                                                                       //     .id);
//                                                                                     },
//                                                                                     child: Padding(
//                                                                                       padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
//                                                                                       child: CircleAvatar(backgroundColor: Colors.green, radius: 12, child: Icon(Icons.done)),
//                                                                                     ),
//                                                                                   )
//                                                                                 ],
//                                                                               ),
//                                                                               Row(
//                                                                                 crossAxisAlignment: CrossAxisAlignment.end,
//                                                                                 mainAxisAlignment: MainAxisAlignment.end,
//                                                                                 children: [
//                                                                                   Container(
//                                                                                     decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.all(Radius.circular(10))),
//                                                                                     padding: EdgeInsets.symmetric(horizontal: 5),
//                                                                                     child: Text(data.data.toString().replaceAll(".", ":"), style: TextStyle(color: Colors.white, fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 0.5)),
//                                                                                   ),
//                                                                                 ],
//                                                                               )
//                                                                             ]),
//                                                                       )
//                                                                     : Text("");
//                                                               })
//                                                           : Card(
//                                                               child: Container(
//                                                                   // color: Colors.green,
//                                                                   padding:
//                                                                       EdgeInsets
//                                                                           .all(
//                                                                               1),
//                                                                   child: Stack(
//                                                                     fit: StackFit
//                                                                         .expand,
//                                                                     children: [
//                                                                       Container(
//                                                                         width:
//                                                                             width,
//                                                                         height:
//                                                                             height,
//                                                                         child:
//                                                                             FadeInImage(
//                                                                           fit: BoxFit
//                                                                               .cover,
//                                                                           placeholder:
//                                                                               MemoryImage(kTransparentImage),
//                                                                           image:
//                                                                               p.ThumbnailProvider(
//                                                                             mediumId:
//                                                                                 groupByDate_media[dataindex]['details']?[index].id,
//                                                                             // mediumType: groupByDate_media[
//                                                                             //             dataindex]
//                                                                             //         [
//                                                                             //         'details']?[index]
//                                                                             //     .mediumType,
//                                                                             highQuality:
//                                                                                 true,
//                                                                           ),
//                                                                         ),
//                                                                       ),
//                                                                       Row(
//                                                                         crossAxisAlignment:
//                                                                             CrossAxisAlignment.start,
//                                                                         mainAxisAlignment:
//                                                                             MainAxisAlignment.end,
//                                                                         children: [
//                                                                           // Container(
//                                                                           //   decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.all(Radius.circular(10))),
//                                                                           //   padding: EdgeInsets.symmetric(horizontal: 5),
//                                                                           //   child: Text(data.data.toString().replaceAll(".", ":"), style: TextStyle(color: Colors.white, fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 0.5)),
//                                                                           // ),
//                                                                           GestureDetector(
//                                                                             onTap:
//                                                                                 () {
//                                                                               setState(() {
//                                                                                 details[dataindex][index] = {};
//                                                                               });
//                                                                               print(details.toString());
//                                                                               // log(details[dataindex][index]
//                                                                               //     ['id']);
//                                                                               // print(groupByDate_media[dataindex]
//                                                                               //         ['details']?[index]
//                                                                               //     .id);
//                                                                             },
//                                                                             child:
//                                                                                 Padding(
//                                                                               padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
//                                                                               child: CircleAvatar(backgroundColor: Colors.green, radius: 12, child: Icon(Icons.done)),
//                                                                             ),
//                                                                           )
//                                                                         ],
//                                                                       ),
//                                                                     ],
//                                                                   )),
//                                                             ),
//                                                     )
//                                                   : groupByDate_media[dataindex]
//                                                                       ['details']
//                                                                   ?[index]
//                                                               .mediaType
//                                                               .toString() ==
//                                                           MediaType.video
//                                                               .toString()
//                                                       ? FutureBuilder(
//                                                           future: getDurationOfVideo(
//                                                               groupByDate_media[
//                                                                           dataindex]
//                                                                       ['details']
//                                                                   ?[index]),
//                                                           builder: (cnt, data) {
//                                                             return (data.connectionState ==
//                                                                     ConnectionState
//                                                                         .done)
//                                                                 ? Container(
//                                                                     // child: Text(data
//                                                                     //     .data
//                                                                     //     .toString()),
//                                                                     color: Colors
//                                                                             .grey[
//                                                                         300],

//                                                                     child: Stack(
//                                                                         fit: StackFit
//                                                                             .expand,
//                                                                         children: [
//                                                                           FadeInImage(
//                                                                             fadeInCurve:
//                                                                                 Curves.bounceInOut,
//                                                                             fit:
//                                                                                 BoxFit.cover,
//                                                                             placeholder:
//                                                                                 MemoryImage(kTransparentImage),
//                                                                             image:
//                                                                                 p.ThumbnailProvider(
//                                                                               mediumId: groupByDate_media[dataindex]['details']?[index].id,
//                                                                               // mediumType:
//                                                                               //     groupByDate_media[dataindex]
//                                                                               //             ['details']?[index]
//                                                                               //         .mediumType,
//                                                                               highQuality: true,
//                                                                             ),
//                                                                           ),
//                                                                           Row(
//                                                                             crossAxisAlignment:
//                                                                                 CrossAxisAlignment.start,
//                                                                             mainAxisAlignment:
//                                                                                 MainAxisAlignment.end,
//                                                                             children: [
//                                                                               GestureDetector(
//                                                                                 onTap: () {
//                                                                                   setState(() {
//                                                                                     details[dataindex][index] = {
//                                                                                       "id": groupByDate_media[dataindex]['details']?[index].id,
//                                                                                       "mediaType": groupByDate_media[dataindex]['details']?[index].mediaType,
//                                                                                       "width": groupByDate_media[dataindex]['details']?[index].width,
//                                                                                       "height": groupByDate_media[dataindex]['details']?[index].height,
//                                                                                       "creationDate": groupByDate_media[dataindex]['details']?[index].creationDate
//                                                                                     };
//                                                                                   });
//                                                                                 },
//                                                                                 child: Padding(
//                                                                                   padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 0),
//                                                                                   child: CircleAvatar(
//                                                                                     // foregroundColor:
//                                                                                     //     Colors
//                                                                                     //         .white,
//                                                                                     backgroundColor: Colors.white,
//                                                                                     radius: 12.5,
//                                                                                     child: CircleAvatar(
//                                                                                       backgroundColor: Colors.black54,
//                                                                                       radius: 12,
//                                                                                     ),
//                                                                                   ),
//                                                                                 ),
//                                                                               ),
//                                                                             ],
//                                                                           ),
//                                                                           Row(
//                                                                             crossAxisAlignment:
//                                                                                 CrossAxisAlignment.end,
//                                                                             mainAxisAlignment:
//                                                                                 MainAxisAlignment.end,
//                                                                             children: [
//                                                                               Container(
//                                                                                 decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.all(Radius.circular(10))),
//                                                                                 padding: EdgeInsets.symmetric(horizontal: 5),
//                                                                                 child: Text(data.data.toString().replaceAll(".", ":"), style: TextStyle(color: Colors.white, fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 0.5)),
//                                                                               ),
//                                                                             ],
//                                                                           )
//                                                                         ]),
//                                                                   )
//                                                                 : Text("");
//                                                           })
//                                                       : Container(
//                                                           child: Stack(
//                                                           fit: StackFit.expand,
//                                                           children: [
//                                                             Container(
//                                                               color: Colors
//                                                                   .grey[300],
//                                                               child:
//                                                                   FadeInImage(
//                                                                 fit: BoxFit
//                                                                     .cover,
//                                                                 placeholder:
//                                                                     MemoryImage(
//                                                                         kTransparentImage),
//                                                                 image: p
//                                                                     .ThumbnailProvider(
//                                                                   mediumId: groupByDate_media[dataindex]
//                                                                               [
//                                                                               'details']
//                                                                           ?[
//                                                                           index]
//                                                                       .id,
//                                                                   // mediumType:
//                                                                   //     groupByDate_media[dataindex]
//                                                                   //             ['details']?[index]
//                                                                   //         .mediumType,
//                                                                   highQuality:
//                                                                       true,
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                             Row(
//                                                               crossAxisAlignment:
//                                                                   CrossAxisAlignment
//                                                                       .start,
//                                                               mainAxisAlignment:
//                                                                   MainAxisAlignment
//                                                                       .end,
//                                                               children: [
//                                                                 // Container(
//                                                                 //   decoration: BoxDecoration(
//                                                                 //       color: Colors
//                                                                 //           .black26,
//                                                                 //       borderRadius:
//                                                                 //           BorderRadius.all(
//                                                                 //               Radius.circular(
//                                                                 //                   15))),
//                                                                 //   padding: EdgeInsets
//                                                                 //       .symmetric(
//                                                                 //           vertical:
//                                                                 //               2,
//                                                                 //           horizontal:
//                                                                 //               12),
//                                                                 //   child: Text(""),
//                                                                 //)
//                                                                 GestureDetector(
//                                                                   // onTap: () {
//                                                                   //   getImagesFiles(groupByDate_media[dataindex]
//                                                                   //                   [
//                                                                   //                   'details']
//                                                                   //               ?[index]
//                                                                   //           .id)
//                                                                   //       ?.then(
//                                                                   //           (value) => {
//                                                                   //                 print(
//                                                                   //                     "$value"),
//                                                                   //                 Get.toNamed(
//                                                                   //                     "/PreviewAlbumGallery",
//                                                                   //                     arguments: value.toString())
//                                                                   //               });
//                                                                   //   print("object");
//                                                                   // },

//                                                                   onTap: () {
//                                                                     setState(
//                                                                         () {
//                                                                       details[dataindex]
//                                                                           [
//                                                                           index] = {
//                                                                         "id": groupByDate_media[dataindex]['details']?[index]
//                                                                             .id,
//                                                                         "mediaType":
//                                                                             groupByDate_media[dataindex]['details']?[index].mediaType,
//                                                                         "width":
//                                                                             groupByDate_media[dataindex]['details']?[index].width,
//                                                                         "height":
//                                                                             groupByDate_media[dataindex]['details']?[index].height,
//                                                                         "creationDate":
//                                                                             groupByDate_media[dataindex]['details']?[index].creationDate
//                                                                       };
//                                                                     });
//                                                                   },
//                                                                   child:
//                                                                       Padding(
//                                                                     padding: const EdgeInsets
//                                                                             .symmetric(
//                                                                         horizontal:
//                                                                             2,
//                                                                         vertical:
//                                                                             2),
//                                                                     child:
//                                                                         CircleAvatar(
//                                                                       // foregroundColor:
//                                                                       //     Colors
//                                                                       //         .white,
//                                                                       backgroundColor:
//                                                                           Colors
//                                                                               .white,
//                                                                       radius:
//                                                                           12.5,
//                                                                       child:
//                                                                           CircleAvatar(
//                                                                         backgroundColor:
//                                                                             Colors.black54,
//                                                                         radius:
//                                                                             12,
//                                                                       ),
//                                                                     ),
//                                                                   ),
//                                                                 )
//                                                               ],
//                                                             ),
//                                                           ],
//                                                         )));
//                                       //print(index);
//                                       // return GestureDetector(onTap: () {

//                                       // },
//                                       //     //   child: Text("data")
//                                       //     child: Obx(() {
//                                       //   return ((widget
//                                       //                       .controller
//                                       //                       .selectedAlbumImages
//                                       //                       .value
//                                       //                       .selectedAlbumImages?[
//                                       //                           dataindex]
//                                       //                       .toString() ==
//                                       //                   ""
//                                       //               ? "blank"
//                                       //               : widget
//                                       //                           .controller
//                                       //                           .selectedAlbumImages
//                                       //                           .value
//                                       //                           .selectedAlbumImages?[
//                                       //                               dataindex]
//                                       //                               [index]
//                                       //                           .id ==
//                                       //                       groupByDate_media[
//                                       //                                       dataindex]
//                                       //                                   ['details']
//                                       //                               ?[index]
//                                       //                           .id
//                                       //                   ? true
//                                       //                   : false) ==
//                                       //           true)
//                                       //       ? GestureDetector(
//                                       //           onTap: () {
//                                       //             // print(index);
//                                       //             widget.controller
//                                       //                 .updateselectedAlbumImages(
//                                       //                     "",
//                                       //                     groupByDate_media[
//                                       //                                 dataindex]
//                                       //                             ['details'][index]
//                                       //                         .id);
//                                       //           },
//                                       //           child: Container(
//                                       //               color: Colors.red,
//                                       //               child: Stack(
//                                       //                 children: [
//                                       //                   Container(
//                                       //                     width:
//                                       //                         MediaQuery.of(context)
//                                       //                             .size
//                                       //                             .width,
//                                       //                     height:
//                                       //                         MediaQuery.of(context)
//                                       //                             .size
//                                       //                             .height,
//                                       //                     color: Colors.orange,
//                                       //                     child: FadeInImage(
//                                       //                       fit: BoxFit.cover,
//                                       //                       placeholder: MemoryImage(
//                                       //                           kTransparentImage),
//                                       //                       image:
//                                       //                           ThumbnailProvider(
//                                       //                         mediumId: groupByDate_media[
//                                       //                                     dataindex]
//                                       //                                 [
//                                       //                                 'details']?[index]
//                                       //                             .id,
//                                       //                         mediumType: groupByDate_media[
//                                       //                                     dataindex]
//                                       //                                 [
//                                       //                                 'details']?[index]
//                                       //                             .mediumType,
//                                       //                         highQuality: true,
//                                       //                       ),
//                                       //                     ),
//                                       //                   ),
//                                       //                   Padding(
//                                       //                     padding:
//                                       //                         const EdgeInsets.all(
//                                       //                             2.0),
//                                       //                     child: CircleAvatar(
//                                       //                         radius: 15,
//                                       //                         backgroundColor:
//                                       //                             Colors.green,
//                                       //                         child: Icon(
//                                       //                           Icons.done,
//                                       //                           color: Colors.white,
//                                       //                         )),
//                                       //                   )
//                                       //                 ],
//                                       //               )),
//                                       //         )
//                                       //       : Container(
//                                       //           color: Colors.grey[300],
//                                       //           child: FadeInImage(
//                                       //             fit: BoxFit.cover,
//                                       //             placeholder: MemoryImage(
//                                       //                 kTransparentImage),
//                                       //             image: ThumbnailProvider(
//                                       //               mediumId:
//                                       //                   groupByDate_media[dataindex]
//                                       //                           ['details']?[index]
//                                       //                       .id,
//                                       //               mediumType:
//                                       //                   groupByDate_media[dataindex]
//                                       //                           ['details']?[index]
//                                       //                       .mediumType,
//                                       //               highQuality: true,
//                                       //             ),
//                                       //           ),
//                                       //         );
//                                       // }));
//                                     })),
//                           )
//                         ],
//                       ),
//                     );
//                   }))
//               : Center(child: CircularProgressIndicator()))
// //       GridView.count(
// //         crossAxisCount: 3,
// //         mainAxisSpacing: 1.0,
// //         crossAxisSpacing: 1.0,
// //         children: <Widget>[
// //           ...?_media?.map(
// //             (medium) =>
// //
// // GestureDetector(
// //               onTap: () {
// // // Navigator.of(context).push(
// // //                   MaterialPageRoute(builder: (context) => ViewerPage(medium))
// //               },
// //               child: Container(
// //                 color: Colors.grey[300],
// //                 child: FadeInImage(
// //                   fit: BoxFit.cover,
// //                   placeholder: MemoryImage(kTransparentImage),
// //                   image: ThumbnailProvider(
// //                     mediumId: medium.id,
// //                     mediumType: medium.mediumType,
// //                     highQuality: true,
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),controller.selectedAlbumImagesCount.value.selectedAlbumImagesCount

//       ,
//     );
//   }
// }

// class ViewerPage extends StatelessWidget {
//   final p.Medium medium;

//   ViewerPage(p.Medium medium) : medium = medium;

//   @override
//   Widget build(BuildContext context) {
//     DateTime? date = medium.creationDate ?? medium.modifiedDate;
//     return Scaffold(
//       resizeToAvoidBottomInset: false,
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         centerTitle: true,
//         iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
//         title:
//             Text(date != null ? date.toLocal().toString().substring(0, 10) : "",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Color(0xFF6790D3),
//                   fontFamily: "Montserrat",
//                   fontWeight: FontWeight.w600,
//                   letterSpacing: 1,
//                 )),
//       ),
//       // appBar: AppBar(
//       //   leading: IconButton(
//       //     onPressed: () => Navigator.of(context).pop(),
//       //     icon: Icon(Icons.arrow_back_ios),
//       //   ),
//       //   title: date != null ? Text(date.toLocal().toString()) : null,
//       // ),
//       body: Container(
//         alignment: Alignment.center,
//         child: medium.mediumType == p.MediumType.image
//             ? FadeInImage(
//                 fit: BoxFit.cover,
//                 placeholder: MemoryImage(kTransparentImage),
//                 image: p.PhotoProvider(mediumId: medium.id),
//               )
//             : VideoProvider(
//                 mediumId: medium.id,
//               ),
//       ),
//     );
//   }
// }

// class VideoProvider extends StatefulWidget {
//   final String mediumId;

//   const VideoProvider({
//     required this.mediumId,
//   });

//   @override
//   _VideoProviderState createState() => _VideoProviderState();
// }

// class _VideoProviderState extends State<VideoProvider> {
//   VideoPlayerController? _controller;
//   File? _file;

//   @override
//   void initState() {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       initAsync();
//     });
//     super.initState();
//   }

//   Future<void> initAsync() async {
//     try {
//       _file = await p.PhotoGallery.getFile(mediumId: widget.mediumId);
//       _controller = VideoPlayerController.file(_file!);
//       _controller?.initialize().then((_) {
//         // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
//         setState(() {});
//       });
//     } catch (e) {
//       print("Failed : $e");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return _controller == null || !_controller!.value.isInitialized
//         ? Container()
//         : Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: <Widget>[
//               AspectRatio(
//                 aspectRatio: _controller!.value.aspectRatio,
//                 child: VideoPlayer(_controller!),
//               ),
//               FlatButton(
//                 onPressed: () {
//                   setState(() {
//                     _controller!.value.isPlaying
//                         ? _controller!.pause()
//                         : _controller!.play();
//                   });
//                 },
//                 child: Icon(
//                   _controller!.value.isPlaying ? Icons.pause : Icons.play_arrow,
//                 ),
//               ),
//             ],
//           );
//   }
// }
