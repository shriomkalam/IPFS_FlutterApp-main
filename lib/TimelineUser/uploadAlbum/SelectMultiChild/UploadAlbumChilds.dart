import 'dart:convert';
import 'dart:developer';

import 'package:chip_list/chip_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/Constant/ConstantDetail.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';

import '../../../Api_Repository/ApiRepository.dart';
import '../../../Constant/LoaderClass.dart';
import '../../UserChildrens/UserChildrens.dart';
import '../../UsersChildAlbums/UserChildAlbum.dart';
import '../AccessVisiblity.dart';

class UploadWithMultiChilds extends StatefulWidget {
  const UploadWithMultiChilds({Key? key}) : super(key: key);

  @override
  State<UploadWithMultiChilds> createState() => _UploadWithMultiChildsState();
}

class _UploadWithMultiChildsState extends State<UploadWithMultiChilds> {
  TextEditingController addTag = TextEditingController();
  int _currentIndex = 0;
  List<String> options = [
    'add +',
    'family trip',
    'walking for the first time',
    'Birthday',
  ];
  List childId = [];
  MyController controller = Get.put(MyController());
  OverlayEntry? loader;
  var selected = "parents";
  int counting = 0;
  void uploadAlbum(Object modal, var loader, var context) async {
    controller.updateprogressAlbumUploadVisiblity(true);

    //Testing code here

    // ApiRepository().addChildAlbumTesting(modal);

    // original code below : -
    print(
        "groupByDate_media : - ${Get.parameters["groupByDate_media.length"].toString()}");
    controller.updatealbumUplodgroupByDatemedia(
        int.parse(Get.parameters["groupByDate_media.length"].toString()));

    print(
        "progress ${controller.progressAlbumUploadVisiblity.value.progressAlbumUploadVisiblity}");
    Future.delayed(Duration(milliseconds: 100))
        .then((value) => Get.toNamed("/UserTimeline"));

    ApiRepository().addChildAlbum(modal).then((value) async {
      if (value.body != null) {
        controller.updatebatchIsSelect(0);
        //Get.closeAllSnackbars();

        // log("uploaded ${value.body.toString()}");
        // log(value.body.toString());
        var jsonData = jsonDecode(value.body);

        print(jsonData.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            counting++;
            controller.updatealbumUplodedcounting(counting);
            // setState(() {
            //   counting++;
            // });
            print(counting.toString());
            print(value.body);

            // print("uploadAlbumList.length ${Get.arguments.length}");
            if (counting.toString() ==
                Shared.pref?.getInt("length").toString()) {
              // controller.updatealbumUplodedcounting(10);
              Future.delayed(Duration(milliseconds: 800)).then((value) =>
                  controller.updateprogressAlbumUploadVisiblity(false));

              ApiRepository()
                  .getUserChildAlbums(jsonData['data']['child_id'])
                  .then((value) {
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
                        controller.updatealbumDetail(userchildAlbum.data ?? []);
                        controller.updatebatchIsSelect(int.parse(
                            userchildAlbum.data?.length.toString() ?? ''));
                        log(value.toString());
                      } else {
                        UsersChildAlbums userchildAlbum =
                            UsersChildAlbums.fromJson(jsonData);
                        controller.updatealbumDetail(userchildAlbum.data ?? []);

                        print(
                            "userchil  dAlbum ${userchildAlbum.data?.toList()}");
                        controller.updatebatchIsSelect(0);
                      }
                      // setState(() {
                      //   visible = true;
                      // });
                      //controller.updateuserChildrens(userchildrens.data);
                    } else {
                      Constant.showSnackbar(msg: jsonData['message']);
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

              // for (int i = 0; i <= 100; i++) {
              //   pd.update(value: i);
              //   i++;
              //   await Future.delayed(Duration(milliseconds: 100));
              // }
              print("__Child NAme and ID___");
              print(jsonData['data']['child_id'].toString());
              print(jsonData['data']['child_name'].toString());
              print("__Child NAme and ID___");
              Shared.pref?.setString(
                  "childId", "${jsonData['data']['child_id'].toString()}");
              Shared.pref?.setString(
                  "childName", "${jsonData['data']['child_name'].toString()}");
              // Constant.showSnackbar(msg: jsonData['message']);
              // getRelations();

              controller.addAlbumuploadTag.value.addAlbumuploadTag?.clear();
              controller.addAlbumuploadTagID.value.addAlbumuploadTagID?.clear();
              //controller.isCheckeded.value.isChecked.clear();
              Shared.pref?.setInt("length", 0);
              // Loader.hideLoader(loader);

              // Future.delayed(const Duration(milliseconds: 100))
              //     .then((value) => Get.offAllNamed("/UserTimeline"));
            }
          } else {
            controller.addAlbumuploadTag.value.addAlbumuploadTag?.clear();
            controller.addAlbumuploadTagID.value.addAlbumuploadTagID?.clear();

            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        controller.addAlbumuploadTag.value.addAlbumuploadTag?.clear();
        controller.addAlbumuploadTagID.value.addAlbumuploadTagID?.clear();

        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void getChildrens() {
    Future.delayed(Duration(milliseconds: 50))
        .then((value) => controller.updateuserChildrensDelete());
    ApiRepository().getUserChilds().then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        log(jsonData.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            UserChildrens userchildrens = UserChildrens.fromJson(jsonData);

            controller.updateuserChildrens(userchildrens.data);
            controller.updatelengthChecked(userchildrens.data.length);
          } else {
            //  Constant.showSnackbar(msg: jsonData['message']);

          }
        }
      } else {
        // Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getChildrens();
    print("Get.arguments.length : ${Get.arguments.length}");
    Shared.pref?.setInt("length", Get.arguments.length);
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context);
    void validation(var loader, var imageListdata, var context) {
      //log(imageListdata.toString());
      imageListdata.forEach((request) {
        Map details = {
          "childs_id": childId.toList(),
          "date": request['date'],
          "description": request['description'],
          "visible": selected,
          "content": request['content'],
          "tags": request['tags'],
        };
        print("details .... ${details.toString()}");
        print("___________________________");

        uploadAlbum(details, loader, context);
      });
    }
    /* 1497 , 1498 1192 1191
      "date" : "2022-08-08",//required
        "childs_id" : [1,9],//required
        "visible" : "",//required

        "content" : "image",//
        "thumb" : "image",//
        "duration" : "200",//
        "description" : "jsdfhjsgfs sdjkfhsd jksdfhsd jksdfh sdfkhsfd"//
    */

    Widget body() {
      return SingleChildScrollView(
        child: Container(
          height: height * 0.8,
          width: width,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  //   color: Colors.red,
                  child: Column(
                    children: [
                      Container(
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Text("Upload to",
                            style: TextStyle(
                                color: Colors.black,
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.1,
                                fontSize: 16)),
                      ),
                      Obx(() {
                        return Visibility(
                          visible: int.parse(controller.userChildrens.value
                                          .userChildrens?.length
                                          .toString() ??
                                      "") >
                                  0
                              ? false
                              : true,
                          child: SizedBox(
                            height: 20,
                          ),
                        );
                      }),
                      Obx(() {
                        return ListView.separated(
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            padding: const EdgeInsets.all(0),
                            itemBuilder: (cnt, index) {
                              return Visibility(
                                visible: controller.userChildrens.value
                                        .userChildrens?[index].edit_option ==
                                    true,
                                child: ListTile(
                                    // onTap: (() {
                                    //   print(controller.userChildrens.value
                                    //       .userChildrens?[index].childs_id
                                    //       .toString());
                                    //   Shared.get().then((sharedPreference) {
                                    //     sharedPreference.setString("childName",
                                    //         "${controller.userChildrens.value.userChildrens?[index].name.toString() ?? ""}");
                                    //     sharedPreference.setString("childId",
                                    //         "${controller.userChildrens.value.userChildrens?[index].childs_id.toString() ?? ""}");
                                    //   }).then((value) {
                                    //     print(
                                    //         "id of child is : ${Shared.pref?.getString("childId")}");
                                    //     Get.offAllNamed("/UserTimeline",
                                    //         parameters: {
                                    //           "getAlbumById":
                                    //               "${Shared.pref?.getString("childId")}"
                                    //         });
                                    //   });
                                    // }),
                                    minVerticalPadding: 0,
                                    visualDensity: VisualDensity.comfortable,
                                    minLeadingWidth: 10,
                                    horizontalTitleGap: 15,
                                    leading: Stack(
                                      children: [
                                        CircleAvatar(
                                          backgroundColor: Colors.transparent,
                                          foregroundImage: getImages(controller
                                              .userChildrens
                                              .value
                                              .userChildrens?[index]
                                              .icon),
                                        ),
                                        Positioned(
                                          bottom: 0.5,
                                          left: 21,
                                          child: Visibility(
                                            visible: controller
                                                    .userChildrens
                                                    .value
                                                    .userChildrens?[index]
                                                    .isPremium !=
                                                'free',
                                            child: Image(
                                              image: AssetImage(
                                                  "assets/images/premium.png"),
                                              height: 15,
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                    trailing: Obx(() {
                                      return controller
                                                  .userChildrens
                                                  .value
                                                  .userChildrens?[index]
                                                  .isExpire
                                                  .toString() ==
                                              "expire"
                                          ? Text(
                                              "Plan Expired",
                                              maxLines: 1,
                                              style: const TextStyle(
                                                color: Colors.red,
                                                fontFamily: "Montserrat",
                                                fontWeight: FontWeight.w600,
                                              ),
                                            )
                                          : Checkbox(
                                              materialTapTargetSize:
                                                  MaterialTapTargetSize
                                                      .shrinkWrap,
                                              activeColor: Color(0xFF6790D3),
                                              value: controller.isCheckeded
                                                  .value.isChecked[index],
                                              onChanged: (checked) {
                                                print(controller.isCheckeded
                                                    .value.isChecked.length
                                                    .toString());
                                                if (checked == true) {
                                                  // log(list[index].toString());
                                                  print(
                                                      "Plese cheked $checked $index");
                                                  print(
                                                      "child id ${controller.userChildrens.value.userChildrens?[index].childs_id}");
                                                  controller.updateIsChecked(
                                                      checked, index);
                                                  childId.add(controller
                                                      .userChildrens
                                                      .value
                                                      .userChildrens?[index]
                                                      .childs_id);
                                                  // _dialogue(width, list[index], checked, index);
                                                } else {
                                                  controller.updateIsChecked(
                                                      checked, index);
                                                  // for (var i = 0; i < details.length; i++) {
                                                  //   if (details[i].first.accountNumber.toString() ==
                                                  //       list[index].accountNumber.toString()) {
                                                  //     details.remove(details[i]);
                                                  //   }

                                                }
                                              });
                                    }),
                                    title: Text(
                                      controller.userChildrens.value
                                              .userChildrens?[index].name
                                              .toString() ??
                                          ".....",
                                      maxLines: 1,
                                      style: const TextStyle(
                                        color: Color(0xFF818181),
                                        fontFamily: "Montserrat",
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    subtitle: Text(
                                      "${controller.userChildrens.value.userChildrens?[index].old_birth_date.toString()}",
                                    )),
                              );
                            },
                            separatorBuilder: (cnt, index) {
                              return const Divider(
                                color: Color(0xFFDCDCDC),
                                height: 0.5,
                                thickness: 0.9,
                              );
                            },
                            itemCount: controller.userChildrens.value
                                    .userChildrens?.length ??
                                0);
                      })
                    ],
                  ),
                ),
                Container(
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text("Privacy Settings",
                      style: TextStyle(
                          color: Colors.black,
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.1,
                          fontSize: 16)),
                ),
                Container(
                  //color: Colors.blue,
                  child: ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: visiblityAccess.length,
                      itemBuilder: (cnt, index) {
                        return RadioListTile(
                          contentPadding: EdgeInsets.zero,
                          isThreeLine: false,
                          visualDensity: VisualDensity.comfortable,
                          groupValue: selected.toString(),
                          subtitle: Text(
                              visiblityAccess[index].description.toString(),
                              style: TextStyle(
                                color: Color(0xFF818181),
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1,
                              )),
                          title: Text(
                              visiblityAccess[index].title.toString(), //818181
                              style: TextStyle(
                                color: Color(0xFF6790D3),
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1,
                              )),
                          value: visiblityAccess[index].value.toString(),
                          activeColor: Colors.blue,
                          onChanged: (value) {
                            setState(() {
                              selected = value.toString();
                            });
                            print(value.toString().toString());
                            // setState(() {
                            //   groupValue[index][index] =
                            //       value.toString();
                            //   selectAnswers?[index] =
                            //       value.toString();
                            // });

                            //print(selectAnswers.toString());
                          },
                        );
                      }),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
        title: const Text("Setting",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF6790D3),
              fontFamily: "Montserrat",
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            )),
      ),
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: body(),
      bottomSheet: BottomSheet(
          onClosing: () {},
          builder: (cnt) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      blurRadius: 0,
                      color: Colors.grey.shade300,
                      blurStyle: BlurStyle.outer,
                      spreadRadius: 0)
                ],
                // borderRadius: const BorderRadius.only(
                //     topLeft: Radius.circular(0),
                //     topRight: Radius.circular(0))
              ),

              //Only visible to parents
              height: height * 0.07,
              width: width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // IconButton(
                  //     onPressed: () {
                  //       Get.bottomSheet(BottomSheet(
                  //           enableDrag: false,
                  //           onClosing: () {},
                  //           builder: (cnt) {
                  //             return Container(
                  //                 color: Colors.white,
                  //                 width: width,
                  //                 height: height * 0.4,
                  //                 child: ListView.builder(
                  //                     shrinkWrap: true,
                  //                     itemCount: visiblityAccess.length,
                  //                     itemBuilder: (cnt, index) {
                  //                       return RadioListTile(
                  //                         contentPadding: EdgeInsets.zero,
                  //                         isThreeLine: false,
                  //                         visualDensity:
                  //                             VisualDensity.comfortable,
                  //                         groupValue: selected.toString(),
                  //                         subtitle: Text(
                  //                             visiblityAccess[index]
                  //                                 .description
                  //                                 .toString(),
                  //                             style: TextStyle(
                  //                               color: Color(0xFF818181),
                  //                               fontFamily: "Montserrat",
                  //                               fontWeight: FontWeight.w600,
                  //                               letterSpacing: 1,
                  //                             )),
                  //                         title: Text(
                  //                             visiblityAccess[index]
                  //                                 .title
                  //                                 .toString(), //818181
                  //                             style: TextStyle(
                  //                               color: Color(0xFF6790D3),
                  //                               fontFamily: "Montserrat",
                  //                               fontWeight: FontWeight.w600,
                  //                               letterSpacing: 1,
                  //                             )),
                  //                         value: visiblityAccess[index]
                  //                             .value
                  //                             .toString(),
                  //                         activeColor: Colors.blue,
                  //                         onChanged: (value) {
                  //                           Get.back();
                  //                           setState(() {
                  //                             selected = value.toString();
                  //                           });
                  //                           print(value.toString().toString());
                  //                           // setState(() {
                  //                           //   groupValue[index][index] =
                  //                           //       value.toString();
                  //                           //   selectAnswers?[index] =
                  //                           //       value.toString();
                  //                           // });

                  //                           //print(selectAnswers.toString());
                  //                         },
                  //                       );
                  //                     }));
                  //           }));
                  //     },
                  //     icon: Icon(Icons.visibility)),
                  // Text(
                  //     "${selected.toString() == "family_other" ? "visible to family and other" : "Only visible to ${selected.capitalizeFirst.toString()}"}",
                  //     style: TextStyle(
                  //       color: Color(0xFF818181),
                  //       fontFamily: "Montserrat",
                  //       fontWeight: FontWeight.w600,
                  //       letterSpacing: 1,
                  //     )),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ElevatedButton(
                      style: ButtonStyle(
                          backgroundColor:
                              MaterialStateProperty.all(Colors.green.shade600),
                          shape: MaterialStateProperty.all(StadiumBorder())),
                      onPressed: () async {
                        // Get.to(UploadWithMultiChilds());
                        // uploadAlbumList.clear();
                        // List files = [];

                        // var groupByDate = groupBy(data!, (obj) {
                        //   Map d = obj as Map;
                        //   return d['date'].toString();
                        // });

                        // groupByDate.forEach((key, value) {

                        //   files.add(value);
                        // });

                        // for (var i = 0; i < files.length; i++) {
                        //  Map details = {
                        //     "childs_id": Shared.pref?.getString("childid"),
                        //     "date": "${files[i].first['date'].toString()}",
                        //     "description":
                        //         "${albumDescriptionControllers?[i].text.toString() ?? " "}",
                        //     "visible": "$selected",
                        //     "content": files[i],
                        //     "tags": tagListId?[i]
                        //   };
                        //   uploadAlbumList.add(details);
                        // }
                        if (childId.isEmpty) {
                          Constant.showSnackbar(msg: "Please Select Child");
                        } else {
                          //  print(Get.arguments.toString());

                          validation(loader, Get.arguments, context);
                        }

                        // validation(loader, uploadAlbumList, context);
                      },
                      child: Text("Upload",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                          )),
                    ),
                  ),
                ],
              ),
            );
          }),
    );
  }
}
// To parse this JSON data, do
//
//     final signUp = signUpFromJson(jsonString);
