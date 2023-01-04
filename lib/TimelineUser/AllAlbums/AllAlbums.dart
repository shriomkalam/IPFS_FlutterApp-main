import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sim_country_code/flutter_sim_country_code.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/Api_Repository/ApiRepository.dart';
import 'package:ipfs_family_album/UserProfile/ProfileMenu/Menu.dart';

import '../../Constant/ConstantDetail.dart';
import '../../Constant/LoaderClass.dart';
import '../../StateManagement/MyController.dart';
import '../ChildrenProfile/ChildProfileDetail.dart';

//
class AllAlbumsChildrens extends StatelessWidget {
  AllAlbumsChildrens({Key? key}) : super(key: key);
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  OverlayEntry? loader;
  MyController controller = Get.put(MyController());
  void getChildProfile(var childId, var childType, var loader) {
    controller.updateuserchildProfileDetail(null);

    ApiRepository().getChildProfile(childId, childType).then((value) {
      Loader.hideLoader(loader);
      if (value != null) {
        var jsonData = jsonDecode(value);
        log(jsonData.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            ChildProfileDetail childProfileDetail =
                ChildProfileDetail.fromJson(jsonData);
            controller.updateuserchildProfileDetail(childProfileDetail);
            Get.toNamed("/ChildAndPetsProfile",
                parameters: {"childType": childType});
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
    // .then((value) {
    //   ApiRepository().getuserPetsBaby().then((value) {
    //     Loader.hideLoader(loader);
    //     if (value != null) {
    //       var jsonData = jsonDecode(value);
    //       log(jsonData.toString());
    //       if (jsonData['message'].toString() == "Unauthenticated.") {
    //         Get.offAllNamed("/Login");
    //       } else {
    //         if (jsonData['status'] == 200 && jsonData['success'] == true) {
    //           UserChildrens userchildrens = UserChildrens.fromJson(jsonData);

    //           controller.updateuserPetsBaby(userchildrens.data);
    //           Get.toNamed("/AllAlbumsChildrens");
    //         } else {
    //           // Constant.showSnackbar(msg: jsonData['message']);

    //         }
    //       }
    //     } else {
    //       Constant.showSnackbar(msg: "No Internet connection");
    //     }
    //   });
    // });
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
            ListTile(
              onTap: (() {}),
              minVerticalPadding: 0,
              visualDensity: VisualDensity.comfortable,
              minLeadingWidth: 10,
              horizontalTitleGap: 10,
              title: const Text(
                "Your Childrens",
                style: TextStyle(
                  color: Color(0xFF6790D3),
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Obx(() {
              return Expanded(
                child: ListView.separated(
                    padding: const EdgeInsets.all(0),
                    itemBuilder: (cnt, index) {
                      return ListTile(
                          onTap: (() {
                            Overlay.of(context)!.insert(loader!);
                            getChildProfile(
                                controller.userChildrens.value
                                    .userChildrens?[index].id,
                                controller.userChildrens.value
                                    .userChildrens?[index].type
                                    .toLowerCase(),
                                loader);

//                            Get.toNamed("/ChildAndPetsProfile");
                          }),
                          minVerticalPadding: 10,
                          visualDensity: VisualDensity.comfortable,
                          minLeadingWidth: 10,
                          horizontalTitleGap: 10,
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
                                left: 19,
                                child: Visibility(
                                  visible: controller.userChildrens.value
                                          .userChildrens?[index].isPremium !=
                                      'free',
                                  child: Image(
                                    image:
                                        AssetImage("assets/images/premium.png"),
                                    height: 20,
                                  ),
                                ),
                              )
                            ],
                          ),
                          title: Text(
                            controller.userChildrens.value.userChildrens?[index]
                                    .name
                                    .toString() ??
                                ".....",
                            maxLines: 1,
                            style: const TextStyle(
                              color: Color(0xFF818181),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "View Profile",
                                maxLines: 1,
                                style: const TextStyle(
                                  color: Color(0xFF818181),
                                  fontFamily: "Montserrat",
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              controller.userChildrens.value
                                          .userChildrens?[index].isExpire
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
                                  : Text("")
                            ],
                          ),
                          subtitle: Text(
                            "${controller.userChildrens.value.userChildrens?[index].type.capitalizeFirst.toString()}",
                            style: TextStyle(
                              color: Color(0xFF6790D3),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                            ),
                          ));
                    },
                    separatorBuilder: (cnt, index) {
                      return const Divider(
                        color: Color(0xFFDCDCDC),
                        height: 5, //1507009
                        thickness: 0.5,
                      );
                    },
                    itemCount:
                        controller.userChildrens.value.userChildrens?.length ??
                            0),
              );
            }),
            // SizedBox(
            //   height: 10,
            // )
          ],
        ),
      );
    }

    return Scaffold(
        key: _key,
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          toolbarHeight: 40,
          bottomOpacity: 0,
          automaticallyImplyLeading: true,
          centerTitle: true,
          iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
          title: const Text("All Albums",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF6790D3),
                fontFamily: "Montserrat",
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              )),
        ),
        resizeToAvoidBottomInset: false,
        body: body());
  }
}
