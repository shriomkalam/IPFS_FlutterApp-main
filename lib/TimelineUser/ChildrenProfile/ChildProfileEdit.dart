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
import 'package:jiffy/jiffy.dart';
import 'package:network_to_file_image/network_to_file_image.dart';

import '../../Auth/Login/SignUp/ResponseModal/SocialSignupModal.dart';
import '../../Constant/ConstantDetail.dart';
import '../../Constant/LoaderClass.dart';
import '../../Constant/flutter_datetime_picker/flutter_datetime_picker.dart';
import '../../Constant/flutter_datetime_picker/src/i18n_model.dart';
import '../../StateManagement/MyController.dart';
import 'RequestModal/updateUserProfile.dart';

class ChildProfileEdit extends StatefulWidget {
  ChildProfileEdit({Key? key}) : super(key: key);

  @override
  State<ChildProfileEdit> createState() => _ChildProfileEditState();
}

class _ChildProfileEditState extends State<ChildProfileEdit> {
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
      setState(() {
        userProfile = File(files.path);
      });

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
      setState(() {
        userProfile = File(files.path);
      });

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
                  onTap: (() {}),
                  minVerticalPadding: 0,
                  visualDensity: VisualDensity.comfortable,
                  minLeadingWidth: 10,
                  horizontalTitleGap: 20,
                  leading: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        Get.defaultDialog(
                            // barrierDismissible: false,
                            radius: 10,
                            contentPadding: EdgeInsets.all(0),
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
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ListTile(
                                    onTap: (() {
                                      Get.back();
                                      getImageCamera();
                                      //  ApiRepository()
                                      //       .getUserProfile()
                                      //       .then((value) => log(value.toString()));
                                    }),
                                    minVerticalPadding: 0,
                                    visualDensity: VisualDensity.comfortable,
                                    minLeadingWidth: 10,
                                    horizontalTitleGap: 20,
                                    leading: Icon(
                                      Icons.camera,
                                      color: Color(0xFF33568F),
                                    ),
                                    title: Text(
                                      "Camera",
                                      style: const TextStyle(
                                        color: Color(0xFF33568F),
                                        fontFamily: "Montserrat",
                                        letterSpacing: 0.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  ListTile(
                                    onTap: (() {
                                      Get.back();
                                      getImageGallery();
                                      //  ApiRepository()
                                      //       .getUserProfile()
                                      //       .then((value) => log(value.toString()));
                                    }),
                                    minVerticalPadding: 0,
                                    visualDensity: VisualDensity.comfortable,
                                    minLeadingWidth: 10,
                                    horizontalTitleGap: 20,
                                    leading: Icon(
                                      Icons.photo_library_outlined,
                                      color: Color(0xFF33568F),
                                    ),
                                    title: Text(
                                      "Gallery",
                                      style: const TextStyle(
                                        color: Color(0xFF33568F),
                                        fontFamily: "Montserrat",
                                        letterSpacing: 0.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ));
                      },
                      icon: Obx(() {
                        return CircleAvatar(
                          radius: 25,
                          backgroundColor: Colors.white,
                          backgroundImage: (userProfile != null)
                              ? NetworkToFileImage(
                                  file:
                                      File(userProfile?.path.toString() ?? ''))
                              : NetworkToFileImage(
                                  url: controller.userchildProfileDetail.value
                                      .childProfileDetail?.childProfile.icon
                                      .toString()),
                        );
                      }))),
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
                          textInputAction: TextInputAction.done,
                          autofocus: false,
                          //  focusNode: FocusNode(canRequestFocus: false),
                          keyboardType: TextInputType.text,
                          maxLength: 40,
                          inputFormatters: [
                            // FilteringTextInputFormatter.allow(
                            //     RegExp("[A-Za-z ]")),
                            FilteringTextInputFormatter.deny(RegExp(
                                "[#₹_@&-+()/?!;:'''*~`|•π÷×¶∆}{=°^¢¥€%©®™]"))
                          ],
                          controller: firstName,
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
                      textInputAction: TextInputAction.done,
                      keyboardType: TextInputType.datetime,
                      readOnly: true,
                      inputFormatters: [
                        FilteringTextInputFormatter.deny(
                            RegExp("[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]"))
                      ],
                      controller: dobselectDate,
                      style: const TextStyle(
                        fontSize: 18,
                      ),
                      enableInteractiveSelection: true,
                      decoration: InputDecoration(
                          suffixIconConstraints:
                              BoxConstraints(minHeight: 22, minWidth: 30),
                          suffixIcon: GestureDetector(
                            onTap: () async {
                              controller.updatedateSelected(false);
                              String year = "", month = "", day = "";

                              controller.updateisChildOldest("");
                              dobselectDate.clear();
                              DatePicker.showDatePicker(context,
                                  showTitleActions: true,
                                  minTime: DateTime(1970, 1, 1),
                                  maxTime: DateTime.now(), onChanged: (date) {
                                final birthDaydate = Jiffy(
                                        "${date.year}-${date.month}-${date.day}")
                                    .fromNow();

                                if (birthDaydate.contains("year") ||
                                    birthDaydate.contains("years")) {
                                  if (birthDaydate.split("").first == "a") {
                                    year = "1";
                                  } else {
                                    year =
                                        "${birthDaydate.split("")[0]}${birthDaydate.split("")[1]}";
                                  }
                                } else if (birthDaydate.contains("month") ||
                                    birthDaydate.contains("months")) {
                                  if (birthDaydate.split("").first == "a") {
                                    month = "1";
                                  } else {
                                    month =
                                        "${birthDaydate.split("")[0]}${birthDaydate.split("")[1]}";
                                  }
                                } else if (birthDaydate.contains("day") ||
                                    birthDaydate.contains("days")) {
                                  if (birthDaydate.split("").first == "a") {
                                    day = "1";
                                  } else {
                                    day =
                                        "${birthDaydate.split("")[0]}${birthDaydate.split("")[1]}";
                                  }
                                } else {
                                  year = "";
                                  month = "";
                                  day = "";
                                }

                                controller.updateisChildOldest(
                                    "${year.toString().isNotEmpty ? '${year.toString()}Y' : ''} ${(DateTime.now().month - date.month).isNegative ? "" : (DateTime.now().month - date.month) == 0 ? '' : '${(DateTime.now().month - date.month)}M'} ${(DateTime.now().day - date.day).isNegative ? "" : (DateTime.now().day - date.day) == 0 ? '' : '${(DateTime.now().day - date.day)}Ds'} ");

                                print(controller
                                    .isChildOldest.value.isChildOldest
                                    ?.trim()
                                    .isEmpty);
                              }, onConfirm: (date) {
                                dobselectDate.text =
                                    "${date.year}-${date.month}-${date.day}";
                                controller.updatedateSelected(true);
                              }, onCancel: () {
                                dobselectDate.text =
                                    "${controller.userchildProfileDetail.value.childProfileDetail?.childProfile.dob}";
                                controller.updatedateSelected(false);
                              },
                                  currentTime: DateTime.now(),
                                  locale: LocaleType.en);
                              print("object");
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 5),
                              child: const Image(
                                height: 10,
                                image: AssetImage("assets/images/calendar.png"),
                              ),
                            ),
                          ),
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
                  Obx(() {
                    return Visibility(
                      visible: controller.userchildProfileDetail.value
                                  .childProfileDetail?.childProfile.type
                                  .toString() ==
                              "child"
                          ? true
                          : false,
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 5),
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        width: Get.width * 0.9,
                        // color: Colors.deepOrange,
                        decoration: BoxDecoration(
                            //color: Colors.red,
                            border: Border.all(width: 0.2),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(5))),

                        child: DropdownButton<String>(
                          hint: Obx(() {
                            return Text(controller
                                .selectGender.value.selectGender
                                .toString());
                          }),
                          underline: const DropdownButtonHideUnderline(
                              child: Text("")),
                          //alignment: Alignment.bottomCenter, Male Female Unknown
                          isExpanded: true,
                          items: <String>['Boy', 'Girl', 'Unknown']
                              .map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          onChanged: (gender) {
                            controller.updateselectGender(gender.toString());
                          },
                        ),
                      ),
                    );
                  }),
                  Obx(() {
                    return Visibility(
                      visible: controller.userchildProfileDetail.value
                                  .childProfileDetail?.childProfile.type
                                  .toString() ==
                              "pet"
                          ? true
                          : false,
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 5),
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        width: Get.width * 0.9,
                        // color: Colors.deepOrange,
                        decoration: BoxDecoration(
                            //color: Colors.red,
                            border: Border.all(width: 0.2),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(5))),

                        child: DropdownButton<String>(
                          hint: Obx(() {
                            return Text(controller
                                .selectGender.value.selectGender
                                .toString());
                          }),
                          underline: const DropdownButtonHideUnderline(
                              child: Text("")),
                          //alignment: Alignment.bottomCenter, Male Female Unknown
                          isExpanded: true,
                          items: <String>['Male', 'Female', 'Unknown']
                              .map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          onChanged: (gender) {
                            controller.updateselectGender(gender.toString());
                          },
                        ),
                      ),
                    );
                  })
                ],
              ),
            ),
            Expanded(child: Container()),
            MaterialButton(
              visualDensity: VisualDensity.comfortable,
              minWidth: Get.width * 0.7,
              hoverElevation: 0,
              hoverColor: Colors.grey.shade100,
              padding: EdgeInsets.zero,
              shape: OutlineInputBorder(
                  borderSide: const BorderSide(color: Color(0xFF8AB6FF)),
                  borderRadius: BorderRadius.circular(20)),
              splashColor: Colors.grey.shade300,
              onPressed: (() {
                // print("object");
                // Get.toNamed("/Login");
                if (controller.dateSelected.value.dateSelected == false) {
                  print(
                      "date :${dobselectDate.text.toString().replaceAll(" ", ",").split(",")}");
                  String? year, month, day;
                  //['jan','feb','mar','april','may','jun','july','aug','sep','oct','nov','dec']
                  switch (dobselectDate.text
                      .toString()
                      .replaceAll(" ", ",")
                      .split(",")[0]
                      .trim()) {
                    case "Jan":
                      day = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")[1];
                      month = "1";
                      year = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")
                          .last;
                      break;
                    case "Feb":
                      day = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")[1];
                      month = "2";
                      year = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")
                          .last;
                      break;
                    case "Mar":
                      day = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")[1];
                      month = "3";
                      year = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")
                          .last;
                      break;
                    case "Apr":
                      day = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")[1];
                      month = "4";
                      year = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")
                          .last;
                      break;
                    case "May":
                      day = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")[1];
                      month = "5";
                      year = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")
                          .last;
                      break;
                    case "Jun":
                      day = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")[1];
                      month = "6";
                      year = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")
                          .last;
                      break;
                    case "July":
                      day = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")[1];
                      month = "7";
                      year = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")
                          .last;
                      break;
                    case "Aug":
                      day = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")[1];
                      month = "8";
                      year = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")
                          .last;

                      break;
                    case "Sep":
                      day = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")[1];
                      month = "9";
                      year = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")
                          .last;
                      break;
                    case "Oct":
                      day = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")[1];
                      month = "10";
                      year = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")
                          .last;
                      break;
                    case "Nov":
                      day = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")[1];
                      month = "11";
                      year = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")
                          .last;
                      break;
                    case "Dec":
                      day = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")[1];
                      month = "12";
                      year = dobselectDate.text
                          .toString()
                          .replaceAll(" ", ",")
                          .split(",")
                          .last;
                      break;

                    default:
                  }
                  print(" date ${day}-${month}-${year}");
                  dobselectDate.text = "${year}-${month}-${day}";
                }
                validation(loader);
              }),
              child: Container(
                  height: Get.height * 0.06,
                  width: Get.width * 0.7,
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(20)),
                  alignment: Alignment.center,
                  child: const Text("Update Profile",
                      style: TextStyle(
                          color: Color(0xFF8AB6FF),
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1,
                          fontSize: 18))),
            ),
            SizedBox(
              height: 50,
            )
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
        title: const Text("Edit Profile",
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

  Widget _buildDropdownItem(Country country) => Container(
        child: Text("+${country.phoneCode}(${country.isoCode})"),
      );
}
