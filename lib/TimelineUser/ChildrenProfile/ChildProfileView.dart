import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter_sim_country_code/flutter_sim_country_code.dart';
import 'package:image_picker/image_picker.dart';
import 'package:country_pickers/countries.dart';
import 'package:country_pickers/country.dart';
import 'package:country_pickers/country_picker_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/Api_Repository/ApiRepository.dart';
import 'package:ipfs_family_album/UserProfile/EditProfile/RequestModal/updateUserProfile.dart';

import '../../Auth/Login/SignUp/ResponseModal/SocialSignupModal.dart';
import '../../Constant/ConstantDetail.dart';
import '../../Constant/LoaderClass.dart';
import '../../StateManagement/MyController.dart';
import 'RequestModal/updateUserProfile.dart';

class ChildProfileView extends StatefulWidget {
  ChildProfileView({Key? key}) : super(key: key);

  @override
  State<ChildProfileView> createState() => _ChildProfileViewState();
}

class _ChildProfileViewState extends State<ChildProfileView> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  MyController controller = Get.put(MyController());
  TextEditingController firstName = TextEditingController();
//firstName lastName  dobselectDate  selectGender userCountryCode userContact
  //TextEditingController lastName = TextEditingController();

  //dobselectDate
  TextEditingController dobselectDate = TextEditingController();

  TextEditingController selectGender = TextEditingController();

  // TextEditingController userCountryCode = TextEditingController();
  // TextEditingController userContact = TextEditingController();

  // TextEditingController userContactPlaceholder = TextEditingController();

  OverlayEntry? loader;
  File? userProfile;
  final imagePicker = ImagePicker();

  @override
  void initState() {
    // TODO: implement initState  Male Female Unknown
    super.initState();
    controller.updatedateSelected(false);
    if (controller
            .userchildProfileDetail.value.childProfileDetail?.childProfile.type
            .toString() ==
        "pet") {
      if (controller.userchildProfileDetail.value.childProfileDetail
              ?.childProfile.gender
              .toString() ==
          "girl") {
        controller.updateselectGender("Female");
      } else if (controller.userchildProfileDetail.value.childProfileDetail
              ?.childProfile.gender
              .toString() ==
          "boy") {
        controller.updateselectGender("Male");
      } else {
        controller.updateselectGender("Unknown");
      }
    } else {
      if (controller.userchildProfileDetail.value.childProfileDetail
              ?.childProfile.gender
              .toString() ==
          "girl") {
        controller.updateselectGender("Girl");
      } else if (controller.userchildProfileDetail.value.childProfileDetail
              ?.childProfile.gender
              .toString() ==
          "boy") {
        controller.updateselectGender("Boy");
      } else {
        controller.updateselectGender("Unknown");
      }
    }

    dobselectDate.text =
        "${controller.userchildProfileDetail.value.childProfileDetail?.childProfile.dob}";

    // userContact.text =
    //     "${(Shared.pref?.getString("phoneNumber") == "null") ? "" : "${Shared.pref?.getString("phoneNumber")}"}";

    // userContactPlaceholder.text =
    //     "${(Shared.pref?.getString("phoneNumber") == "null") ? "Mobile No." : "${Shared.pref?.getString("phoneNumber")}"}";

    // userCountryCode.text =
    //     "${(Shared.pref?.getString("countryCode") == "null") ? "Not Available" : "${Shared.pref?.getString("countryCode")}"}";
    // print("my country ${Shared.pref?.getString("countryCode").toString()}");
    // if (Shared.pref?.getString("MobilecountryCode") != "null") {
    //   countryList.forEach((e) {
    //     if (e.phoneCode.toString() ==
    //         "${Shared.pref?.getString("MobilecountryCode").toString().replaceAll("+", "").trim()}") {
    //       controller.updateselectedCountryCode(e.isoCode);
    //       userCountryCode.text = e.phoneCode;

    //       print(userCountryCode.text.toString());
    //       print(e.isoCode.toString());
    //       print(e.iso3Code.toString());
    //       print(e.phoneCode.toString());
    //     }
    //   });
    // } else {
    //   print("-----${Get.deviceLocale?.countryCode.toString()}----");
    //   userCountryCode.text = "";
    //   controller
    //       .updateselectedCountryCode(Get.deviceLocale?.countryCode.toString());
    // }
  }

  Future getImageCamera() async {
    final files = await imagePicker.getImage(
        source: ImageSource.camera, imageQuality: 50);
    print("files ${files}");
    if (files == null) {
      //Get.back();
    } else if (files.toString().isNotEmpty) {
      userProfile = File(files.path);

      print(userProfile?.absolute.path.toString());
      // Get.back();
      Constant.showSnackbar(msg: "Image selected");
    }
  }

  Future getImageGallery() async {
    final files = await imagePicker.getImage(
        source: ImageSource.gallery, imageQuality: 50);
    print("files ${files}");
    if (files == null) {
      //Get.back();
    } else if (files.toString().isNotEmpty) {
      userProfile = File(files.path);

      print(userProfile?.absolute.path.toString());
      // Get.back();
      Constant.showSnackbar(msg: "Image selected");
    }
  }

  // Future getCountryCode() async {
  //   print(Shared.pref?.getString("MobilecountryCode").toString());
  //   String? countryCode;
  //   if ((Shared.pref?.getString("MobilecountryCode") != "null")) {
  //     countryCode = Shared.pref?.getString("MobilecountryCode");
  //     print("MobilecountryCode ${countryCode}");
  //     countryList.forEach((e) {
  //       // print("countryList ${e.iso3Code}");
  //       // print("countryList ${e.isoCode}");
  //       print("countryList ${e.phoneCode}");
  //       if ("+${e.phoneCode.toString()}" ==
  //           Shared.pref?.getString("MobilecountryCode").toString()) {
  //         countryCode = e.isoCode;
  //       }
  //     });
  //   } else {
  //     try {
  //       await FlutterSimCountryCode.simCountryCode.then((value) {
  //         countryCode = value;

  //         if (countryCode?.isEmpty == true) {
  //           countryCode = Get.deviceLocale?.countryCode.toString();
  //           print("locale ${countryCode}");
  //         }
  //       });
  //     } on PlatformException {
  //       countryCode = Get.deviceLocale?.countryCode.toString();
  //     }
  //   }

  //   print("countryCode ${countryCode}");
  //   return countryCode;
  // }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    loader = Loader.overlayEntry(context);
    void updateProfile(Object modal, var loader, var childId, var childtype) {
      print("modal $modal ");
      ApiRepository()
          .updateChildProfile(modal, childId, childtype)
          .then((value) {
        Loader.hideLoader(loader);
        if (value != null) {
          log(value.body.toString());
          var jsonData = jsonDecode(value.body);
          if (jsonData['message'].toString() == "Unauthenticated.") {
            Get.offAllNamed("/Login");
          } else {
            if (jsonData['status'] == 200 && jsonData['success'] == true) {
              Constant.showSnackbar(msg: jsonData['message']);
              print(jsonData.toString());
              Shared.pref
                  ?.setString("childId", "${jsonData['data']['childs_id']}");
              Shared.pref
                  ?.setString("childName", "${jsonData['data']['name']}");
              Shared.pref?.setString("type", "${jsonData['data']['type']}");
              Shared.pref?.setString("id", "${jsonData['data']['id']}");
              firstName.clear();
              //lastName.clear();
              dobselectDate.clear();

              selectGender.clear();
              // userCountryCode.clear();
              ///userContact.clear();
              Future.delayed(const Duration(milliseconds: 500))
                  .then((value) => Get.offAllNamed("/UserTimeline"));
            } else {
              Constant.showSnackbar(msg: jsonData['message']);
            }
          }
        } else {
          Constant.showSnackbar(msg: "No Internet connection");
        }
      });
    }

    void validation(var loader) {
      // print(firstName.text.toString());
      // print(lastName.text.toString());
      // print(dobselectDate.text.toString());
      // print(controller.selectGender.value.selectGender.toString());
      // print(userCountryCode.text.toString());

      if (firstName.text.isEmpty &&
          controller.userchildProfileDetail.value.childProfileDetail
                  ?.childProfile.name.isEmpty ==
              true) {
        Constant.showSnackbar(msg: "Please enter valid first name");
      } else if (dobselectDate.text.toString() == "D.O.B") {
        Constant.showSnackbar(msg: "Please Select D.O.B");
      } else if (controller.selectGender.value.selectGender.toString() ==
          "Select") {
        Constant.showSnackbar(msg: "Please Select gender");
      } else {
        Overlay.of(context)!.insert(loader!);

        updateProfile(
            UpdateChildProfile(
                    name: firstName.text.isEmpty
                        ? controller.userchildProfileDetail.value
                                .childProfileDetail?.childProfile.name ??
                            ""
                        : firstName.text.toString(),
                    dob: (dobselectDate.text.toString() == "D.O.B")
                        ? controller.userchildProfileDetail.value
                                .childProfileDetail?.childProfile.dob ??
                            ""
                        : dobselectDate.text.toString(),
                    //'Male', 'Female','Other'  Male Female Unknown
                    gender: (controller.selectGender.value.selectGender.toString() == "Male" ||
                            controller.selectGender.value.selectGender.toString() ==
                                "Boy")
                        ? "boy"
                        : (controller.selectGender.value.selectGender.toString() == "Female" ||
                                controller.selectGender.value.selectGender.toString() ==
                                    "Girl")
                            ? "girl"
                            : controller.selectGender.value.selectGender.toString() ==
                                    "Unknown"
                                ? "other"
                                : controller
                                        .userchildProfileDetail
                                        .value
                                        .childProfileDetail
                                        ?.childProfile
                                        .gender ??
                                    "",
                    profilePic: userProfile?.path.toString() ?? "")
                .toJson(),
            loader,
            controller.userchildProfileDetail.value.childProfileDetail?.childProfile.childsId,
            controller.userchildProfileDetail.value.childProfileDetail?.childProfile.type);
      }
    }

    Widget body() {
      return Container(
        // color: Colors.red,
        height: height,
        width: width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: 8),
              //  color: Colors.blue,
              alignment: Alignment.center,
              child: ListTile(
                  minVerticalPadding: 0,
                  visualDensity: VisualDensity.comfortable,
                  minLeadingWidth: 10,
                  horizontalTitleGap: 20,
                  leading: Obx(() {
                    return CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.white,
                      backgroundImage: NetworkImage(
                          "${controller.userchildProfileDetail.value.childProfileDetail?.childProfile.icon}"),
                    );
                  })),
            ),
            Container(
              //color: Colors.red,
              child: Column(
                children: [
                  Container(
                      width: Get.width * 0.9,
                      //     color: Colors.blueAccent,
                      margin: EdgeInsets.symmetric(vertical: 5),
                      alignment: Alignment.bottomLeft,
                      child: Obx(() {
                        return Text(
                          "${controller.userchildProfileDetail.value.childProfileDetail?.childProfile.type == 'child' ? 'Child Name' : 'Pet Name'}",
                          style: TextStyle(
                              color: Color(0xFF33568F),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                              fontSize: 14),
                        );
                      })),
                  Container(
                      width: Get.width * 0.9,
                      margin: EdgeInsets.symmetric(vertical: 5),
                      alignment: Alignment.bottomCenter,
                      // color: Colors.deepOrange,
                      child: Obx(() {
                        return TextField(
                          autofocus: false,
                          readOnly: true,
                          style: const TextStyle(
                            fontSize: 18,
                          ),
                          enableInteractiveSelection: true,
                          decoration: InputDecoration(
                              hintText:
                                  "${controller.userchildProfileDetail.value.childProfileDetail?.childProfile.name}",
                              isCollapsed: true,
                              counter: Offstage()),
                        );
                      })),
                  Container(
                    width: Get.width * 0.9,
                    //     color: Colors.blueAccent,  margin: EdgeInsets.symmetric(vertical: 5),
                    alignment: Alignment.bottomLeft,
                    margin: EdgeInsets.symmetric(vertical: 5),
                    child: const Text(
                      "Birthday",
                      style: TextStyle(
                          color: Color(0xFF33568F),
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                          fontSize: 14),
                    ),
                  ),
                  Container(
                    width: Get.width * 0.9,
                    alignment: Alignment.bottomCenter,
                    margin: EdgeInsets.symmetric(vertical: 5),
                    // color: Colors.deepOrange,
                    child: TextField(
                      readOnly: true,
                      style: const TextStyle(
                        fontSize: 18,
                      ),
                      enableInteractiveSelection: true,
                      decoration: InputDecoration(
                          suffixIconConstraints:
                              BoxConstraints(minHeight: 25, minWidth: 30),
                          hintText: dobselectDate.text,
                          // hintText:
                          //     "${(Shared.pref?.getString("dob") == "null") ? "Not Available" : "${Shared.pref?.getString("dob")}"}",

                          isCollapsed: true,
                          counter: Offstage()),
                    ),
                  ),
                  Container(
                    width: Get.width * 0.9,
                    //     color: Colors.blueAccent,
                    alignment: Alignment.bottomLeft,
                    margin: EdgeInsets.symmetric(vertical: 5),
                    child: const Text(
                      "Gender",
                      style: TextStyle(
                          color: Color(0xFF33568F),
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                          fontSize: 14),
                    ),
                  ),
                  Container(
                      margin: EdgeInsets.symmetric(vertical: 5),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 10),
                      width: Get.width * 0.9,
                      // color: Colors.deepOrange,
                      decoration: BoxDecoration(
                          //color: Colors.red,
                          border: Border.all(width: 0.2),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(5))),
//controller.userchildProfileDetail.value
                      //     .childProfileDetail?.childProfile.type
                      //     .toString() ==
                      // "child"
                      child: Obx(() {
                        return controller.userchildProfileDetail.value.childProfileDetail?.childProfile.type.toString() ==
                                "child"
                            ? Text(
                                controller
                                            .userchildProfileDetail
                                            .value
                                            .childProfileDetail
                                            ?.childProfile
                                            .gender
                                            .toString() ==
                                        "girl"
                                    ? "Girl"
                                    : controller
                                                .userchildProfileDetail
                                                .value
                                                .childProfileDetail
                                                ?.childProfile
                                                .gender
                                                .toString() ==
                                            "boy"
                                        ? "Boy"
                                        : "Unknown",
                                style: TextStyle(
                                    color: Color(0xFF818181),
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.5,
                                    fontSize: 14))
                            : Text(
                                controller
                                            .userchildProfileDetail
                                            .value
                                            .childProfileDetail
                                            ?.childProfile
                                            .gender
                                            .toString() ==
                                        "girl"
                                    ? "Female"
                                    : controller
                                                .userchildProfileDetail
                                                .value
                                                .childProfileDetail
                                                ?.childProfile
                                                .gender
                                                .toString() ==
                                            "boy"
                                        ? "Male"
                                        : "Unknown",
                                style: TextStyle(
                                    color: Color(0xFF818181),
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.5,
                                    fontSize: 14));
                      }))
                ],
              ),
            ),
            Expanded(child: Container()),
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
    );
  }
}
