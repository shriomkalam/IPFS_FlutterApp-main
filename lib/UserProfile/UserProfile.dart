import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sim_country_code/flutter_sim_country_code.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/Api_Repository/ApiRepository.dart';
import 'package:ipfs_family_album/UserProfile/ProfileMenu/Menu.dart';

import '../Api_Repository/Testing.dart';
import '../Constant/ConstantDetail.dart';
import '../Constant/LoaderClass.dart';
import '../StateManagement/MyController.dart';
import '../TimelineUser/AddAlbum/UserChildsWithPet.dart';
import '../TimelineUser/UserChildrens/UserChildrens.dart';
import 'Followers/FollowersRequest.dart';

class USerProfile extends StatelessWidget {
  USerProfile({Key? key}) : super(key: key);
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  MyController controller = Get.put(MyController());
  OverlayEntry? loader;
  void getAllChildrens(var loader) {
    // controller.userChildsBaby.value.userChildsBaby?.clear();
    // controller.userPetsBaby.value.userPetsBaby?.clear();
    //controller.userpetWithChilds.value.petWithChilds?.clear();
    controller.updateuserChildrensDelete();
    ApiRepository().getUserChilds().then((value) {
      Loader.hideLoader(loader);
      if (value != null) {
        log("child respoonse  : -${value.toString()}");
        var jsonData = jsonDecode(value);
        // log(jsonData.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            // UserChildrensWithPet userChildrensWithPet =
            //     UserChildrensWithPet.fromJson(jsonData);
            UserChildrens userchildrens = UserChildrens.fromJson(jsonData);

            // controller.updateuserChildsBaby(userchildrens.data);
            // controller
            //     .updateuserpetWithChilds(userChildrensWithPet.petWithChilds);
            controller.updateuserChildrens(userchildrens.data);
            Get.toNamed("/AllAlbumsChildrens");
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

  void getFollowersRequest(var loader) {
    // controller.userChildsBaby.value.userChildsBaby?.clear();
    // controller.userPetsBaby.value.userPetsBaby?.clear();
    //controller.userpetWithChilds.value.petWithChilds?.clear();
    controller.updatefollowerRequest(null);
    ApiRepository().getFollowersRequest().then((value) {
      Loader.hideLoader(loader);
      if (value != null) {
        log("child respoonse  : -${value.toString()}");
        var jsonData = jsonDecode(value);

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            // UserChildrensWithPet userChildrensWithPet =
            //     UserChildrensWithPet.fromJson(jsonData);
            FollowerRequest followerRequests =
                FollowerRequest.fromJson(jsonData);

            // controller.updateuserChildsBaby(userchildrens.data);
            // controller
            //     .updateuserpetWithChilds(userChildrensWithPet.petWithChilds);
            controller.updatefollowerRequest(followerRequests);
            Get.toNamed("/Followers");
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
        // color: Colors.red,
        height: height,
        width: width,
        child: Column(
          children: [
            Expanded(
              child: Container(
                //  color: Colors.blue,
                alignment: Alignment.center,
                child: ListTile(
                    onTap: (() {
                      //  ApiRepository()
                      //       .getUserProfile()
                      //       .then((value) => log(value.toString()));
                    }),
                    minVerticalPadding: 0,
                    visualDensity: VisualDensity.comfortable,
                    minLeadingWidth: 10,
                    horizontalTitleGap: 20,
                    leading: Stack(
                      children: [
                        IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {
                              Get.toNamed("/USerProfileDetailShow");
                            },
                            icon: Obx(() {
                              return CircleAvatar(
                                radius: 25,
                                backgroundColor: Colors.white,
                                backgroundImage: NetworkImage(
                                    controller
                                            .userProfileRespons
                                            .value
                                            .userProfileRespons
                                            ?.userProfileDetail
                                            .profilePic
                                            .toString() ??
                                        '',
                                    scale: 1.0),
                              );
                            })),
                        Positioned(
                            bottom: -0.5,
                            left: 35,
                            child: Obx(() {
                              return controller
                                          .userProfileRespons
                                          .value
                                          .userProfileRespons
                                          ?.userProfileDetail
                                          .typeOfLogin ==
                                      "google"
                                  ? Image(
                                      image: AssetImage(
                                          "assets/images/Google.png"),
                                      height: 15,
                                    )
                                  : controller
                                              .userProfileRespons
                                              .value
                                              .userProfileRespons
                                              ?.userProfileDetail
                                              .typeOfLogin ==
                                          "facebook"
                                      ? Image(
                                          image: AssetImage(
                                              "assets/images/fb.png"),
                                          height: 15,
                                        )
                                      : controller
                                                  .userProfileRespons
                                                  .value
                                                  .userProfileRespons
                                                  ?.userProfileDetail
                                                  .typeOfLogin ==
                                              "twitter"
                                          ? Image(
                                              image: AssetImage(
                                                  "assets/images/Twitter.png"),
                                              height: 15,
                                            )
                                          : controller
                                                      .userProfileRespons
                                                      .value
                                                      .userProfileRespons
                                                      ?.userProfileDetail
                                                      .typeOfLogin ==
                                                  "instagram"
                                              ? Image(
                                                  image: AssetImage(
                                                      "assets/images/Instagram.png"),
                                                  height: 15,
                                                )
                                              : Text('');
                            }))
                      ],
                    ),
                    // leading: IconButton(
                    //     padding: EdgeInsets.zero,
                    //     onPressed: () {
                    //       Get.toNamed("/USerProfileDetailShow");
                    //     },
                    //     icon: Obx(() {
                    //       return CircleAvatar(
                    //         radius: 25,
                    //         backgroundColor: Colors.white,
                    //         backgroundImage: NetworkImage(
                    //             controller
                    //                     .userProfileRespons
                    //                     .value
                    //                     .userProfileRespons
                    //                     ?.userProfileDetail
                    //                     .profilePic
                    //                     .toString() ??
                    //                 '',
                    //             scale: 1.0),
                    //       );
                    //     })),
                    subtitle: Obx(() {
                      return Text(
                        controller.userProfileRespons.value.userProfileRespons
                                    ?.userProfileDetail.email ==
                                null
                            ? ''
                            : controller.userProfileRespons.value
                                    .userProfileRespons?.userProfileDetail.email
                                    .toString() ??
                                '',
                        maxLines: 1,
                        style: const TextStyle(
                          color: Color(0xFF818181),
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    }), //
                    trailing: TextButton(
                      onPressed: () {
                        Get.toNamed("/USerProfileEdit");
                      },
                      child: Text(
                        "Edit",
                        //"${(Shared.pref?.getString("firstName") == "null") ? "Unamed" : "${Shared.pref?.getString("firstName")}"} ${Shared.pref?.getString("lastName") == "null" ? " " : "${Shared.pref?.getString("lastName")}"}",
                        style: const TextStyle(
                          color: Color(0xFF33568F),
                          fontFamily: "Montserrat",
                          letterSpacing: 0.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    title: Obx(() {
                      return Text(
                        "${controller.userProfileRespons.value.userProfileRespons?.userProfileDetail.firstName == null ? '' : controller.userProfileRespons.value.userProfileRespons?.userProfileDetail.firstName} ${controller.userProfileRespons.value.userProfileRespons?.userProfileDetail.lastName == null ? '' : controller.userProfileRespons.value.userProfileRespons?.userProfileDetail.lastName}",
                        style: const TextStyle(
                          color: Color(0xFF33568F),
                          fontFamily: "Montserrat",
                          letterSpacing: 0.5,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    })),
              ),
            ),
            Expanded(
              flex: 6,
              child: Container(
                //   color: Colors.red,
                alignment: Alignment.center,
                child: ListView.separated(
                    padding: const EdgeInsets.all(0),
                    itemBuilder: (cnt, index) {
                      return ListTile(
                        onTap: (() {
                          //All albums
                          if (ProfileMenus[index].title.toString() ==
                              "Logout") {
                            Get.defaultDialog(
                                barrierDismissible: false,
                                radius: 10,
                                contentPadding: EdgeInsets.all(0),
                                actions: [
                                  Container(
                                    margin: EdgeInsets.all(5),
                                    //color: Colors.green,
                                    // height: constraints
                                    //         .maxHeight *
                                    //     0.05,
                                    // width: constraints
                                    //         .maxWidth *
                                    //     0.9,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        FlatButton(
                                            onPressed: () async {
                                              String? countryCode;
                                              // Shared.pref?.clear();
                                              try {
                                                countryCode =
                                                    await FlutterSimCountryCode
                                                        .simCountryCode;
                                              } on PlatformException {
                                                countryCode = Get
                                                    .deviceLocale?.countryCode
                                                    .toString();
                                              }
                                              var child =
                                                  Shared.pref?.getBool("Child");
                                              // var countryCode = Shared.pref
                                              //     ?.getString("countryCode")
                                              //     .toString();
                                              var pr = Shared.pref
                                                  ?.getString("profilePic");
                                              print(child);
                                              print(countryCode);
                                              var deviceToken =
                                                  "${Shared.pref?.getString("DeviceToken")}";
                                              var userProfile = Shared.pref
                                                  ?.getBool("userProfile");

                                              print(
                                                  "userProfile ${userProfile}");
                                              var randomImage = Shared.pref
                                                  ?.getString("randomImage");
                                              Shared.pref?.clear();
                                              Shared.pref?.setBool(
                                                  "Child", child ?? true);
                                              Shared.pref?.setBool(
                                                  "userProfile", userProfile!);

                                              Shared.pref?.setString(
                                                  "randomImage",
                                                  randomImage.toString());

                                              Shared.pref?.setString(
                                                  "profilePic", pr.toString());
                                              Shared.pref?.setString(
                                                  "DeviceToken",
                                                  deviceToken.toString());
                                              Get.offAllNamed("/Login");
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

                                              // deleteCustumerAddress(cusutmerAddresses
                                              //     .result[
                                              //         index]
                                              //     .id);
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Container(
                                        // color:
                                        // Colors.pink,
                                        // width: constraints
                                        //         .maxWidth *
                                        //     0.7,
                                        child: FittedBox(
                                          child: Text(
                                            "Are you sure want to Logout?",
                                            style: TextStyle(
                                                color: Color(0xFF6790D3),
                                                fontFamily: "Montserrat",
                                                fontWeight: FontWeight.w600,
                                                letterSpacing: 1,
                                                fontSize: 18),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ));

                            print(ProfileMenus[index].title.toString());
                          } else if (ProfileMenus[index].title.toString() ==
                              "All albums") {
                            Overlay.of(context)!.insert(loader!);
                            getAllChildrens(loader);
                            //Get.toNamed("/AllAlbumsChildrens");

                            // controller.userChildrens.value.userChildrens!
                            //     .forEach((element) {
                            //       print(element.)
                            //     });
                          } else if (ProfileMenus[index].title.toString() ==
                              "Followers") {
                            Overlay.of(context)!.insert(loader!);
                            getFollowersRequest(loader);
                          } else if (ProfileMenus[index].title.toString() ==
                              "Help & Feedback") {
                            Get.toNamed("/HelpDesk1");
                          } else {
                            print(ProfileMenus[index].title.toString());
                          }
                        }),
                        visualDensity: VisualDensity.comfortable,
                        minLeadingWidth: 10,
                        horizontalTitleGap: 20,
                        leading: Image(
                            height: 30,
                            width: 20,
                            image: AssetImage(ProfileMenus[index].imagePath!)),
                        title: Text(
                          "${ProfileMenus[index].title.toString()}",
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
                      );
                    },
                    separatorBuilder: (cnt, index) {
                      return const Divider(
                        color: Color(0xFFDCDCDC),
                        height: 2,
                        thickness: 0.2,
                      );
                    },
                    itemCount: ProfileMenus.length),
              ),
            ),
            // Container(
            //   color: Colors.amber,
            //   alignment: Alignment.center,
            //   child: MaterialButton(
            //     visualDensity: VisualDensity.comfortable,
            //     minWidth: Get.width * 0.7,
            //     hoverElevation: 0,
            //     hoverColor: Colors.grey.shade100,
            //     padding: EdgeInsets.zero,
            //     shape: OutlineInputBorder(
            //         borderSide: BorderSide.none,
            //         borderRadius: BorderRadius.circular(13)),
            //     splashColor: Colors.grey.shade100,
            //     onPressed: (() {
            //       //validation();
            //       // Get.toNamed("/HomePage");

            //       Get.defaultDialog(
            //           barrierDismissible: false,
            //           radius: 10,
            //           contentPadding: EdgeInsets.all(0),
            //           actions: [
            //             Container(
            //               margin: EdgeInsets.all(5),
            //               //color: Colors.green,
            //               // height: constraints
            //               //         .maxHeight *
            //               //     0.05,
            //               // width: constraints
            //               //         .maxWidth *
            //               //     0.9,
            //               child: Row(
            //                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //                 children: [
            //                   FlatButton(
            //                       onPressed: () {
            //                         Shared.pref?.clear();
            //                         var child = Shared.pref?.getBool("Child");
            //                         Shared.pref?.clear();
            //                         Shared.pref
            //                             ?.setBool("Child", child ?? true);
            //                         Get.offAllNamed("/Login");
            //                       },
            //                       child: Text(
            //                         "YES",
            //                         style: TextStyle(
            //                             color: Color(0xFF818181),
            //                             fontFamily: "Montserrat",
            //                             fontWeight: FontWeight.w600,
            //                             letterSpacing: 1,
            //                             fontSize: 18),
            //                       )),
            //                   FlatButton(
            //                       onPressed: () {
            //                         Get.back();

            //                         // deleteCustumerAddress(cusutmerAddresses
            //                         //     .result[
            //                         //         index]
            //                         //     .id);
            //                       },
            //                       child: Text(
            //                         "NO",
            //                         style: TextStyle(
            //                             color: Color(0xFF818181),
            //                             fontFamily: "Montserrat",
            //                             fontWeight: FontWeight.w600,
            //                             letterSpacing: 1,
            //                             fontSize: 18),
            //                       ))
            //                 ],
            //               ),
            //             )
            //           ],
            //           titlePadding: EdgeInsets.all(0),
            //           title: "",
            //           content: Container(
            //             //color: Colors.yellow,
            //             // height: constraints
            //             //         .maxHeight *
            //             //     0.15,
            //             // width: constraints
            //             //         .maxWidth *
            //             //     0.9,
            //             child: Column(
            //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //               children: [
            //                 Container(
            //                   // color:
            //                   // Colors.pink,
            //                   // width: constraints
            //                   //         .maxWidth *
            //                   //     0.7,
            //                   child: FittedBox(
            //                     child: Text(
            //                       "Are you sure want to Logout?",
            //                       style: TextStyle(
            //                           color: Color(0xFF6790D3),
            //                           fontFamily: "Montserrat",
            //                           fontWeight: FontWeight.w600,
            //                           letterSpacing: 1,
            //                           fontSize: 18),
            //                     ),
            //                   ),
            //                 )
            //               ],
            //             ),
            //           ));

            //       //Get.offAllNamed("/Login");
            //     }),
            //     child: Container(
            //         height: Get.height * 0.06,
            //         width: Get.width * 0.7,
            //         decoration: BoxDecoration(
            //             gradient: const LinearGradient(colors: [
            //               Color(0xFFBDB2FF),
            //               Color(0xFF8AB6FF),
            //             ]),
            //             boxShadow: const [
            //               BoxShadow(blurRadius: 0.5, color: Color(0xFFA0C4FF))
            //             ],
            //             borderRadius: BorderRadius.circular(20)),
            //         alignment: Alignment.center,
            //         child: const Text("Logout",
            //             style: TextStyle(
            //                 color: Colors.white,
            //                 fontFamily: "Montserrat",
            //                 fontWeight: FontWeight.w600,
            //                 letterSpacing: 1,
            //                 fontSize: 18))),
            //   ),
            // )
          ],
        ),
      );
    }

    return WillPopScope(
      onWillPop: () => Constant.applicationExit(),
      child: Scaffold(
          key: _key,
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            toolbarHeight: 40,
            bottomOpacity: 0,
            automaticallyImplyLeading: true,
            centerTitle: true,
            actions: [
              IconButton(
                splashRadius: 22,
                constraints: const BoxConstraints(maxWidth: 40),
                onPressed: () {},
                alignment: Alignment.centerLeft,
                visualDensity: VisualDensity.comfortable,
                icon:
                    Image(image: AssetImage("assets/images/Notification.png")),
              ),
            ],
            title: const Text("Profile",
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
          bottomNavigationBar: bottomAppBar(2)),
    );
  }
}
