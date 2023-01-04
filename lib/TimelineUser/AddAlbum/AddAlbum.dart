import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_video_info/flutter_video_info.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:ipfs_family_album/TimelineUser/ChildUploadedFiles/ChildUploadedFiles.dart';
import 'package:media_gallery2/media_gallery2.dart';
import 'package:network_to_file_image/network_to_file_image.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:photo_gallery/photo_gallery.dart';
import 'package:quds_popup_menu/quds_popup_menu.dart';
import 'package:photo_gallery/photo_gallery.dart' as p;
import 'package:transparent_image/transparent_image.dart';
import '../../Api_Repository/ApiRepository.dart';
import '../../Constant/ConstantDetail.dart';
import '../../Constant/LoaderClass.dart';
import 'UserChildsWithPet.dart';
import 'package:media_gallery2/media_gallery2.dart' as m;
import 'home.dart';

class AddAlbum extends StatefulWidget {
  const AddAlbum({Key? key}) : super(key: key);

  @override
  State<AddAlbum> createState() => _AddAlbumState();
}

// var details;

class _AddAlbumState extends State<AddAlbum> {
  MyController controller = Get.put(MyController());
  UserChildrensWithPet? userChildrensWithPet;
  List<Map<String, dynamic>>? uploadedFiles = [];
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

    uploadedFiles = Get.arguments;

    print("Get.arguments; ${uploadedFiles?.toList()}");
    initAsync();
  }

  Future<void> initAsync() async {
    // print(widget.childId.toString());

    if (await _promptPermissionSetting()) {
      availableAlbums.clear();
      groupByDate_media.clear();
      controller.updateselectedAlbumImagesCount(0);
      List<p.Album> albums = await p.PhotoGallery.listAlbums(
        mediumType: p.MediumType.image,
        hideIfEmpty: true,
      );
      final List collections = await MediaGallery.listMediaCollections(
        mediaTypes: [MediaType.image, MediaType.video],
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

    m.MediaPage mediaPageImage =
        await album.getMedias(mediaType: MediaType.image);
    m.MediaPage mediaPageVideo =
        await album.getMedias(mediaType: MediaType.video);
    _mediadata = [...mediaPageImage.items, ...mediaPageVideo.items]
      ..sort((x, y) => y.creationDate.compareTo(x.creationDate));
    List<Media>? mediaDeail = [];
    for (m.Media object in _mediadata ?? []) {
      var file = await object.getFile();

      try {
        var creationDate = file?.lastModifiedSync() != null
            ? file?.lastModifiedSync()
            : file?.lastAccessedSync();
        var obj = {
          'id': object.id,
          'creationDate': creationDate.toString(),
          'height': object.height,
          'width': object.width,
          'mediaType': object.mediaType.name
        };

        mediaDeail.add(m.Media.fromJson(obj));
      } catch (e) {
        print("exception getting $e");
      }
    }
    // print("file details creation date ${mediaDeail}");
    setState(() {
      var groupByDate = groupBy(mediaDeail, (m.Media obj) {
        if (obj.creationDate == null) {
        } else {
          var date = obj.creationDate.toString();
          return date.toString().substring(0, 10);
        }
      });
      groupByDate.forEach((key, value) {
        var data = ({"Date": key, "details": value});

        groupByDate_media.add(data);
      });

      controller.updatedetails(((List.generate(
          groupByDate_media.length,
          (index) => List.generate(
              groupByDate_media[index]['details'].length ?? 0,
              (index) => {})))));

      controller.updateselectedAlbumlength(groupByDate_media.length);
      _loading = true;
    });
  }

  Future<String>? getImagesFiles(var albumId) async {
    final File file = await PhotoGallery.getFile(
      mediumId: albumId,
    );

    return file.path.toString();
  }

  getDurationOfVideo(var media) async {
    final videoInfo = FlutterVideoInfo();
    Media mediaData = media;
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
                  child: FadeInImage(
                    fit: BoxFit.cover,
                    placeholder: MemoryImage(kTransparentImage),
                    image: p.AlbumThumbnailProvider(
                      albumId: mediaDetail.id,
                      highQuality: true,
                    ),
                    imageErrorBuilder: (cnt, obj, stack) {
                      return Icon(Icons.photo);
                    },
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

  // List uploadedFiles = [
  //   {
  //     "fileId": 1517,
  //     "url": [
  //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxm_ZohRtNHQY84WMzZ0bm02_PK7MPoGzy9g&usqp=CAU",
  //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxm_ZohRtNHQY84WMzZ0bm02_PK7MPoGzy9g&usqp=CAU",
  //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxm_ZohRtNHQY84WMzZ0bm02_PK7MPoGzy9g&usqp=CAU"
  //     ]
  //   },
  //   {
  //     "fileId": 1518,
  //     "url": [
  //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxm_ZohRtNHQY84WMzZ0bm02_PK7MPoGzy9g&usqp=CAU",
  //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxm_ZohRtNHQY84WMzZ0bm02_PK7MPoGzy9g&usqp=CAU",
  //       "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxm_ZohRtNHQY84WMzZ0bm02_PK7MPoGzy9g&usqp=CAU"
  //     ]
  //   }
  // ];
  getContentFile(var id) {
    try {
      var elementuploaded = uploadedFiles?.firstWhere((element) {
        return element['FileId'] == id.toString();
      }).entries;

      // return elementuploaded;
      //ChildsProfiles childsProfiles = ChildsProfiles.fromJson();
      // List<ChildsProfiles> profiles = elementuploaded.last.value;
      // print(
      //     "elementuploaded elementuploaded ${elementuploaded.last.value.toList().isNotEmpty}");
      // if (elementuploaded.last.value.toList().isNotEmpty) {
      //   for (ChildsProfiles element in elementuploaded.last.value.toList()) {
      //     print("content length uploadedFile ${element.icon}");

      //     // url.add(element.icon.toString());
      //   }
      // }

      // print("content length ${url}");
      // uploadedFile.addAll(elementuploaded.last.value.toList());
      // //  = elementuploaded.last.value.toList();
      print(
          "content object ${id} : ${elementuploaded?.last.value?.toList().length}");
      return elementuploaded?.last.value.toList();
    } catch (e) {
      print("error $e");

      return null;
    }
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
                                                  print("object details 1st");
                                                  getImagesFiles(groupByDate_media[
                                                                      dataindex]
                                                                  ['details']
                                                              ?[index]
                                                          .id)
                                                      ?.then((value) => {
                                                            print("$value"),
                                                            Get.toNamed(
                                                                "/PreviewAlbumGallery",
                                                                arguments: value
                                                                    .toString())
                                                          });
                                                  print("object");
                                                }, child: Obx(() {
                                                  return (controller
                                                                  .details
                                                                  .value
                                                                  .details[dataindex]
                                                              [index]['id'] ==
                                                          groupByDate_media[dataindex]
                                                                      ['details']
                                                                  ?[index]
                                                              .id)
                                                      ? GestureDetector(
                                                          // onTap: () {
                                                          //   // getImagesFiles( groupByDate_media[dataindex]
                                                          //   //       ['details']?[index]
                                                          //   //   .id)?.then((value) => null);
                                                          //   //PreviewAlbumGallery
                                                          //   //groupByDate_media[dataindex]['details']?[index].id
                                                          // },
                                                          onTap: () {
                                                            print(
                                                                "object details dsfd  ");
                                                            getImagesFiles(groupByDate_media[dataindex]
                                                                            [
                                                                            'details']
                                                                        ?[index]
                                                                    .id)
                                                                ?.then(
                                                                    (value) => {
                                                                          print(
                                                                              "$value"),
                                                                          Get.toNamed(
                                                                              "/PreviewAlbumGallery",
                                                                              arguments: value.toString())
                                                                        });
                                                          },

                                                          child: groupByDate_media[dataindex]
                                                                              [
                                                                              'details']
                                                                          ?[
                                                                          index]
                                                                      .mediaType
                                                                      .toString() ==
                                                                  MediaType
                                                                      .video
                                                                      .toString()
                                                              ? Stack(
                                                                  fit: StackFit
                                                                      .expand,
                                                                  children: [
                                                                      FadeInImage(
                                                                        fadeInCurve:
                                                                            Curves.bounceInOut,
                                                                        fit: BoxFit
                                                                            .cover,
                                                                        placeholder:
                                                                            MemoryImage(kTransparentImage),
                                                                        image: p
                                                                            .ThumbnailProvider(
                                                                          mediumId:
                                                                              groupByDate_media[dataindex]['details']?[index].id,
                                                                          // mediumType:
                                                                          //     groupByDate_media[dataindex]
                                                                          //             ['details']?[index]
                                                                          //         .mediumType,

                                                                          highQuality:
                                                                              true,
                                                                        ),
                                                                        imageErrorBuilder: (cnt,
                                                                            obj,
                                                                            stack) {
                                                                          return Icon(
                                                                            Icons.photo,
                                                                            size:
                                                                                50,
                                                                          );
                                                                        },
                                                                      ),
                                                                      Row(
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.start,
                                                                        children: [
                                                                          getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString() != "null"
                                                                              ? Padding(
                                                                                  padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                                                                  child: (getContentFile(groupByDate_media[dataindex]['details']?[index].id).length == 1)
                                                                                      ? Row(
                                                                                          children: [
                                                                                            CircleAvatar(
                                                                                              backgroundColor: Colors.blue,
                                                                                              radius: 13,
                                                                                              child: CircleAvatar(
                                                                                                radius: 10,
                                                                                                backgroundColor: Colors.transparent,
                                                                                                // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[0].icon),
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        )
                                                                                      : (getContentFile(groupByDate_media[dataindex]['details']?[index].id).length == 2)
                                                                                          ? Row(
                                                                                              children: [
                                                                                                CircleAvatar(
                                                                                                  backgroundColor: Colors.blue,
                                                                                                  radius: 13,
                                                                                                  child: CircleAvatar(
                                                                                                    radius: 10,
                                                                                                    backgroundColor: Colors.transparent,
                                                                                                    // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                    backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[0].icon),
                                                                                                  ),
                                                                                                ),
                                                                                                SizedBox(
                                                                                                  width: 2,
                                                                                                ),
                                                                                                CircleAvatar(
                                                                                                  backgroundColor: Colors.blue,
                                                                                                  radius: 13,
                                                                                                  child: CircleAvatar(
                                                                                                    radius: 10,
                                                                                                    backgroundColor: Colors.transparent,
                                                                                                    // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                    backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[1].icon),
                                                                                                  ),
                                                                                                ),
                                                                                              ],
                                                                                            )
                                                                                          : (getContentFile(groupByDate_media[dataindex]['details']?[index].id).length >= 3)
                                                                                              ? Row(
                                                                                                  children: [
                                                                                                    CircleAvatar(
                                                                                                      backgroundColor: Colors.blue,
                                                                                                      radius: 13,
                                                                                                      child: CircleAvatar(
                                                                                                        radius: 10,
                                                                                                        backgroundColor: Colors.transparent,
                                                                                                        // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                        backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[0].icon),
                                                                                                      ),
                                                                                                    ),
                                                                                                    SizedBox(
                                                                                                      width: 2,
                                                                                                    ),
                                                                                                    CircleAvatar(
                                                                                                      backgroundColor: Colors.blue,
                                                                                                      radius: 13,
                                                                                                      child: CircleAvatar(
                                                                                                        radius: 10,
                                                                                                        backgroundColor: Colors.transparent,
                                                                                                        // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                        backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[1].icon),
                                                                                                      ),
                                                                                                    ),
                                                                                                    SizedBox(
                                                                                                      width: 2,
                                                                                                    ),
                                                                                                    CircleAvatar(
                                                                                                      backgroundColor: Colors.blue,
                                                                                                      radius: 13,
                                                                                                      child: CircleAvatar(
                                                                                                        radius: 10,
                                                                                                        backgroundColor: Colors.transparent,
                                                                                                        // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                        backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[2].icon),
                                                                                                      ),
                                                                                                    ),
                                                                                                  ],
                                                                                                )
                                                                                              : Text(""))
                                                                              : Text(""),
                                                                          // getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString() !=
                                                                          //         "null"
                                                                          //     ? Visibility(
                                                                          //         visible: getContentFile(groupByDate_media[dataindex]['details']?[index].id).length == 2 ? true : false,
                                                                          //         child: Padding(
                                                                          //           padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                                                          //           child: CircleAvatar(
                                                                          //             backgroundColor: Colors.blue,
                                                                          //             radius: 11,
                                                                          //             child: CircleAvatar(
                                                                          //               radius: 10,
                                                                          //               backgroundColor: Colors.transparent,
                                                                          //               // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString()),
                                                                          //               backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[1].icon),
                                                                          //             ),
                                                                          //           ),
                                                                          //         ),
                                                                          //       )
                                                                          //     : Text(
                                                                          //         ""),
                                                                          // getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString() !=
                                                                          //         "null"
                                                                          //     ? Visibility(
                                                                          //         visible: getContentFile(groupByDate_media[dataindex]['details']?[index].id).length > 2,
                                                                          //         child: Padding(
                                                                          //           padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                                                          //           child: CircleAvatar(
                                                                          //             backgroundColor: Colors.blue,
                                                                          //             radius: 11,
                                                                          //             child: CircleAvatar(
                                                                          //               radius: 10,
                                                                          //               backgroundColor: Colors.transparent,
                                                                          //               //child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString()),
                                                                          //               backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[getContentFile(groupByDate_media[dataindex]['details']?[index].id).length - 1].icon),
                                                                          //             ),
                                                                          //           ),
                                                                          //         ),
                                                                          //       )
                                                                          //     : Text(
                                                                          //         ""),
                                                                        ],
                                                                      ),
                                                                      Row(
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.end,
                                                                        children: [
                                                                          GestureDetector(
                                                                            onTap:
                                                                                () {
                                                                              // print(" videos deselect ${details.toString()}");
                                                                              // setState(() {
                                                                              controller.updateAlbumdetails(dataindex, index, {});
                                                                              // details[dataindex][index] = {};
                                                                              selectedAlbumAndUnSelectedAlbum(controller.details.value.details);
                                                                              //  });

                                                                              // log(details[dataindex][index]
                                                                              //     ['id']);
                                                                              // print(groupByDate_media[dataindex]
                                                                              //         ['details']?[index]
                                                                              //     .id);
                                                                            },
                                                                            child:
                                                                                Padding(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                                                              child: CircleAvatar(backgroundColor: Colors.green, radius: 12, child: Icon(Icons.done)),
                                                                            ),
                                                                          )
                                                                        ],
                                                                      ),
                                                                      Row(
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.end,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.end,
                                                                        children: [
                                                                          Container(
                                                                              decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.all(Radius.circular(10))),
                                                                              padding: EdgeInsets.symmetric(horizontal: 5),
                                                                              child: FutureBuilder(
                                                                                  future: getDurationOfVideo(groupByDate_media[dataindex]['details']?[index]),
                                                                                  builder: (cnt, data) {
                                                                                    return (data.connectionState == ConnectionState.done)
                                                                                        ? Container(
                                                                                            // child: Text(data
                                                                                            //     .data
                                                                                            //     .toString()),
                                                                                            //color: Colors.grey[300],

                                                                                            child: Text(data.data.toString().replaceAll(".", ":"), style: TextStyle(color: Colors.white, fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 0.5)),
                                                                                          )
                                                                                        : Text("");
                                                                                  })),
                                                                        ],
                                                                      )
                                                                    ])
                                                              : Card(
                                                                  child: Container(
                                                                      // color: Colors.red,
                                                                      padding: EdgeInsets.all(1),
                                                                      child: Stack(
                                                                        fit: StackFit
                                                                            .expand,
                                                                        children: [
                                                                          Container(
                                                                            width:
                                                                                width,
                                                                            height:
                                                                                height,
                                                                            child:
                                                                                FadeInImage(
                                                                              fit: BoxFit.cover,
                                                                              placeholder: MemoryImage(kTransparentImage),
                                                                              image: p.ThumbnailProvider(
                                                                                mediumId: groupByDate_media[dataindex]['details']?[index].id,

                                                                                // mediumType: groupByDate_media[
                                                                                //             dataindex]
                                                                                //         [
                                                                                //         'details']?[index]
                                                                                //     .mediumType,
                                                                                highQuality: true,
                                                                              ),
                                                                              imageErrorBuilder: (cnt, obj, stack) {
                                                                                return Icon(
                                                                                  Icons.photo,
                                                                                  size: 50,
                                                                                );
                                                                              },
                                                                            ),
                                                                          ),
                                                                          // Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id)
                                                                          //     .first
                                                                          //     .icon),
                                                                          Row(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.start,
                                                                            children: [
                                                                              getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString() != "null"
                                                                                  ? Padding(
                                                                                      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                                                                      child: (getContentFile(groupByDate_media[dataindex]['details']?[index].id).length == 1)
                                                                                          ? Row(
                                                                                              children: [
                                                                                                CircleAvatar(
                                                                                                  backgroundColor: Colors.blue,
                                                                                                  radius: 13,
                                                                                                  child: CircleAvatar(
                                                                                                    radius: 10,
                                                                                                    backgroundColor: Colors.transparent,
                                                                                                    // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                    backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[0].icon),
                                                                                                  ),
                                                                                                ),
                                                                                              ],
                                                                                            )
                                                                                          : (getContentFile(groupByDate_media[dataindex]['details']?[index].id).length == 2)
                                                                                              ? Row(
                                                                                                  children: [
                                                                                                    CircleAvatar(
                                                                                                      backgroundColor: Colors.blue,
                                                                                                      radius: 13,
                                                                                                      child: CircleAvatar(
                                                                                                        radius: 10,
                                                                                                        backgroundColor: Colors.transparent,
                                                                                                        // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                        backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[0].icon),
                                                                                                      ),
                                                                                                    ),
                                                                                                    SizedBox(
                                                                                                      width: 2,
                                                                                                    ),
                                                                                                    CircleAvatar(
                                                                                                      backgroundColor: Colors.blue,
                                                                                                      radius: 13,
                                                                                                      child: CircleAvatar(
                                                                                                        radius: 10,
                                                                                                        backgroundColor: Colors.transparent,
                                                                                                        // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                        backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[1].icon),
                                                                                                      ),
                                                                                                    ),
                                                                                                  ],
                                                                                                )
                                                                                              : (getContentFile(groupByDate_media[dataindex]['details']?[index].id).length >= 3)
                                                                                                  ? Row(
                                                                                                      children: [
                                                                                                        CircleAvatar(
                                                                                                          backgroundColor: Colors.blue,
                                                                                                          radius: 13,
                                                                                                          child: CircleAvatar(
                                                                                                            radius: 10,
                                                                                                            backgroundColor: Colors.transparent,
                                                                                                            // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                            backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[0].icon),
                                                                                                          ),
                                                                                                        ),
                                                                                                        SizedBox(
                                                                                                          width: 2,
                                                                                                        ),
                                                                                                        CircleAvatar(
                                                                                                          backgroundColor: Colors.blue,
                                                                                                          radius: 13,
                                                                                                          child: CircleAvatar(
                                                                                                            radius: 10,
                                                                                                            backgroundColor: Colors.transparent,
                                                                                                            // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                            backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[1].icon),
                                                                                                          ),
                                                                                                        ),
                                                                                                        SizedBox(
                                                                                                          width: 2,
                                                                                                        ),
                                                                                                        CircleAvatar(
                                                                                                          backgroundColor: Colors.blue,
                                                                                                          radius: 13,
                                                                                                          child: CircleAvatar(
                                                                                                            radius: 10,
                                                                                                            backgroundColor: Colors.transparent,
                                                                                                            // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                            backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[2].icon),
                                                                                                          ),
                                                                                                        ),
                                                                                                      ],
                                                                                                    )
                                                                                                  : Text(""))
                                                                                  : Text(""),
                                                                              // getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString() !=
                                                                              //         "null"
                                                                              //     ? Visibility(
                                                                              //         visible: getContentFile(groupByDate_media[dataindex]['details']?[index].id).length == 2 ? true : false,
                                                                              //         child: Padding(
                                                                              //           padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                                                              //           child: CircleAvatar(
                                                                              //             backgroundColor: Colors.blue,
                                                                              //             radius: 11,
                                                                              //             child: CircleAvatar(
                                                                              //               radius: 10,
                                                                              //               backgroundColor: Colors.transparent,
                                                                              //               // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString()),
                                                                              //               backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[1].icon),
                                                                              //             ),
                                                                              //           ),
                                                                              //         ),
                                                                              //       )
                                                                              //     : Text(
                                                                              //         ""),
                                                                              // getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString() !=
                                                                              //         "null"
                                                                              //     ? Visibility(
                                                                              //         visible: getContentFile(groupByDate_media[dataindex]['details']?[index].id).length > 2,
                                                                              //         child: Padding(
                                                                              //           padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                                                              //           child: CircleAvatar(
                                                                              //             backgroundColor: Colors.blue,
                                                                              //             radius: 11,
                                                                              //             child: CircleAvatar(
                                                                              //               radius: 10,
                                                                              //               backgroundColor: Colors.transparent,
                                                                              //               //child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString()),
                                                                              //               backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[getContentFile(groupByDate_media[dataindex]['details']?[index].id).length - 1].icon),
                                                                              //             ),
                                                                              //           ),
                                                                              //         ),
                                                                              //       )
                                                                              //     : Text(
                                                                              //         ""),
                                                                            ],
                                                                          ),

                                                                          Row(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.end,
                                                                            children: [
                                                                              // FutureBuilder(
                                                                              //     future: getContentFile(groupByDate_media[dataindex]['details']?[index].id),
                                                                              //     builder: (cnt, data) {
                                                                              //       if (data.connectionState == ConnectionState.done) {
                                                                              //         return Padding(
                                                                              //           padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                                                              //           child: CircleAvatar(backgroundColor: Colors.red, radius: 12, child:Text(data.data.)),
                                                                              //         );
                                                                              //       } else {
                                                                              //         return Text("");
                                                                              //         // return FittedBox(
                                                                              //         //   child: CountryPickerDropdown(
                                                                              //         //     isDense: false,
                                                                              //         //     initialValue: 'Us',
                                                                              //         //     itemBuilder: _buildDropdownItem,
                                                                              //         //     onValuePicked: (Country country) {
                                                                              //         //       userCountryCode.clear();
                                                                              //         //       userCountryCode.text = country.isoCode;
                                                                              //         //     },
                                                                              //         //   ),
                                                                              //         // );
                                                                              //       }
                                                                              //     }),

                                                                              // //getContentFile(groupByDate_media[dataindex]['details']?[index].id)
                                                                              // Container(
                                                                              //   decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.all(Radius.circular(10))),
                                                                              //   padding: EdgeInsets.symmetric(horizontal: 5),
                                                                              //   child: Text(data.data.toString().replaceAll(".", ":"), style: TextStyle(color: Colors.white, fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 0.5)),
                                                                              // ),
                                                                              // FutureBuilder(
                                                                              //     future: getContentFile(groupByDate_media[dataindex]['details']?[index].id),
                                                                              //     builder: (cnt, data) {
                                                                              //       return Text(data.data.toString());
                                                                              //     }),
                                                                              // Container(
                                                                              //   color: Colors.red,
                                                                              //   height: 20,
                                                                              //   width: 50,
                                                                              //   child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id)),
                                                                              // ),
                                                                              GestureDetector(
                                                                                onTap: () {
                                                                                  controller.updateAlbumdetails(dataindex, index, {});
                                                                                  // details[dataindex][index] = {};
                                                                                  selectedAlbumAndUnSelectedAlbum(controller.details.value.details);
                                                                                  // setState(() {
                                                                                  //   details[dataindex][index] = {};
                                                                                  //   selectedAlbumAndUnSelectedAlbum(details);
                                                                                  // });

                                                                                  // log(details[dataindex][index]
                                                                                  //     ['id']);
                                                                                  // print(groupByDate_media[dataindex]
                                                                                  //         ['details']?[index]
                                                                                  //     .id);
                                                                                },
                                                                                child: Padding(
                                                                                  padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                                                                  child: CircleAvatar(backgroundColor: Colors.green, radius: 12, child: Icon(Icons.done)),
                                                                                ),
                                                                              )
                                                                            ],
                                                                          ),
                                                                        ],
                                                                      )),
                                                                ),
                                                        )
                                                      : groupByDate_media[dataindex]
                                                                          ['details']
                                                                      ?[index]
                                                                  .mediaType
                                                                  .toString() ==
                                                              MediaType.video
                                                                  .toString()
                                                          ? Stack(
                                                              fit: StackFit
                                                                  .expand,
                                                              children: [
                                                                  FadeInImage(
                                                                    fadeInCurve:
                                                                        Curves
                                                                            .bounceInOut,
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    placeholder:
                                                                        MemoryImage(
                                                                            kTransparentImage),
                                                                    image: p
                                                                        .ThumbnailProvider(
                                                                      mediumId:
                                                                          groupByDate_media[dataindex]['details']?[index]
                                                                              .id,

                                                                      // mediumType:
                                                                      //     groupByDate_media[dataindex]
                                                                      //             ['details']?[index]
                                                                      //         .mediumType,
                                                                      highQuality:
                                                                          true,
                                                                    ),
                                                                    imageErrorBuilder:
                                                                        (cnt,
                                                                            obj,
                                                                            stack) {
                                                                      return Icon(
                                                                        Icons
                                                                            .photo,
                                                                        size:
                                                                            50,
                                                                      );
                                                                    },
                                                                  ),
                                                                  Row(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString() !=
                                                                              "null"
                                                                          ? Padding(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                                                              child: (getContentFile(groupByDate_media[dataindex]['details']?[index].id).length == 1)
                                                                                  ? Row(
                                                                                      children: [
                                                                                        CircleAvatar(
                                                                                          backgroundColor: Colors.blue,
                                                                                          radius: 13,
                                                                                          child: CircleAvatar(
                                                                                            radius: 10,
                                                                                            backgroundColor: Colors.transparent,
                                                                                            // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                            backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[0].icon),
                                                                                          ),
                                                                                        ),
                                                                                      ],
                                                                                    )
                                                                                  : (getContentFile(groupByDate_media[dataindex]['details']?[index].id).length == 2)
                                                                                      ? Row(
                                                                                          children: [
                                                                                            CircleAvatar(
                                                                                              backgroundColor: Colors.blue,
                                                                                              radius: 13,
                                                                                              child: CircleAvatar(
                                                                                                radius: 10,
                                                                                                backgroundColor: Colors.transparent,
                                                                                                // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[0].icon),
                                                                                              ),
                                                                                            ),
                                                                                            SizedBox(
                                                                                              width: 2,
                                                                                            ),
                                                                                            CircleAvatar(
                                                                                              backgroundColor: Colors.blue,
                                                                                              radius: 13,
                                                                                              child: CircleAvatar(
                                                                                                radius: 10,
                                                                                                backgroundColor: Colors.transparent,
                                                                                                // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[1].icon),
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        )
                                                                                      : (getContentFile(groupByDate_media[dataindex]['details']?[index].id).length >= 3)
                                                                                          ? Row(
                                                                                              children: [
                                                                                                CircleAvatar(
                                                                                                  backgroundColor: Colors.blue,
                                                                                                  radius: 13,
                                                                                                  child: CircleAvatar(
                                                                                                    radius: 10,
                                                                                                    backgroundColor: Colors.transparent,
                                                                                                    // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                    backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[0].icon),
                                                                                                  ),
                                                                                                ),
                                                                                                SizedBox(
                                                                                                  width: 2,
                                                                                                ),
                                                                                                CircleAvatar(
                                                                                                  backgroundColor: Colors.blue,
                                                                                                  radius: 13,
                                                                                                  child: CircleAvatar(
                                                                                                    radius: 10,
                                                                                                    backgroundColor: Colors.transparent,
                                                                                                    // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                    backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[1].icon),
                                                                                                  ),
                                                                                                ),
                                                                                                SizedBox(
                                                                                                  width: 2,
                                                                                                ),
                                                                                                CircleAvatar(
                                                                                                  backgroundColor: Colors.blue,
                                                                                                  radius: 13,
                                                                                                  child: CircleAvatar(
                                                                                                    radius: 10,
                                                                                                    backgroundColor: Colors.transparent,
                                                                                                    // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                    backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[2].icon),
                                                                                                  ),
                                                                                                ),
                                                                                              ],
                                                                                            )
                                                                                          : Text(""))
                                                                          : Text(""),
                                                                      // getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString() !=
                                                                      //         "null"
                                                                      //     ? Visibility(
                                                                      //         visible: getContentFile(groupByDate_media[dataindex]['details']?[index].id).length == 2 ? true : false,
                                                                      //         child: Padding(
                                                                      //           padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                                                      //           child: CircleAvatar(
                                                                      //             backgroundColor: Colors.blue,
                                                                      //             radius: 11,
                                                                      //             child: CircleAvatar(
                                                                      //               radius: 10,
                                                                      //               backgroundColor: Colors.transparent,
                                                                      //               // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString()),
                                                                      //               backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[1].icon),
                                                                      //             ),
                                                                      //           ),
                                                                      //         ),
                                                                      //       )
                                                                      //     : Text(
                                                                      //         ""),
                                                                      // getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString() !=
                                                                      //         "null"
                                                                      //     ? Visibility(
                                                                      //         visible: getContentFile(groupByDate_media[dataindex]['details']?[index].id).length > 2,
                                                                      //         child: Padding(
                                                                      //           padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                                                      //           child: CircleAvatar(
                                                                      //             backgroundColor: Colors.blue,
                                                                      //             radius: 11,
                                                                      //             child: CircleAvatar(
                                                                      //               radius: 10,
                                                                      //               backgroundColor: Colors.transparent,
                                                                      //               //child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString()),
                                                                      //               backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[getContentFile(groupByDate_media[dataindex]['details']?[index].id).length - 1].icon),
                                                                      //             ),
                                                                      //           ),
                                                                      //         ),
                                                                      //       )
                                                                      //     : Text(
                                                                      //         ""),
                                                                    ],
                                                                  ),
                                                                  Row(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .end,
                                                                    children: [
                                                                      GestureDetector(
                                                                        onTap:
                                                                            () {
                                                                          controller.updateAlbumdetails(
                                                                              dataindex,
                                                                              index,
                                                                              {
                                                                                "id": groupByDate_media[dataindex]['details']?[index].id,
                                                                                "mediaType": groupByDate_media[dataindex]['details']?[index].mediaType,
                                                                                "width": groupByDate_media[dataindex]['details']?[index].width,
                                                                                "height": groupByDate_media[dataindex]['details']?[index].height,
                                                                                "creationDate": groupByDate_media[dataindex]['details']?[index].creationDate
                                                                              });
                                                                          // details[dataindex][index] = {};
                                                                          selectedAlbumAndUnSelectedAlbum(controller
                                                                              .details
                                                                              .value
                                                                              .details);
                                                                          // setState(() {
                                                                          //   details[dataindex][index] = {
                                                                          //     "id": groupByDate_media[dataindex]['details']?[index].id,
                                                                          //     "mediaType": groupByDate_media[dataindex]['details']?[index].mediaType,
                                                                          //     "width": groupByDate_media[dataindex]['details']?[index].width,
                                                                          //     "height": groupByDate_media[dataindex]['details']?[index].height,
                                                                          //     "creationDate": groupByDate_media[dataindex]['details']?[index].creationDate
                                                                          //   };
                                                                          //   print("click");
                                                                          //   selectedAlbumAndUnSelectedAlbum(details);
                                                                          // });
                                                                        },
                                                                        child:
                                                                            Padding(
                                                                          padding: const EdgeInsets.symmetric(
                                                                              horizontal: 2,
                                                                              vertical: 0),
                                                                          child:
                                                                              CircleAvatar(
                                                                            // foregroundColor:
                                                                            //     Colors
                                                                            //         .white,
                                                                            backgroundColor:
                                                                                Colors.white,
                                                                            radius:
                                                                                14.5,
                                                                            child:
                                                                                CircleAvatar(
                                                                              backgroundColor: Colors.black54,
                                                                              radius: 14,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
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
                                                                              color: Colors.black26,
                                                                              borderRadius: BorderRadius.all(Radius.circular(10))),
                                                                          padding: EdgeInsets.symmetric(horizontal: 5),
                                                                          child: FutureBuilder(
                                                                              future: getDurationOfVideo(groupByDate_media[dataindex]['details']?[index]),
                                                                              builder: (cnt, data) {
                                                                                return (data.connectionState == ConnectionState.done)
                                                                                    ? Container(
                                                                                        // child: Text(data
                                                                                        //     .data
                                                                                        //     .toString()),
                                                                                        // color: Colors
                                                                                        //     .grey[300],

                                                                                        child: Text(data.data.toString().replaceAll(".", ":"), style: TextStyle(color: Colors.white, fontFamily: "Montserrat", fontWeight: FontWeight.w600, letterSpacing: 0.5)),
                                                                                      )
                                                                                    : Text("");
                                                                              })),
                                                                    ],
                                                                  )
                                                                ])
                                                          : Container(
                                                              padding:
                                                                  EdgeInsets
                                                                      .all(1),
                                                              child: Stack(
                                                                fit: StackFit
                                                                    .expand,
                                                                children: [
                                                                  Container(
                                                                    // color: Colors
                                                                    //         .grey[
                                                                    //     300],
                                                                    width:
                                                                        width,
                                                                    height:
                                                                        height,
                                                                    child:
                                                                        FadeInImage(
                                                                      fit: BoxFit
                                                                          .cover,
                                                                      placeholder:
                                                                          MemoryImage(
                                                                              kTransparentImage),
                                                                      image: p
                                                                          .ThumbnailProvider(
                                                                        mediumId:
                                                                            groupByDate_media[dataindex]['details']?[index].id,
                                                                        // mediumType:
                                                                        //     groupByDate_media[dataindex]
                                                                        //             ['details']?[index]
                                                                        //         .mediumType,
                                                                        highQuality:
                                                                            true,
                                                                      ),
                                                                      imageErrorBuilder: (cnt,
                                                                          obj,
                                                                          stack) {
                                                                        return Icon(
                                                                          Icons
                                                                              .photo,
                                                                          size:
                                                                              50,
                                                                        );
                                                                      },
                                                                    ),
                                                                  ),
                                                                  Row(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString() !=
                                                                              "null"
                                                                          ? Padding(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                                                              child: (getContentFile(groupByDate_media[dataindex]['details']?[index].id).length == 1)
                                                                                  ? Row(
                                                                                      children: [
                                                                                        CircleAvatar(
                                                                                          backgroundColor: Colors.blue,
                                                                                          radius: 13,
                                                                                          child: CircleAvatar(
                                                                                            radius: 10,
                                                                                            backgroundColor: Colors.transparent,
                                                                                            // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                            backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[0].icon),
                                                                                          ),
                                                                                        ),
                                                                                      ],
                                                                                    )
                                                                                  : (getContentFile(groupByDate_media[dataindex]['details']?[index].id).length == 2)
                                                                                      ? Row(
                                                                                          children: [
                                                                                            CircleAvatar(
                                                                                              backgroundColor: Colors.blue,
                                                                                              radius: 13,
                                                                                              child: CircleAvatar(
                                                                                                radius: 10,
                                                                                                backgroundColor: Colors.transparent,
                                                                                                // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[0].icon),
                                                                                              ),
                                                                                            ),
                                                                                            SizedBox(
                                                                                              width: 2,
                                                                                            ),
                                                                                            CircleAvatar(
                                                                                              backgroundColor: Colors.blue,
                                                                                              radius: 13,
                                                                                              child: CircleAvatar(
                                                                                                radius: 10,
                                                                                                backgroundColor: Colors.transparent,
                                                                                                // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[1].icon),
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        )
                                                                                      : (getContentFile(groupByDate_media[dataindex]['details']?[index].id).length >= 3)
                                                                                          ? Row(
                                                                                              children: [
                                                                                                CircleAvatar(
                                                                                                  backgroundColor: Colors.blue.shade400,
                                                                                                  radius: 13,
                                                                                                  child: CircleAvatar(
                                                                                                    radius: 10,
                                                                                                    backgroundColor: Colors.transparent,
                                                                                                    // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                    backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[0].icon),
                                                                                                  ),
                                                                                                ),
                                                                                                SizedBox(
                                                                                                  width: 2,
                                                                                                ),
                                                                                                CircleAvatar(
                                                                                                  backgroundColor: Colors.blue,
                                                                                                  radius: 13,
                                                                                                  child: CircleAvatar(
                                                                                                    radius: 10,
                                                                                                    backgroundColor: Colors.transparent,
                                                                                                    // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                    backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[1].icon),
                                                                                                  ),
                                                                                                ),
                                                                                                SizedBox(
                                                                                                  width: 2,
                                                                                                ),
                                                                                                CircleAvatar(
                                                                                                  backgroundColor: Colors.blue,
                                                                                                  radius: 13,
                                                                                                  child: CircleAvatar(
                                                                                                    radius: 10,
                                                                                                    backgroundColor: Colors.transparent,
                                                                                                    // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).length.toString()),
                                                                                                    backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[2].icon),
                                                                                                  ),
                                                                                                ),
                                                                                              ],
                                                                                            )
                                                                                          : Text(""))
                                                                          : Text(""),
                                                                      // getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString() !=
                                                                      //         "null"
                                                                      //     ? Visibility(
                                                                      //         visible: getContentFile(groupByDate_media[dataindex]['details']?[index].id).length == 2 ? true : false,
                                                                      //         child: Padding(
                                                                      //           padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                                                      //           child: CircleAvatar(
                                                                      //             backgroundColor: Colors.blue,
                                                                      //             radius: 11,
                                                                      //             child: CircleAvatar(
                                                                      //               radius: 10,
                                                                      //               backgroundColor: Colors.transparent,
                                                                      //               // child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString()),
                                                                      //               backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[1].icon),
                                                                      //             ),
                                                                      //           ),
                                                                      //         ),
                                                                      //       )
                                                                      //     : Text(
                                                                      //         ""),
                                                                      // getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString() !=
                                                                      //         "null"
                                                                      //     ? Visibility(
                                                                      //         visible: getContentFile(groupByDate_media[dataindex]['details']?[index].id).length > 2,
                                                                      //         child: Padding(
                                                                      //           padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                                                      //           child: CircleAvatar(
                                                                      //             backgroundColor: Colors.blue,
                                                                      //             radius: 11,
                                                                      //             child: CircleAvatar(
                                                                      //               radius: 10,
                                                                      //               backgroundColor: Colors.transparent,
                                                                      //               //child: Text(getContentFile(groupByDate_media[dataindex]['details']?[index].id).toString()),
                                                                      //               backgroundImage: NetworkToFileImage(url: getContentFile(groupByDate_media[dataindex]['details']?[index].id)[getContentFile(groupByDate_media[dataindex]['details']?[index].id).length - 1].icon),
                                                                      //             ),
                                                                      //           ),
                                                                      //         ),
                                                                      //       )
                                                                      //     : Text(
                                                                      //         ""),
                                                                    ],
                                                                  ),
                                                                  Row(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .end,
                                                                    children: [
                                                                      GestureDetector(
                                                                        onTap:
                                                                            () {
                                                                          controller.updateAlbumdetails(
                                                                              dataindex,
                                                                              index,
                                                                              {
                                                                                "id": groupByDate_media[dataindex]['details']?[index].id,
                                                                                "mediaType": groupByDate_media[dataindex]['details']?[index].mediaType,
                                                                                "width": groupByDate_media[dataindex]['details']?[index].width,
                                                                                "height": groupByDate_media[dataindex]['details']?[index].height,
                                                                                "creationDate": groupByDate_media[dataindex]['details']?[index].creationDate
                                                                              });
                                                                          // details[dataindex][index] = {};
                                                                          selectedAlbumAndUnSelectedAlbum(controller
                                                                              .details
                                                                              .value
                                                                              .details);
                                                                          // setState(
                                                                          //     () {
                                                                          //   details[dataindex]
                                                                          //       [
                                                                          //       index] = {
                                                                          //     "id":
                                                                          //         groupByDate_media[dataindex]['details']?[index].id,
                                                                          //     "mediaType":
                                                                          //         groupByDate_media[dataindex]['details']?[index].mediaType,
                                                                          //     "width":
                                                                          //         groupByDate_media[dataindex]['details']?[index].width,
                                                                          //     "height":
                                                                          //         groupByDate_media[dataindex]['details']?[index].height,
                                                                          //     "creationDate":
                                                                          //         groupByDate_media[dataindex]['details']?[index].creationDate
                                                                          //   };
                                                                          //   print(
                                                                          //       "click photo $details");
                                                                          //   selectedAlbumAndUnSelectedAlbum(
                                                                          //       details);
                                                                          // });
                                                                        },
                                                                        child:
                                                                            Padding(
                                                                          padding: const EdgeInsets.symmetric(
                                                                              horizontal: 2,
                                                                              vertical: 2),
                                                                          child:
                                                                              CircleAvatar(
                                                                            // foregroundColor:
                                                                            //     Colors
                                                                            //         .white,
                                                                            backgroundColor:
                                                                                Colors.white,
                                                                            radius:
                                                                                14.5,
                                                                            child:
                                                                                CircleAvatar(
                                                                              backgroundColor: Colors.black54,
                                                                              radius: 14,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      )
                                                                    ],
                                                                  ),
                                                                ],
                                                              ));
                                                }));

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

                      tooltip: '',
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
        bottomSheet: BottomSheet(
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      // width: width * 0.1,
                      child: Obx(() {
                        return controller
                                    .userProfileRespons
                                    .value
                                    .userProfileRespons
                                    ?.userProfileDetail
                                    .isExpire ==
                                "active"
                            ? Row(
                                children: [
                                  Obx(() {
                                    return Checkbox(
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(10))),
                                        activeColor: Colors.green,
                                        visualDensity:
                                            VisualDensity.comfortable,
                                        value: controller.paidUserFHD.value
                                                    .paidUserFHD ==
                                                0
                                            ? false
                                            : true,
                                        onChanged: (v) {
                                          controller.updatepaidUserFHD(
                                              v == true ? 1 : 0);
                                        });
                                  }),
                                  Text("FHD",
                                      style: TextStyle(
                                        color: Color(0xFF6790D3),
                                        fontFamily: "Montserrat",
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: 0.5,
                                      ))
                                ],
                              )
                            : Row(
                                children: [
                                  Checkbox(
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(10))),
                                      visualDensity: VisualDensity.comfortable,
                                      value: true,
                                      splashRadius: 2,
                                      fillColor: MaterialStateProperty.all(
                                          Colors.grey),
                                      onChanged: (v) {}),
                                  Text("FHD",
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontFamily: "Montserrat",
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: 0.5,
                                      ))
                                ],
                              );
                      }),
                    ),
                    //                  // int.parse(controller
                    //     .selectedAlbumImagesCount.value.selectedAlbumImagesCount
                    //     .toString()) >
                    // 0
                    Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Obx(() {
                          return int.parse(controller.selectedAlbumImagesCount
                                      .value.selectedAlbumImagesCount
                                      .toString()) >
                                  0
                              ? ElevatedButton(
                                  style: ButtonStyle(
                                      backgroundColor:
                                          MaterialStateProperty.all(
                                              Colors.green.shade600),
                                      shape: MaterialStateProperty.all(
                                          StadiumBorder())),
                                  onPressed: () {
                                    // print(uploadedFiles.singleWhere((element) {
                                    //   print(element['fileId']);
                                    //   return element['fileId'] == 1517;
                                    // }));
                                    print(
                                        "availableAlbums ${availableAlbums.toList()}");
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
                                )
                              : ElevatedButton(
                                  style: ButtonStyle(
                                      backgroundColor:
                                          MaterialStateProperty.all(
                                              Colors.grey),
                                      shape: MaterialStateProperty.all(
                                          StadiumBorder())),
                                  onPressed: () {},
                                  child: Text(
                                      "Next (${controller.selectedAlbumImagesCount.value.selectedAlbumImagesCount.toString()})",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 1,
                                      )),
                                );
                        })),
                  ],
                ),
              );
            }));
  }
}
// To parse this JSON data, do
//
//     final signUp = signUpFromJson(jsonString);

//controller.selectedAlbumImagesCount.value.selectedAlbumImagesCount
/**
 





 
 */
