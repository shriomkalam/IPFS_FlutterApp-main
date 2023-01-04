import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sim_country_code/flutter_sim_country_code.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/Api_Repository/ApiRepository.dart';
import 'package:ipfs_family_album/UserProfile/ProfileMenu/Menu.dart';

import '../../../Constant/ConstantDetail.dart';
import '../../../Constant/LoaderClass.dart';
import '../../../StateManagement/MyController.dart';

class USerChildProfileSetting extends StatefulWidget {
  USerChildProfileSetting({Key? key}) : super(key: key);

  @override
  State<USerChildProfileSetting> createState() =>
      _USerChildProfileSettingState();
}

class _USerChildProfileSettingState extends State<USerChildProfileSetting> {
  bool isMuteNotification = false;
  OverlayEntry? loader;
  MyController controller = Get.put(MyController());

  void childRemove(childID, childType) {
    ApiRepository().childRemove(childID, childType).then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        log(value.toString());
        Loader.hideLoader(loader!);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            Shared.pref?.remove("id");
            Future.delayed(Duration(seconds: 1))
                .then((value) => Get.offAllNamed("/UserTimeline"));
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

  Widget removeBaby(var loader) {
    return Container(
      // color: Colors.amber,
      alignment: Alignment.bottomCenter,
      padding: EdgeInsets.symmetric(vertical: 20),

      child: MaterialButton(
        visualDensity: VisualDensity.comfortable,
        minWidth: Get.width * 0.7,
        hoverElevation: 0,
        hoverColor: Colors.grey.shade100,
        padding: EdgeInsets.zero,
        shape: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(18)),
        splashColor: Colors.grey.shade100,
        onPressed: (() {
          //validation();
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
                            Overlay.of(context)!.insert(loader);
                            childRemove(
                                controller.userchildProfileDetail.value
                                    .childProfileDetail?.childProfile.id,
                                controller.userchildProfileDetail.value
                                    .childProfileDetail?.childProfile.type);
                          },
                          child: Text(
                            "YES",
                            style: TextStyle(
                                color: Color(0xFF818181),
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w600,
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
                                color: Color(0xFF818181),
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w600,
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
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      // color:
                      // Colors.pink,
                      // width: constraints
                      //         .maxWidth *
                      //     0.7,
                      padding: EdgeInsets.all(5),
                      child: Text(
                        "You will be unable to manage or access this album. If all admins delete this album, this album will no longer be able to update and add followers.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Color(0xFF6790D3),
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                            fontSize: 14),
                      ),
                    )
                  ],
                ),
              ));
        }),
        child: Container(
            height: Get.height * 0.06,
            width: Get.width * 0.7,
            decoration: BoxDecoration(
                // gradient: const LinearGradient(colors: [
                //   Color(0xFFBDB2FF),
                //   Color(0xFF8AB6FF),
                // ]),
                color: Color(0xFFFFE3E3),
                // boxShadow: const [
                //   BoxShadow(blurRadius: 0.5, color: Color(0xFFA0C4FF))
                // ],
                borderRadius: BorderRadius.circular(20)),
            alignment: Alignment.center,
            child: const Text("Remove Baby",
                style: TextStyle(
                    color: Color(0xFFFF7474),
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                    fontSize: 18))),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context);
    Widget body() {
      return Container(
        // color: Colors.red,
        height: height,
        width: width,
        child: Column(
          children: [
            Expanded(
              child: Container(
                // color: Colors.green,
                padding: EdgeInsets.symmetric(vertical: 10),
                child: ListView(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  children: [
                    ListTile(
                      onTap: (() {
                        Get.toNamed("/USerChildStoragePlans");
                      }),
                      visualDensity: VisualDensity.comfortable,
                      minLeadingWidth: 10,
                      horizontalTitleGap: 20,
                      title: Text(
                        "Storage",
                        maxLines: 1,
                        style: const TextStyle(
                          color: Color(0xFF33568F),
                          fontFamily: "Montserrat",
                          letterSpacing: 0.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward,
                        color: Color(0xFF6790D3),
                      ),
                    ),
                    ListTile(
                      onTap: (() {}),
                      visualDensity: VisualDensity.comfortable,
                      minLeadingWidth: 10,
                      horizontalTitleGap: 20,
                      title: Text(
                        "Data recovery",
                        maxLines: 1,
                        style: const TextStyle(
                          color: Color(0xFF33568F),
                          fontFamily: "Montserrat",
                          letterSpacing: 0.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward,
                        color: Color(0xFF6790D3),
                      ),
                    ),
                    ListTile(
                        visualDensity: VisualDensity.comfortable,
                        minLeadingWidth: 10,
                        horizontalTitleGap: 20,
                        title: Text(
                          "Mute Notification",
                          maxLines: 1,
                          style: const TextStyle(
                            color: Color(0xFF33568F),
                            fontFamily: "Montserrat",
                            letterSpacing: 0.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        trailing: Switch(
                            value: isMuteNotification,
                            onChanged: (v) {
                              print(v);
                              setState(() {
                                isMuteNotification = v;
                              });
                            }))
                  ],
                ),
              ),
            ),
            Expanded(
              child: removeBaby(loader),
            )
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        toolbarHeight: 40,
        bottomOpacity: 0,
        iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
        automaticallyImplyLeading: true,
        centerTitle: true,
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
      body: body(),
    );
  }
}
