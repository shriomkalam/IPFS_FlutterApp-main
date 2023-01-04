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
import 'package:network_to_file_image/network_to_file_image.dart';

import '../../Auth/Login/SignUp/ResponseModal/SocialSignupModal.dart';
import '../../Constant/ConstantDetail.dart';
import '../../Constant/LoaderClass.dart';
import '../../StateManagement/MyController.dart';

class USerProfileDetail extends StatefulWidget {
  USerProfileDetail({Key? key}) : super(key: key);

  @override
  State<USerProfileDetail> createState() => _USerProfileDetailState();
}

class _USerProfileDetailState extends State<USerProfileDetail> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  MyController controller = Get.put(MyController());
  TextEditingController firstName = TextEditingController();
//firstName lastName  dobselectDate  selectGender userCountryCode userContact
  //dobselectDate
  TextEditingController userEmailId = TextEditingController();

  TextEditingController userCountryCode = TextEditingController();
  TextEditingController userContact = TextEditingController();

  TextEditingController userContactPlaceholder = TextEditingController();

  OverlayEntry? loader;
  File? userProfile;
  final imagePicker = ImagePicker();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // userContact.text =
    //     "${(Shared.pref?.getString("phoneNumber") == "null") ? "" : "${Shared.pref?.getString("phoneNumber")}"}";

    userContactPlaceholder.text =
        "${(Shared.pref?.getString("phoneNumber") == "null") ? "Mobile No." : "${Shared.pref?.getString("phoneNumber")}"}";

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

  Future getCountryCode() async {
    print(Shared.pref?.getString("MobilecountryCode").toString());
    String? countryCode;
    if ((Shared.pref?.getString("MobilecountryCode") != "null")) {
      countryCode = Shared.pref?.getString("MobilecountryCode");
      print("MobilecountryCode ${countryCode}");
      countryList.forEach((e) {
        // print("countryList ${e.iso3Code}");
        // print("countryList ${e.isoCode}");
        print("countryList ${e.phoneCode}");
        if ("+${e.phoneCode.toString()}" ==
            Shared.pref?.getString("MobilecountryCode").toString()) {
          countryCode = e.isoCode;
        }
      });
    } else {
      try {
        await FlutterSimCountryCode.simCountryCode.then((value) {
          countryCode = value;

          if (countryCode?.isEmpty == true) {
            countryCode = Get.deviceLocale?.countryCode.toString();
            print("locale ${countryCode}");
          }
        });
      } on PlatformException {
        countryCode = Get.deviceLocale?.countryCode.toString();
      }
    }

    print("countryCode ${countryCode}");
    return countryCode;
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    loader = Loader.overlayEntry(context);
    void updateProfile(Object modal, var loader) {
      print("modal $modal ");
      ApiRepository().updateProfile(modal).then((value) {
        Loader.hideLoader(loader);
        if (value != null) {
          log(value.body.toString());
          var jsonData = jsonDecode(value.body);
          if (jsonData['message'].toString() == "Unauthenticated.") {
            Get.offAllNamed("/Login");
          } else {
            if (jsonData['status'] == 200 && jsonData['success'] == true) {
              Constant.showSnackbar(msg: jsonData['message']);
              Data socialSignUpResponse = Data.fromJson(jsonData['data']);
              print(socialSignUpResponse.firstName.toString());
              socialSignUpResponse.toSharedPreference();
              firstName.clear();

              userCountryCode.clear();
              userContact.clear();

              Shared.get().then((sharedPreference) {
                sharedPreference.setBool("userProfile", true);
                if (sharedPreference.getBool("Child") == true) {
                  Get.offAllNamed("/UserTimeline");
                } else {
                  Get.offAllNamed("/AddChild");
                }

                // sharedPreference.setBool("login", true);
                //important  //if baby not available so navigate to add baby else homepage.
                // ApiRepository().getUserChilds().then((value) {
                //   if (value != null) {
                //     var jsonDetails = jsonDecode(value);
                //     print(jsonDetails['data'].isEmpty);
                //     if (jsonDetails['message'].toString() ==
                //         "Unauthenticated.") {
                //       Get.offAllNamed("/Login");
                //     } else {
                //       if (jsonDetails['data'].isEmpty) {
                //         Shared.pref?.setBool("Child", false);
                //         Shared.pref?.setBool("userProfile", false);
                //         Get.offAllNamed("/AddChild");
                //       } else {
                //         Shared.pref?.setBool("userProfile", true);
                //         Shared.pref?.setBool("Child", true);
                //         Get.offAllNamed(
                //             "/UserTimeline"); // Get.offAllNamed("/HomePage")
                //       }
                //     }
                //   } else {
                //     Constant.showSnackbar(msg: "No Internet connection");
                //     Shared.get().then((sharedPreference) {
                //       sharedPreference.setBool("login", false);
                //       sharedPreference.setBool("userProfile", false);
                //     });
                //}
                // });
              });
              // Future.delayed(const Duration(milliseconds: 500))
              //     .then((value) => Get.offAllNamed("/UserTimeline"));
            } else {
              Shared.pref?.setBool("userProfile", false);
              Constant.showSnackbar(msg: jsonData['message']);
            }
          }
        } else {
          Shared.pref?.setBool("userProfile", false);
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

      print(userContact.text.toString());
      if (firstName.text.isEmpty &&
          Shared.pref?.getString("firstName").toString() == "null") {
        Constant.showSnackbar(msg: "Please enter valid first name");
      } else if (userEmailId.text.isEmpty &&
          Shared.pref?.getString("email").toString() == "null") {
        Constant.showSnackbar(msg: "Please enter valid email");
      } else if (userContactPlaceholder.text.toString() == "Mobile No.") {
        if (userContact.text.toString().isEmpty ||
            userContact.text.toString().length < 4) {
          Constant.showSnackbar(msg: "Please enter valid mobile number");
        } else {
          countryList.forEach((e) {
            if (e.isoCode.toString() == userCountryCode.text.toString()) {
              userCountryCode.text = "+${e.phoneCode}";
            }
          });

          Overlay.of(context)!.insert(loader!);

          updateProfile(
              UpdateUserProfile(
                      firstName: firstName.text.isEmpty
                          ? Shared.pref?.getString("firstName").toString() ?? ""
                          : firstName.text.toString(),

                      //'Male', 'Female','Other'
                      emailId: userEmailId.text.isEmpty
                          ? Shared.pref?.getString("email").toString() ?? ""
                          : userEmailId.text.toString(),
                      countryCode: "${userCountryCode.text.toString()}",
                      phoneNumber: userContact.text.isEmpty
                          ? Shared.pref?.getString("phoneNumber").toString() ??
                              ""
                          : userContact.text.toString(),
                      profilePic: userProfile?.path.toString() ?? "")
                  .toJson(),
              loader);
        }
      } else {
        countryList.forEach((e) {
          if (e.isoCode.toString() == userCountryCode.text.toString()) {
            userCountryCode.text = "+${e.phoneCode}";
          }
        });

        Overlay.of(context)!.insert(loader!);

        updateProfile(
            UpdateUserProfile(
                    firstName: firstName.text.isEmpty
                        ? Shared.pref?.getString("firstName").toString() ?? ""
                        : firstName.text.toString(),
                    emailId: userEmailId.text.isEmpty
                        ? Shared.pref?.getString("email").toString() ?? ""
                        : userEmailId.text.toString(),
                    countryCode: "${userCountryCode.text.toString()}",
                    phoneNumber: userContact.text.isEmpty
                        ? Shared.pref?.getString("phoneNumber").toString() ?? ""
                        : userContact.text.toString(),
                    profilePic: userProfile?.path.toString() ?? "")
                .toJson(),
            loader);
      }
    }

    Widget body() {
      return Container(
        // color: Colors.red,
        height: height,
        width: width,
        child: Column(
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
                    icon: CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.white,
                      backgroundImage: (userProfile != null)
                          ? NetworkToFileImage(
                              file: File(userProfile?.path.toString() ?? ''))
                          : NetworkToFileImage(
                              url:
                                  "${(Shared.pref?.getString("profilePic") == "null") ? "https://infograinsdevelopment.com//Littlest-Precious//public//dist//img//user-logo.jpg" : "${Shared.pref?.getString("profilePic")}"}"),
                    ),
                  )),
            ),
            Expanded(
              flex: 4,
              child: Container(
                //color: Colors.red,
                child: Column(
                  children: [
                    Container(
                      width: Get.width * 0.9,
                      //     color: Colors.blueAccent,
                      margin: EdgeInsets.symmetric(vertical: 10),
                      alignment: Alignment.bottomLeft,
                      child: const Text(
                        "Name",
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
                      // color: Colors.deepOrange,
                      child: TextField(
                        textInputAction: TextInputAction.done,
                        autofocus: false,
                        //  focusNode: FocusNode(canRequestFocus: false),
                        keyboardType: TextInputType.text,
                        maxLength: 20,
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
                                "${(Shared.pref?.getString("firstName") == "null") ? "Unnamed" : "${Shared.pref?.getString("firstName")}"}",
                            isCollapsed: true,
                            counter: Offstage()),
                      ),
                    ),

                    Container(
                      width: Get.width * 0.9,
                      //     color: Colors.blueAccent,
                      margin: EdgeInsets.symmetric(vertical: 10),
                      alignment: Alignment.bottomLeft,
                      child: const Text(
                        "Email",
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
                      // color: Colors.deepOrange,
                      child: TextField(
                        textInputAction: TextInputAction.done,
                        autofocus: false,
                        //  focusNode: FocusNode(canRequestFocus: false),
                        keyboardType: TextInputType.emailAddress,
                        maxLength: 40,
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(RegExp(
                              "[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]"))
                        ],
                        controller: userEmailId,
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                        enableInteractiveSelection: true,
                        decoration: InputDecoration(
                            hintText:
                                "${(Shared.pref?.getString("email") == "null") ? "" : "${Shared.pref?.getString("email")}"}",
                            isCollapsed: true,
                            counter: Offstage()),
                      ),
                    ),
                    // Expanded(
                    //     child: Container(
                    //   width: Get.width * 0.9,
                    //   //     color: Colors.blueAccent,
                    //   alignment: Alignment.bottomLeft,
                    //   child: const Text(
                    //     "Last Name",
                    //     style: TextStyle(
                    //         color: Color(0xFF33568F),
                    //         fontFamily: "Montserrat",
                    //         fontWeight: FontWeight.w600,
                    //         letterSpacing: 0.5,
                    //         fontSize: 14),
                    //   ),
                    // )),

                    // Expanded(
                    //     child: Container(
                    //   width: Get.width * 0.9,
                    //   alignment: Alignment.bottomCenter,
                    //   // color: Colors.deepOrange,
                    //   child: TextField(
                    //     textInputAction: TextInputAction.done,
                    //     autofocus: false,
                    //     //focusNode: FocusNode(canRequestFocus: false),
                    //     controller: lastName,
                    //     keyboardType: TextInputType.text,
                    //     maxLength: 20,
                    //     inputFormatters: [
                    //       FilteringTextInputFormatter.allow(
                    //           RegExp("[A-Za-z ]")),
                    //       FilteringTextInputFormatter.deny(RegExp(
                    //           "[#₹_@&-+()/?!;:'''*~`|•π÷×¶∆}{=°^¢¥€%©®™]"))
                    //     ],
                    //     // controller: userEmailId,
                    //     style: const TextStyle(
                    //       fontSize: 18,
                    //     ),
                    //     enableInteractiveSelection: true,
                    //     decoration: InputDecoration(
                    //         hintText:
                    //             "${(Shared.pref?.getString("lastName") == "null") ? "Unnamed" : "${Shared.pref?.getString("lastName")}"}",
                    //         isCollapsed: true,
                    //         counter: Offstage()),
                    //   ),
                    // )),
                    // Expanded(
                    //     child: Container(
                    //   width: Get.width * 0.9,
                    //   //     color: Colors.blueAccent,
                    //   alignment: Alignment.bottomLeft,
                    //   child: const Text(
                    //     "Birthday",
                    //     style: TextStyle(
                    //         color: Color(0xFF33568F),
                    //         fontFamily: "Montserrat",
                    //         fontWeight: FontWeight.w600,
                    //         letterSpacing: 0.5,
                    //         fontSize: 14),
                    //   ),
                    // )),
                    // Expanded(
                    //     child: Container(
                    //   width: Get.width * 0.9,
                    //   alignment: Alignment.bottomCenter,
                    //   // color: Colors.deepOrange,
                    //   child: TextField(
                    //     textInputAction: TextInputAction.done,
                    //     keyboardType: TextInputType.emailAddress,
                    //     readOnly: true,
                    //     inputFormatters: [
                    //       FilteringTextInputFormatter.deny(RegExp(
                    //           "[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]"))
                    //     ],
                    //     controller: dobselectDate,
                    //     style: const TextStyle(
                    //       fontSize: 18,
                    //     ),
                    //     enableInteractiveSelection: true,
                    //     decoration: InputDecoration(
                    //         suffixIconConstraints:
                    //             BoxConstraints(minHeight: 22, minWidth: 30),
                    //         suffixIcon: GestureDetector(
                    //           onTap: () async {
                    //             dobselectDate.clear();

                    //             DatePicker.showDatePicker(context,
                    //                 showTitleActions: true,
                    //                 minTime: DateTime(1970, 1, 1),
                    //                 maxTime: DateTime.now(), onChanged: (date) {
                    //               print('change $date in time zone ');
                    //             }, onConfirm: (date) {
                    //               dobselectDate.text =
                    //                   "${date.year}-${date.month}-${date.day}";
                    //               print('confirm $date');
                    //             }, onCancel: () {
                    //               dobselectDate.text = "";
                    //             },
                    //                 currentTime: DateTime.now(),
                    //                 locale: LocaleType.en);
                    //           },
                    //           child: Padding(
                    //             padding: const EdgeInsets.only(bottom: 2),
                    //             child: const Image(
                    //               height: 10,
                    //               image:
                    //                   AssetImage("assets/images/calendar.png"),
                    //             ),
                    //           ),
                    //         ),
                    //         hintText: dobselectDate.text,
                    //         // hintText:
                    //         //     "${(Shared.pref?.getString("dob") == "null") ? "Not Available" : "${Shared.pref?.getString("dob")}"}",

                    //         isCollapsed: true,
                    //         counter: Offstage()),
                    //   ),
                    // )),

                    // Expanded(
                    //     child: Container(
                    //   width: Get.width * 0.9,
                    //   //     color: Colors.blueAccent,
                    //   alignment: Alignment.bottomLeft,
                    //   child: const Text(
                    //     "Gender",
                    //     style: TextStyle(
                    //         color: Color(0xFF33568F),
                    //         fontFamily: "Montserrat",
                    //         fontWeight: FontWeight.w600,
                    //         letterSpacing: 0.5,
                    //         fontSize: 14),
                    //   ),
                    // )),
                    // Expanded(
                    //     child: Container(
                    //   margin: EdgeInsets.symmetric(vertical: 2),
                    //   padding: const EdgeInsets.symmetric(horizontal: 5),
                    //   width: Get.width * 0.9,
                    //   // color: Colors.deepOrange,
                    //   decoration: BoxDecoration(
                    //       //color: Colors.red,
                    //       border: Border.all(width: 0.2),
                    //       borderRadius:
                    //           const BorderRadius.all(Radius.circular(5))),

                    //   child: DropdownButton<String>(
                    //     hint: Obx(() {
                    //       return Text(controller.selectGender.value.selectGender
                    //           .toString());
                    //     }),
                    //     underline:
                    //         const DropdownButtonHideUnderline(child: Text("")),
                    //     //alignment: Alignment.bottomCenter,
                    //     isExpanded: true,
                    //     items: <String>['Male', 'Female', 'Other']
                    //         .map((String value) {
                    //       return DropdownMenuItem<String>(
                    //         value: value,
                    //         child: Text(value),
                    //       );
                    //     }).toList(),
                    //     onChanged: (gender) {
                    //       controller.updateselectGender(gender.toString());
                    //     },
                    //   ),
                    // )),

                    Container(
                      width: Get.width * 0.9,
                      //     color: Colors.blueAccent,
                      alignment: Alignment.bottomLeft,
                      margin: EdgeInsets.symmetric(vertical: 10),
                      child: const Text(
                        "Mobile Number",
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
//                color: Colors.deepOrange,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                              width: Get.width * 0.2,
                              // color: Colors.amber, //getCountryCode
                              alignment: Alignment.bottomLeft,
                              child: FutureBuilder(
                                  future: getCountryCode(),
                                  builder: (cnt, data) {
                                    if (data.connectionState ==
                                        ConnectionState.done) {
                                      userCountryCode.text =
                                          data.data.toString();
                                      print("if ${data.data.toString()}");
                                      // userCountryCode.text =
                                      //     userCountryCode.text.toString();
                                      return FittedBox(
                                        child: CountryPickerDropdown(
                                          isDense: false,
                                          initialValue: data.data.toString(),
                                          itemBuilder: _buildDropdownItem,
                                          onValuePicked: (Country country) {
                                            userCountryCode.clear();
                                            userCountryCode.text =
                                                country.isoCode;
                                          },
                                        ),
                                      );
                                    } else {
                                      print("else ${data.data.toString()}");
                                      return Text("");
                                      // return FittedBox(
                                      //   child: CountryPickerDropdown(
                                      //     isDense: false,
                                      //     initialValue: 'Us',
                                      //     itemBuilder: _buildDropdownItem,
                                      //     onValuePicked: (Country country) {
                                      //       userCountryCode.clear();
                                      //       userCountryCode.text = country.isoCode;
                                      //     },
                                      //   ),
                                      // );
                                    }
                                  })),
                          Expanded(
                            child: TextField(
                              autofocus: false,
                              // focusNode: FocusNode(canRequestFocus: false),
                              controller: userContact,
                              //style: personalDetailsTextStyle(),
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                    RegExp("[0-9]"))
                              ],
                              enableInteractiveSelection: true,
                              textInputAction: TextInputAction.send,
                              keyboardType: Platform.isAndroid
                                  ? TextInputType.number
                                  : const TextInputType.numberWithOptions(
                                      signed: true),
                              maxLength: 15,
                              style: const TextStyle(fontSize: 18),

                              decoration: InputDecoration(
                                  hintText:
                                      userContactPlaceholder.text.toString(),
                                  isCollapsed: true,
                                  counter: Offstage()),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(flex: 2, child: Container()),
            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              child: MaterialButton(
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
                  validation(loader);
                }),
                child: Container(
                    height: Get.height * 0.06,
                    width: Get.width * 0.7,
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(20)),
                    alignment: Alignment.center,
                    child: const Text("Submit Profile",
                        style: TextStyle(
                            color: Color(0xFF8AB6FF),
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                            fontSize: 18))),
              ),
            ),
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
        elevation: 0.5,
        automaticallyImplyLeading: true,
        iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
        title: Text("Profile",
            textAlign: TextAlign.left,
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
