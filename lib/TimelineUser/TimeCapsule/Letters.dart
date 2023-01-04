import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:network_to_file_image/network_to_file_image.dart';

import '../../Api_Repository/ApiRepository.dart';
import '../../Constant/ConstantDetail.dart';
import '../../Constant/LoaderClass.dart';
import '../../StateManagement/MyController.dart';
import 'ChildLetters.dart';

class Letters extends StatefulWidget {
  Letters({Key? key}) : super(key: key);

  @override
  State<Letters> createState() => _LettersState();
}

class _LettersState extends State<Letters> {
  MyController controller = Get.put(MyController());
  OverlayEntry? loader;
  NetworkToFileImage getImagesWidget(var url) {
    return NetworkToFileImage(
      url: "${url}",
      file: fileFromDocsDir("${url.toString()}"),
      debug: true,
    );
  }

  void getChildLetters(var letterID, var loader) {
    //controller.userChildrens.value.userChildrens?.clear();
    controller.updateparticularChildLetter(null);
    ApiRepository().getUserparticularChildLetter(letterID).then((value) {
      Loader.hideLoader(loader);
      if (value != null) {
        var jsonData = jsonDecode(value);
        log("child letter${value.toString()}");

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            ChildLetterDetail childLetter =
                ChildLetterDetail.fromJson(jsonData['data']);

            controller.updateparticularChildLetter(childLetter);
            if (controller.particularChildLetter.value.particularChildLetter
                    ?.isEdit ==
                true) {
              Get.toNamed("/EditLetter");
            } else {
              Get.toNamed("/ViewSentLetter");
            }
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context);
    Widget body() {
      return Container(
        height: height,
        width: width,
        //color: Colors.green,
        //margin: const EdgeInsets.symmetric(vertical: 5),
        child: Column(
          children: [
            ListTile(
              onTap: (() {}),
              minVerticalPadding: 0,
              visualDensity: VisualDensity.comfortable,
              minLeadingWidth: 10,
              horizontalTitleGap: 10,
              trailing: ElevatedButton(
                  onPressed: () {
                    Get.toNamed("/AddLetter");
                  },
                  child: Text(
                    "Write",
                    style: TextStyle(
                        // color: Color(0xFF6790D3),
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1),
                  )),
              subtitle: Text(
                "Write a Time capsule to  ${Shared.pref?.getString("childName").toString()}",
                style: const TextStyle(
                  color: Color(0xFF818181),
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.w600,
                ),
              ),
              title: Text(
                "Time Capsule of ${Shared.pref?.getString("childName").toString()}",
                style: TextStyle(
                  color: Color(0xFF6790D3),
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Expanded(child: Obx(() {
              return ListView.builder(
                itemBuilder: (cnt, index) {
                  return GestureDetector(
                    onTap: () {
                      // Overlay.of(context)!.insert(loader!);

                      // getChildLetters(
                      //     controller.childLetters.value.childLetters
                      //         ?.childLetterDetail[index].id,
                      //     loader);

                      print(
                          "letter ${controller.childLetters.value.childLetters?.childLetterDetail[index].toJson()}");
                    },
                    child: Card(
                      shadowColor: Color(0xFF6790D3),
                      elevation: 5,
                      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                      child: Column(
                        children: [
                          ListTile(
                            minVerticalPadding: 0,
                            visualDensity: VisualDensity.comfortable,
                            minLeadingWidth: 10,
                            contentPadding: EdgeInsets.symmetric(horizontal: 5),
                            horizontalTitleGap: 10,
                            // leading: const Image(
                            //     image: AssetImage("assets/images/userPic.png")),

                            leading: CircleAvatar(
                              radius: 24,
                              backgroundImage:
                                  AssetImage("assets/images/Circle.png"),
                              child: CircleAvatar(
                                radius: 21,
                                backgroundColor: Colors.transparent,
                                foregroundImage: getImagesWidget(controller
                                    .childLetters
                                    .value
                                    .childLetters
                                    ?.childLetterDetail[index]
                                    .child_icon),
                              ),
                            ),
                            subtitle: Text(
                              "${(controller.childLetters.value.childLetters?.childLetterDetail[index].day == "0") ? controller.childLetters.value.childLetters?.childLetterDetail[index].saveDraft.capitalizeFirst : "${controller.childLetters.value.childLetters?.childLetterDetail[index].saveDraft.capitalizeFirst}"}",
                              style: const TextStyle(
                                color: Color(0xFF818181),
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            title: Text(
                              "Time Capsule From ${(controller.childLetters.value.childLetters?.childLetterDetail[index].relation == "") ? "Pet Owner" : controller.childLetters.value.childLetters?.childLetterDetail[index].relation.toString()}",
                              style: TextStyle(
                                color: Color(0xFF6790D3),
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            trailing: (controller
                                        .childLetters
                                        .value
                                        .childLetters
                                        ?.childLetterDetail[index]
                                        .isEdit ==
                                    true)
                                ? OutlinedButton(
                                    onPressed: () {
                                      Overlay.of(context)!.insert(loader!);

                                      getChildLetters(
                                          controller
                                              .childLetters
                                              .value
                                              .childLetters
                                              ?.childLetterDetail[index]
                                              .id,
                                          loader);
                                    },
                                    child: Text(
                                      "Update",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF818181),
                                        fontFamily: "Montserrat",
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ))
                                : OutlinedButton(
                                    onPressed: () {
                                      Overlay.of(context)!.insert(loader!);

                                      getChildLetters(
                                          controller
                                              .childLetters
                                              .value
                                              .childLetters
                                              ?.childLetterDetail[index]
                                              .id,
                                          loader);
                                    },
                                    child: Text(
                                      "View",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF818181),
                                        fontFamily: "Montserrat",
                                        fontWeight: FontWeight.w600,
                                      ),
                                    )),
                          ),
                          Divider(
                            thickness: 1,
                            height: 2,
                            endIndent: width * 0.4,
                            indent: 10,
                            color: Color(0xFF6790D3),
                          ),
                          Divider(
                            thickness: 0.4,
                            height: 1,
                            endIndent: width * 0.4,
                            indent: 10,
                            color: Color(0xFF6790D3),
                          ),
                          ListTile(
                            minVerticalPadding: 20,
                            visualDensity: VisualDensity.comfortable,
                            minLeadingWidth: 10,
                            horizontalTitleGap: 10,
                            // trailing: ElevatedButton(
                            //     onPressed: () {},
                            //     child: Text(
                            //       "Write letter",
                            //       style: TextStyle(
                            //         // color: Color(0xFF6790D3),
                            //         fontFamily: "Montserrat",
                            //         fontWeight: FontWeight.w600,
                            //       ),
                            //     )),
                            trailing: Visibility(
                              visible: (controller
                                          .childLetters
                                          .value
                                          .childLetters
                                          ?.childLetterDetail[index]
                                          .day ==
                                      "0")
                                  ? false
                                  : true,
                              child: Container(
                                child: Column(
                                  children: [
                                    Text(
                                      "After",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF818181),
                                        fontFamily: "Montserrat",
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10),
                                        color: Colors.grey.shade200,
                                        child: FittedBox(
                                            child: Text(
                                          "${controller.childLetters.value.childLetters?.childLetterDetail[index].day}",
                                          style: TextStyle(
                                              color: Color.fromARGB(
                                                  255, 160, 178, 207),
                                              fontFamily: "Montserrat",
                                              fontWeight: FontWeight.w600,
                                              fontSize: 18),
                                        ))),
                                    Text(
                                      "Days",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF818181),
                                        fontFamily: "Montserrat",
                                        fontWeight: FontWeight.w600,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            subtitle: Text(
                              "Delivery Date : ${controller.childLetters.value.childLetters?.childLetterDetail[index].deliveryDate} ",
                              style: TextStyle(
                                color: Color(0xFF818181),
                                fontSize: 14,
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            title: Text(
                              "Sending Date : ${controller.childLetters.value.childLetters?.childLetterDetail[index].sendDate} ",
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF818181),
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                itemCount: controller.childLetters.value.childLetters
                        ?.childLetterDetail.length ??
                    0,
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                padding: EdgeInsets.zero,
              );
            }))
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
      ),
      body: body(),
    );
  }
}
