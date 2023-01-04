import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_video_info/flutter_video_info.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:media_gallery2/media_gallery2.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:photo_gallery/photo_gallery.dart';
import 'package:quds_popup_menu/quds_popup_menu.dart';
import 'package:photo_gallery/photo_gallery.dart' as p;
import 'package:transparent_image/transparent_image.dart';
import 'package:media_gallery2/media_gallery2.dart' as m;

class GalleryWithVideo extends StatefulWidget {
  const GalleryWithVideo({Key? key}) : super(key: key);

  @override
  State<GalleryWithVideo> createState() => _GalleryWithVideoState();
}

// var details;

class _GalleryWithVideoState extends State<GalleryWithVideo> {
  MyController controller = Get.put(MyController());

  var childID;
  bool _loading = false;
  List<p.Album>? _albums;
  List<p.Medium>? _media;
  List availableAlbums = [];
  List<m.MediaCollection>? medialCollectionsAlbums;
  var selectedAlbum;
  var currentFolderName = "All Folder";
  List<m.Media>? _mediadata;
  List groupByDate_media = [];
  // List albumImagDAta=[];
  List data = [];
  List<MediaCollection> mediaCollection = [];
  // getChilds() {
  //   ApiRepository().getUserChildsPet().then((value) {
  //     Future.delayed(Duration(milliseconds: 50))
  //         .then((value) => controller.updateselectChild(""));
  //     //Loader.hideLoader(loader);
  //     if (value != null) {
  //       log(value.toString());
  //       var jsonData = jsonDecode(value);
  //       if (jsonData['status'] == 200 && jsonData['success'] == true) {
  //         // Constant.showSnackbar(msg: jsonData['message']);
  //         // getRelations();

  //         userChildrensWithPet = UserChildrensWithPet.fromJson(jsonData);

  //         setState(() {});
  //       } else {
  //         Constant.showSnackbar(msg: jsonData['message']);
  //       }
  //     } else {
  //       Constant.showSnackbar(msg: "No Internet connection");
  //     }
  //   });
  // }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    //_loading = false;
    initAsync();
  }

  Future<void> initAsync() async {
    // print(widget.childId.toString());

    if (await _promptPermissionSetting()) {
      availableAlbums.clear();
      groupByDate_media.clear();
      controller.updateselectedAlbumImagesCount(0);
      List<p.Album> albums = await p.PhotoGallery.listAlbums(
          mediumType: p.MediumType.video, hideIfEmpty: true);
      final List collections = await MediaGallery.listMediaCollections(
        mediaTypes: [MediaType.video],
      );

      // for (var element in collections) {
      //   mediaCollection.add(element);
      // }

      // collections.forEach((collection) {

      //   log("Galler ${collection.getMedias()}}");
      // });
      setState(() {
        // _albums = albums;
        medialCollectionsAlbums = collections.cast<MediaCollection>();
        getAlbumData(medialCollectionsAlbums?.first, controller);
        _loading = true;
        // selectedAlbum = medialCollectionsAlbums?.first;
      });

      log("Galler ${medialCollectionsAlbums}}");
    }
    controller.details.value.details.clear();
  }

  Future<bool> _promptPermissionSetting() async {
    if (Platform.isIOS &&
            await Permission.storage.request().isGranted &&
            await Permission.photos.request().isGranted ||
        Platform.isAndroid && await Permission.storage.request().isGranted) {
      return true;
    }
    return false;
  }

  void getAlbumData(album, controller) async {
    groupByDate_media.clear();
    controller.updateselectedAlbumImagesCount(0);
    print(album.name.toString());
    // m.MediaPage mediaPageImage =
    //     await album.getMedias(mediaType: MediaType.image);
    m.MediaPage mediaPageVideo =
        await album.getMedias(mediaType: MediaType.video, take: 1000);

    setState(() {
      _mediadata = [...mediaPageVideo.items]
        ..sort((x, y) => y.creationDate.compareTo(x.creationDate));
      print("_mediadata?.toList()");
      print(_mediadata?.toList());
      print(_mediadata?.length);
      var groupByDate = groupBy(_mediadata!, (m.Media obj) {
        //  log(obj.creationDate.toString());
        if (obj.mediaType.toString() == MediaType.image.toString()) {
          if (obj.creationDate == null) {
          } else {
            // print('my creation date is : ${int.parse(obj.creationDate)}');
            var date = new DateTime.fromMillisecondsSinceEpoch(
                int.parse(obj.creationDate.toString()) * 1000);

//video below
            //DateTime.fromMillisecondsSinceEpoch(
//              int.parse(obj.creationDate.toString())
            // print('date: $date');
            return date.toString().substring(0, 10);
          }
        } else {
//video below
          //have to check in rahul sir mobile phone of different dates.
          // if (int.parse(obj.creationDate) == 0) {
          //   // var dateOFVideo = obj.getFile().then((value) {
          //   //   print('my video file is : ${value}');

          //   //   return value?.lastModifiedSync();
          //   // });
          //   // var finalDate;
          //   // {}
          //   // return finalDate.toString();

          //   // File? file = await obj.getFile();

          //   // var modify = file?.lastModifiedSync().toString();

          //   // print(
          //   //     'my video file details is : ${modify.toString().substring(0, 10)}');
          //   // return modify.toString().substring(0, 10);
          // } else {}

          var date = DateTime.fromMillisecondsSinceEpoch(
              int.parse(obj.creationDate.toString()));
          //  print('my video date data is : ${date.toString()}');
          return date.toString().substring(0, 10);
        }
      });
      print("groupByDate.length.toString()");
      print(groupByDate.length.toString());
      groupByDate.forEach((key, value) {
        var data = ({"Date": key, "details": value});
        groupByDate_media.add(data);
      });
      print("groupByDate_media.length.toString()");
      print(groupByDate_media.length.toString());
      print(groupByDate_media.toString());
      //log(_media?.length.toString() ?? "");

      //  log(groupByDate_media.toList().toString());
      // if (details == null) {
      //   details = List.generate(groupByDate_media.length,
      //       (index) => List.generate(_mediadata?.length ?? 0, (index) => {}));
      //   print("detail is checking before generate : - ${details.isEmpty}");

      // print("detail is checking : - ${details}");
      //   _loading = true;
      // } else if (details.isEmpty) {
      controller.updatedetails(((List.generate(
          groupByDate_media.length,
          (index) => List.generate(
              groupByDate_media[index]['details'].length ?? 0,
              (index) => {})))));
      // details =;

      controller.updateselectedAlbumlength(groupByDate_media.length);
      _loading = true;
      // }
      // print("detail is runtime : - ${details.runtimeType}");
      // log("details ${details.toString()}");
      // details.forEach((List<Map<dynamic, dynamic>> e) {
      //   //   log(e.toString());
      //   e.forEach((Map<dynamic, dynamic> element) {
      //     //log(element.toString());
      //     if (element.isNotEmpty) {
      //       availableAlbums.add(element);

      //       print("availableAlbums :  ${availableAlbums.toList().toString()}");
      //     }
      //   });
      // });
      // if (availableAlbums.isNotEmpty) {
      //   controller.updateselectedAlbumImagesCount(availableAlbums.length);
      // }
//      log(groupByDate_media.toString());
    });

    //have to solve it ...

    // log(_media.toString());

    // groupByDate.forEach((date, list) {
    //   // Header
    //   print('${date}:');

    //   // Group
    //   list.forEach((listItem) {
    //     // List item
    //     print('${listItem.id}, ${listItem.creationDate}');
    //   });
    //   // day section divider
    //   print('\n');
    // });
  }

  Future<String>? getImagesFiles(var albumId) async {
    //  for (var element in albumImages ?? []) {
    //   print(element['{id'].toString());
    // }log
    // log(albumId.toString());

    final File file = await PhotoGallery.getFile(mediumId: albumId);
    //log(file.path.toString());

    return file.path.toString();
  }

  getDurationOfVideo(var media) async {
    final videoInfo = FlutterVideoInfo();
    Media mediaData = media;
    print(media.runtimeType);
    var v = await mediaData.getFile();
    var info = videoInfo.getVideoInfo(v!.path.toString());
    var information = await info;
    double minutes = ((information!.duration! / 1000) / 60);
    String minutesStr = (minutes % 60).toString().padLeft(2, '0');

    print("duration ${minutes.toStringAsFixed(2)} minutes");
    // .then((v) {

    //     info.then((t) {
    //       print("duration ${t!.duration! / 1000} seconds");

    //       double minutes = ((t.duration! / 1000) / 60);
    //       String minutesStr = (minutes % 60).toString().padLeft(2, '0');

    //       print("duration ${minutes.toStringAsFixed(2)} minutes");
    //     });
    //   });

    return minutes.toStringAsFixed(2);
  }

  Widget getAlbum(m.MediaCollection album, controller) {
    getAlbumData(album, controller);
    // m.MediaPage mediaPage = await album.getMedias(mediaType: MediaType.video);
    // log(mediaPage.mediaType.toString());
    // final m.MediaPage imagePage = await album.getMedias(
    //   mediaType: MediaType.image,
    // );

    // final m.MediaPage videoPage = await album.getMedias(
    //   mediaType: MediaType.video,
    // );

    // _media = mediaPage.items;
    //controller.updatesrelectedAlbumlength(allMedias.length);
    return Text("data ${album.name}");
  }

  List<QudsPopupMenuBase> getMenuItems() {
    return medialCollectionsAlbums?.map((mediaDetail) {
          return QudsPopupMenuItem(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(5.0),
                child: Container(
                  width: 50,
                  // color: Colors.red,
                  child: FadeInImage(
                    fit: BoxFit.cover,
                    placeholder: MemoryImage(kTransparentImage),
                    image: p.AlbumThumbnailProvider(
                      albumId: mediaDetail.id,
                      highQuality: true,
                    ),
                  ),
                ),
              ),
              title: Container(
                alignment: Alignment.topLeft,
                padding: EdgeInsets.only(left: 2.0),
                child: Text(
                  mediaDetail.name,
                  maxLines: 1,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    height: 1.2,
                    fontSize: 16,
                  ),
                ),
              ),
              subTitle: Container(
                alignment: Alignment.topLeft,
                padding: EdgeInsets.only(left: 2.0),
                child: Text(
                  mediaDetail.count.toString(),
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    height: 1.2,
                    fontSize: 12,
                  ),
                ),
              ),
              onPressed: () {
                _loading = false;
                // // getAlbum(mediaDetail);
                setState(() {
                  selectedAlbum = mediaDetail;

                  currentFolderName = selectedAlbum.name.toString();
                  getAlbumData(selectedAlbum, controller);
                });

                //showToast('Feedback Pressed!');
              });
        }).toList() ??
        [];
  }

  selectedAlbumAndUnSelectedAlbum(alubmSelection) {
    availableAlbums.clear();
    alubmSelection.forEach((List<Map<dynamic, dynamic>> e) {
      //   log(e.toString());
      e.forEach((Map<dynamic, dynamic> element) {
        //log(element.toString());
        if (element.isNotEmpty) {
          availableAlbums.add(element);
        }
      });
    });
    if (availableAlbums.isNotEmpty) {
      controller.updateselectedAlbumImagesCount(availableAlbums.length);
    } else {
      controller.updateselectedAlbumImagesCount(0);
    }
    log("length :${availableAlbums.length.toString()} Latest selected albums : ${availableAlbums.toString()}");
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    // print(selectedAlbum.name.toString());
    Widget body() {
      return Column(mainAxisAlignment: MainAxisAlignment.start, children: [
        // Card(
        //   shadowColor: Colors.blue,
        //   elevation: 1,
        //   margin: EdgeInsets.zero,
        //   child: Container(
        //     height: height * 0.05,
        //     width: width * 0.8,
        //     padding: const EdgeInsets.symmetric(horizontal: 5),
        //     decoration: BoxDecoration(
        //         //color: Colors.red,
        //         border: Border.all(width: 0.2),
        //         borderRadius: const BorderRadius.all(Radius.circular(5))),
        //     // alignment: Alignment.bottomRight,

        //     child: DropdownButton<String>(
        //       underline: const DropdownButtonHideUnderline(child: Text("")),
        //       //alignment: Alignment.bottomCenter,
        //       isExpanded: true,
        //       hint: Obx(() {
        //         return Text(
        //             controller.selectChild.value.selectChild!.isEmpty
        //                 ? "Select a baby"
        //                 : controller.selectChild.value.selectChild.toString(),
        //             style: const TextStyle(
        //               color: Color(0xFFA1A1A1),
        //               fontFamily: "Montserrat",
        //               fontWeight: FontWeight.w600,
        //               letterSpacing: 1,
        //             ));
        //       }),
        //       // items: <String>['Aman', 'Rahul', 'sohan ', 'shah']
        //       //     .map((String value) {
        //       //   return DropdownMenuItem<String>(
        //       //     value: value,
        //       //     child: Text(value),
        //       //   );
        //       // }).toList(),
        //       onChanged: (v) {
        //         print(v.toString());
        //         Shared.pref?.setString("childid", v.toString());
        //         // setState(() {
        //         //   childID = v;
        //         // });
        //         // controller.updateselectChild(v.toString());
        //       },

        //       items: userChildrensWithPet?.data.map((e) {
        //             return DropdownMenuItem<String>(
        //               value: e.id.toString(),
        //               onTap: () {
        //                 controller.updateselectChild(e.name.toString());
        //               },
        //               child: Text(e.name.toString()),
        //             );
        //           }).toList() ??
        //           [],
        //     ),

        //     // child: DropdownButton<String>(
        //     //   items: <String>['A', 'B', 'C', 'D'].map((String value) {
        //     //     return DropdownMenuItem<String>(
        //     //       value: value,
        //     //       child: Text(value),
        //     //     );
        //     //   }).toList(),
        //     //   onChanged: (_) {},
        //     // ),
        //   ),
        // ),

        _loading
            ? Expanded(
                child: Container(
                    width: width,
                    height: height,
                    // margin: EdgeInsets.symmetric(vertical: 10),
                    // alignment: Alignment.center,
                    // child: getAlbum(selectedAlbum, controller)
                    child: groupByDate_media.isNotEmpty
                        ? ListView.builder(
                            shrinkWrap: true,
                            itemCount: groupByDate_media.length,
                            itemBuilder: ((context, dataindex) {
                              // print(dataindex);
                              return Card(
                                elevation: 0,
                                // color: Colors.orange,
                                child: Column(
                                  children: [
                                    ListTile(
                                        minLeadingWidth: 0,
                                        horizontalTitleGap: 0,
                                        minVerticalPadding: 0,
                                        contentPadding:
                                            EdgeInsets.symmetric(horizontal: 5),
                                        title: Text(
                                          "${groupByDate_media[dataindex]['Date']}",
                                          style: TextStyle(
                                            color: Color(0xFF818181),
                                            fontFamily: "Montserrat",
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 1,
                                          ),
                                        )
                                        // FutureBuilder(
                                        //     future: groupByDate_media[dataindex]['Date'],
                                        //     builder: (cnt, data) {
                                        //       return (data.connectionState ==
                                        //               ConnectionState.done)
                                        //           ? Text(
                                        //               "${groupByDate_media[dataindex]['Date']}",
                                        //               style: TextStyle(
                                        //                 color: Color(0xFF818181),
                                        //                 fontFamily: "Montserrat",
                                        //                 fontWeight: FontWeight.w600,
                                        //                 letterSpacing: 1,
                                        //               ),
                                        //             )
                                        //           : Text(
                                        //               "aman",
                                        //               style: TextStyle(
                                        //                 color: Color(0xFF818181),
                                        //                 fontFamily: "Montserrat",
                                        //                 fontWeight: FontWeight.w600,
                                        //                 letterSpacing: 1,
                                        //               ),
                                        //             );
                                        //     }),
                                        ),
                                    SingleChildScrollView(
                                      physics: ScrollPhysics(),
                                      child: Container(
                                          //color: Colors.red,
                                          width: width,
                                          child: GridView.builder(
                                              physics:
                                                  NeverScrollableScrollPhysics(),
                                              shrinkWrap: true,
                                              itemCount:
                                                  groupByDate_media[dataindex]
                                                              ['details']
                                                          .length ??
                                                      0,
                                              gridDelegate:
                                                  SliverGridDelegateWithFixedCrossAxisCount(
                                                crossAxisCount: 3,
                                                mainAxisSpacing: 1.5,
                                                crossAxisSpacing: 1.5,
                                              ),
                                              itemBuilder: (cnt, index) {
                                                return GestureDetector(
                                                    onTap: () {
                                                      getImagesFiles(groupByDate_media[
                                                                          dataindex]
                                                                      [
                                                                      'details']
                                                                  ?[index]
                                                              .id)
                                                          ?.then((value) => {
                                                                print("$value"),
                                                                Get.back(
                                                                    result: value
                                                                        .toString())
                                                              });
                                                    },
                                                    child: Stack(
                                                        fit: StackFit.expand,
                                                        children: [
                                                          FadeInImage(
                                                            fadeInCurve: Curves
                                                                .bounceInOut,
                                                            fit: BoxFit.cover,
                                                            placeholder:
                                                                MemoryImage(
                                                                    kTransparentImage),
                                                            image: p
                                                                .ThumbnailProvider(
                                                              mediumId: groupByDate_media[
                                                                          dataindex]
                                                                      [
                                                                      'details']?[index]
                                                                  .id,
                                                              // mediumType:
                                                              //     groupByDate_media[dataindex]
                                                              //             ['details']?[index]
                                                              //         .mediumType,
                                                              highQuality: true,
                                                            ),
                                                          ),
                                                          Row(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .end,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .end,
                                                            children: [
                                                              Container(
                                                                  decoration: BoxDecoration(
                                                                      color: Colors
                                                                          .black26,
                                                                      borderRadius:
                                                                          BorderRadius.all(Radius.circular(
                                                                              10))),
                                                                  padding: EdgeInsets
                                                                      .symmetric(
                                                                          horizontal:
                                                                              5),
                                                                  child:
                                                                      FutureBuilder(
                                                                          future: getDurationOfVideo(groupByDate_media[dataindex]['details']
                                                                              ?[
                                                                              index]),
                                                                          builder:
                                                                              (cnt, data) {
                                                                            return (data.connectionState == ConnectionState.done)
                                                                                ? Container(
                                                                                    child: Text(data.data.toString().replaceAll(".", ":"), style: TextStyle(color: Colors.white, fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 0.5)),
                                                                                  )
                                                                                : Text("");
                                                                          })),
                                                            ],
                                                          )
                                                        ]));

                                                //print(index);
                                                // return GestureDetector(onTap: () {

                                                // },
                                                //     //   child: Text("data")
                                                //     child: Obx(() {
                                                //   return ((widget
                                                //                       .controller
                                                //                       .selectedAlbumImages
                                                //                       .value
                                                //                       .selectedAlbumImages?[
                                                //                           dataindex]
                                                //                       .toString() ==
                                                //                   ""
                                                //               ? "blank"
                                                //               : widget
                                                //                           .controller
                                                //                           .selectedAlbumImages
                                                //                           .value
                                                //                           .selectedAlbumImages?[
                                                //                               dataindex]
                                                //                               [index]
                                                //                           .id ==
                                                //                       groupByDate_media[
                                                //                                       dataindex]
                                                //                                   ['details']
                                                //                               ?[index]
                                                //                           .id
                                                //                   ? true
                                                //                   : false) ==
                                                //           true)
                                                //       ? GestureDetector(
                                                //           onTap: () {
                                                //             // print(index);
                                                //             widget.controller
                                                //                 .updateselectedAlbumImages(
                                                //                     "",
                                                //                     groupByDate_media[
                                                //                                 dataindex]
                                                //                             ['details'][index]
                                                //                         .id);
                                                //           },
                                                //           child: Container(
                                                //               color: Colors.red,
                                                //               child: Stack(
                                                //                 children: [
                                                //                   Container(
                                                //                     width:
                                                //                         MediaQuery.of(context)
                                                //                             .size
                                                //                             .width,
                                                //                     height:
                                                //                         MediaQuery.of(context)
                                                //                             .size
                                                //                             .height,
                                                //                     color: Colors.orange,
                                                //                     child: FadeInImage(
                                                //                       fit: BoxFit.cover,
                                                //                       placeholder: MemoryImage(
                                                //                           kTransparentImage),
                                                //                       image:
                                                //                           ThumbnailProvider(
                                                //                         mediumId: groupByDate_media[
                                                //                                     dataindex]
                                                //                                 [
                                                //                                 'details']?[index]
                                                //                             .id,
                                                //                         mediumType: groupByDate_media[
                                                //                                     dataindex]
                                                //                                 [
                                                //                                 'details']?[index]
                                                //                             .mediumType,
                                                //                         highQuality: true,
                                                //                       ),
                                                //                     ),
                                                //                   ),
                                                //                   Padding(
                                                //                     padding:
                                                //                         const EdgeInsets.all(
                                                //                             2.0),
                                                //                     child: CircleAvatar(
                                                //                         radius: 15,
                                                //                         backgroundColor:
                                                //                             Colors.green,
                                                //                         child: Icon(
                                                //                           Icons.done,
                                                //                           color: Colors.white,
                                                //                         )),
                                                //                   )
                                                //                 ],
                                                //               )),
                                                //         )
                                                //       : Container(
                                                //           color: Colors.grey[300],
                                                //           child: FadeInImage(
                                                //             fit: BoxFit.cover,
                                                //             placeholder: MemoryImage(
                                                //                 kTransparentImage),
                                                //             image: ThumbnailProvider(
                                                //               mediumId:
                                                //                   groupByDate_media[dataindex]
                                                //                           ['details']?[index]
                                                //                       .id,
                                                //               mediumType:
                                                //                   groupByDate_media[dataindex]
                                                //                           ['details']?[index]
                                                //                       .mediumType,
                                                //               highQuality: true,
                                                //             ),
                                                //           ),
                                                //         );
                                                // }));
                                              })),
                                    )
                                  ],
                                ),
                              );
                            }))
                        : Center(
                            child: CircularProgressIndicator(),
                          )
                    // child: Text(selectedAlbum.name.toString()),
                    ))
            : Text("")

        // child: MyApp(
        //   childId: "1",

        //             details.forEach((List<Map<dynamic, dynamic>> e) {
        //   //   log(e.toString());
        //   e.forEach((Map<dynamic, dynamic> element) {
        //     //log(element.toString());
        //     if (element.isNotEmpty) {
        //       availableAlbums.add(element);

        //       print("availableAlbums ${availableAlbums.toList().toString()}");
        //     }
        //   });
        // });
        // if (availableAlbums.isNotEmpty) {
        //   controller.updateselectedAlbumImagesCount(availableAlbums.length);
        // }

        // )
      ]);
    }

    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 3,
          //centerTitle: true,

          leadingWidth: 40,
          leading: Padding(
              padding: EdgeInsets.only(left: 10),
              child: _loading
                  ? QudsPopupButton(
                      // backgroundColor: Colors.red,

                      tooltip: 'T',
                      items: getMenuItems(),
                      child: Icon(Icons.menu))
                  : Text("")),
          iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
          title: Padding(
            padding: const EdgeInsets.only(right: 5),
            child: Text("$currentFolderName",
                textAlign: TextAlign.left,
                style: TextStyle(
                    color: Color(0xFF6790D3),
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.w600,
                    fontSize: 16)),
          ),
          actions: [
            TextButton(
                onPressed: () {
                  Get.back();
                },
                child: Text("Close"))
          ],
        ),
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body: body(),
        bottomSheet: Obx(() {
          return int.parse(controller
                      .selectedAlbumImagesCount.value.selectedAlbumImagesCount
                      .toString()) >
                  0
              ? BottomSheet(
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
                        // borderRadius: const BorderRadius.only(
                        //     topLeft: Radius.circular(0),
                        //     topRight: Radius.circular(0))
                      ),
                      height: height * 0.07,
                      width: width,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: ElevatedButton(
                              style: ButtonStyle(
                                  backgroundColor: MaterialStateProperty.all(
                                      Colors.green.shade600),
                                  shape: MaterialStateProperty.all(
                                      StadiumBorder())),
                              onPressed: () {
                                log(availableAlbums.toList().toString());

                                Get.toNamed(
                                  "/UploadAlbum",
                                  arguments: availableAlbums,
                                );
                              },
                              child: Text(
                                  "Next (${controller.selectedAlbumImagesCount.value.selectedAlbumImagesCount.toString()})",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1,
                                  )),
                            ),
                          ),
                        ],
                      ),
                    );
                  })
              : const Text("");
        }));
  }
}
// To parse this JSON data, do
//
//     final signUp = signUpFromJson(jsonString);

//controller.selectedAlbumImagesCount.value.selectedAlbumImagesCount
/**
 





 
 */
