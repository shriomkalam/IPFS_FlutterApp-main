import 'dart:convert';
import 'dart:developer';

import 'package:chip_list/chip_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:jiffy/jiffy.dart';

import '../../Api_Repository/ApiRepository.dart';
import '../../Constant/ConstantDetail.dart';
import '../../Constant/LoaderClass.dart';
import '../../Constant/flutter_datetime_picker/flutter_datetime_picker.dart';
import '../../Constant/flutter_datetime_picker/src/i18n_model.dart';
import '../UserRelations/UserRelationsResponse.dart';
import 'AddChildRequest/AddChildRequestModal.dart';

class AddChild extends StatefulWidget {
  const AddChild({Key? key}) : super(key: key);

  @override
  State<AddChild> createState() => _AddChildState();
}

class _AddChildState extends State<AddChild> {
  DateTime? _lastQuitTime;
  var screenWidth = 0.98;
  OverlayEntry? loader;
  TextEditingController addTag = TextEditingController();
  List<String> options = [
    '  Girl  ',
    '  Boy  ',
    'Unknown',
  ];

  TextEditingController childName = TextEditingController();
  TextEditingController selectDate = TextEditingController();
  MyController controller = Get.put(MyController());

  Widget body(var width, var height) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      height: height,
      width: width,
      // color: Colors.green,
      child: Column(
        children: [
          Expanded(
            child: Container(
              //color: Colors.orange,
              child: Container(
                width: width * 0.9,
                // color: Colors.red,
                alignment: Alignment.center,
                child: const Text("Record your baby’s every growing moment",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Color(0xFF818181),
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.w500,
                        fontSize: 16)),
              ),
            ),
          ),
          Expanded(
            flex: 8,
            child: SizedBox(
              // color: Colors.blue,
              width: width * 0.9,
              height: height,
              child: Column(
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                      child: Container(
                    // color: Colors.cyanAccent,
                    child: Column(
                      children: [
                        Expanded(
                          child: Container(
                            width: width * 0.9,
                            alignment: Alignment.bottomCenter,
                            // color: Colors.deepOrange,
                            child: TextField(
                              keyboardType: TextInputType.text,
                              maxLength: 40,
                              autofocus: false,
                              //  focusNode: FocusNode(canRequestFocus: false),
                              inputFormatters: [
                                FilteringTextInputFormatter.deny(RegExp(
                                    "[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]")),
                                // FilteringTextInputFormatter.allow(
                                //     RegExp("[a-zA-Z0-9 ]"))
                              ],
                              controller: childName,
                              style: const TextStyle(fontSize: 18),
                              enableInteractiveSelection: true,
                              decoration: const InputDecoration(
                                hintText: "Child's Name",
                                hintStyle: TextStyle(
                                  color: Color(0xFF818181),
                                  fontFamily: "Montserrat",
                                  fontWeight: FontWeight.w600,
                                ),
                                isCollapsed: true,
                                contentPadding:
                                    EdgeInsets.symmetric(vertical: 5),
                                counter: Offstage(),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            width: width * 0.9,
                            alignment: Alignment.bottomCenter,
                            // color: Colors.deepOrange,
                            child: TextField(
                              readOnly: true,
                              autofocus: false,
                              controller: selectDate,
                              style: const TextStyle(fontSize: 18),
                              enableInteractiveSelection: true,
                              decoration: InputDecoration(
                                suffixIconConstraints: const BoxConstraints(
                                    minHeight: 35, minWidth: 30),
                                suffixIcon: GestureDetector(
                                  // onTap: () async {
                                  //   selectDate.clear();
                                  //   print("object");
                                  //   DateTime? date = await showDatePicker(
                                  //       context: context,
                                  //       initialDate: DateTime.now(),
                                  //       firstDate: DateTime(1970),
                                  //       currentDate: DateTime.now(),
                                  //       lastDate: DateTime.now());

                                  //   date != null
                                  //       ? selectDate.text =
                                  //           "${date.year}-${date.month}-${date.day}"
                                  //       : selectDate.text = "";
                                  // },
                                  onTap: () {
                                    String year = "", month = "", day = "";

                                    controller.updateisChildOldest("");
                                    selectDate.clear();
                                    DatePicker.showDatePicker(context,
                                        showTitleActions: true,
                                        minTime: DateTime(1970, 1, 1),
                                        maxTime: DateTime.now(),
                                        onChanged: (date) {
                                      final birthDaydate = Jiffy(
                                              "${date.year}-${date.month}-${date.day}")
                                          .fromNow();

                                      if (birthDaydate.contains("year") ||
                                          birthDaydate.contains("years")) {
                                        if (birthDaydate.split("").first ==
                                            "a") {
                                          year = "1";
                                        } else {
                                          year =
                                              "${birthDaydate.split("")[0]}${birthDaydate.split("")[1]}";
                                        }
                                      } else if (birthDaydate
                                              .contains("month") ||
                                          birthDaydate.contains("months")) {
                                        if (birthDaydate.split("").first ==
                                            "a") {
                                          month = "1";
                                        } else {
                                          month =
                                              "${birthDaydate.split("")[0]}${birthDaydate.split("")[1]}";
                                        }
                                      } else if (birthDaydate.contains("day") ||
                                          birthDaydate.contains("days")) {
                                        if (birthDaydate.split("").first ==
                                            "a") {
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
                                      selectDate.text =
                                          "${date.year}-${date.month}-${date.day}";
                                      print('confirm $date');
                                    }, onCancel: () {
                                      selectDate.text = "";
                                    },
                                        currentTime: DateTime.now(),
                                        locale: LocaleType.en);
                                  },
                                  child: const Image(
                                    image: AssetImage(
                                        "assets/images/calendar.png"),
                                  ),
                                ),
                                hintText: "Child’s birth date/ Due date",
                                hintStyle: const TextStyle(
                                  color: Color(0xFF818181),
                                  fontFamily: "Montserrat",
                                  fontWeight: FontWeight.w600,
                                ),
                                isCollapsed: true,
                                contentPadding:
                                    const EdgeInsets.symmetric(vertical: 5),
                                counter: const Offstage(),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  )),
                  Expanded(
                      child: Container(
                    //color: Colors.orange,
                    child: Column(children: [
                      Expanded(
                          child: Container(
                        alignment: Alignment.centerLeft,
                        width: width,
                        // color: Colors.limeAccent,
                        child: const Text(
                          "Child’s gender",
                          style: TextStyle(
                              color: Color(0xFF818181),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                              fontSize: 18),
                        ),
                      )),
                      Expanded(
                          child: SizedBox(
                              width: width,
                              // color: Colors.deepPurple,
                              child: Obx((() {
                                return ChipList(
                                  spacing: 10,

                                  axis: Axis.horizontal,
                                  style: TextStyle(
                                    color: Color(0xFF818181),
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1,
                                  ),
                                  // shouldWrap: true,
                                  listOfChipNames: options,
                                  activeBgColorList: const [Color(0xFFFFADAD)],
                                  inactiveBgColorList: [Colors.grey.shade50],
                                  // activeTextColorList: [],
                                  inactiveTextColorList: const [
                                    Color(0xFFA1A1A1)
                                  ],
                                  // activeBorderColorList: [],
                                  inactiveBorderColorList: [
                                    Colors.grey.shade200
                                  ],
                                  listOfChipIndicesCurrentlySeclected: [
                                    controller.gendercurrentIndex.value
                                        .gendercurrentIndex!
                                  ],
                                  extraOnToggle: (val) {
                                    print(val.toString());
                                    controller.updategendercurrentIndex(val);
                                  },
                                );
                              }))))
                    ]),
                  )),
                  Expanded(
                      flex: 2,
                      child: Container(
                        // color: Colors.amber,
                        child: Column(
                          children: [
                            Container(
                              height: height * 0.1,
                              alignment: Alignment.centerLeft,
                              width: width,
                              //color: Colors.limeAccent,
                              child: const Text(
                                "Relationship with this child",
                                style: TextStyle(
                                    color: Color(0xFF818181),
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 18),
                              ),
                            ),
                            Expanded(
                                child: Container(
                              width: width,
                              height: height * 0.02,
                              // color: Colors.deepPurple,
                              child: Column(
                                children: [
                                  Obx(() {
                                    return ChipList(
                                      spacing: 10,
                                      style: TextStyle(
                                        color: Color(0xFF818181),
                                        fontFamily: "Montserrat",
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 1,
                                      ),
                                      axis: Axis.horizontal,

                                      listOfChipNames: controller
                                          .relationoptions
                                          .value
                                          .relationoptions!,
                                      activeBgColorList: const [
                                        Color(0xFFFFADAD)
                                      ],
                                      inactiveBgColorList: [
                                        Colors.grey.shade50
                                      ],
                                      // activeTextColorList: [],
                                      inactiveTextColorList: const [
                                        Color(0xFFA1A1A1)
                                      ],
                                      // activeBorderColorList: [],
                                      inactiveBorderColorList: [
                                        Colors.grey.shade200
                                      ],
                                      listOfChipIndicesCurrentlySeclected: [
                                        controller.relationcurrentIndex.value
                                            .relationcurrentIndex!
                                      ],
                                      extraOnToggle: (val) {
                                        print(controller.relationoptionsId.value
                                            .relationoptionsId!
                                            .elementAt(val)
                                            .toString());
                                        if (val == 0) {
                                          addTag.clear();
                                          controller
                                              .updaterelationcurrentIndex(val);
                                          // print(
                                          //     _relationcurrentIndex.toString());
                                          // print(options.length.toString());
                                          // setState(() {
                                          //   _relationcurrentIndex = val;
                                          // });

                                          // Get.back();
                                          Get.defaultDialog(
                                              title: "Add Relationship",
                                              titleStyle: const TextStyle(
                                                color: Color(0xFF6790D3),
                                                fontFamily: "Montserrat",
                                                fontWeight: FontWeight.w600,
                                                letterSpacing: 1,
                                              ),
                                              content: TextField(
                                                  autofocus: false,
                                                  keyboardType:
                                                      TextInputType.text,
                                                  inputFormatters: [
                                                    FilteringTextInputFormatter
                                                        .allow(RegExp(
                                                            "[a-zA-z ]")),
                                                    FilteringTextInputFormatter
                                                        .deny(RegExp(
                                                            "[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]")),
                                                  ],
                                                  maxLength: 20,
                                                  // obscureText: isPassword,
                                                  controller: addTag,
                                                  decoration:
                                                      const InputDecoration(
                                                          counter: Offstage(),
                                                          border:
                                                              InputBorder.none,
                                                          fillColor:
                                                              Color(0xfff3f3f4),
                                                          filled: true)),
                                              actions: [
                                                SizedBox(
                                                  width: width,
                                                  //color: Colors.red,
                                                  child: Row(
                                                    children: [
                                                      Expanded(
                                                        child: TextButton(
                                                            onPressed: () {
                                                              Get.back();
                                                            },
                                                            child: const Text(
                                                              "Cancel",
                                                              style: TextStyle(
                                                                  color: Color(
                                                                      0xFF818181)),
                                                            )),
                                                      ),
                                                      Expanded(
                                                        child: TextButton(
                                                            onPressed: () {
                                                              if (addTag.text
                                                                  .isEmpty) {
                                                                Constant.showSnackbar(
                                                                    msg:
                                                                        "Please Enter Valid Tag");
                                                              } else {
                                                                // controller
                                                                //     .updaterelationoptions(
                                                                //         addTag
                                                                //             .text
                                                                //             .toString());
                                                                // relationoptions
                                                                //     .add(addTag
                                                                //         .text
                                                                //         .toString());
                                                                Get.back();
                                                                Overlay.of(
                                                                        context)!
                                                                    .insert(
                                                                        loader!);
                                                                addRelation(
                                                                    addTag.text
                                                                        .toString(),
                                                                    loader);
                                                                // setState(() {});
                                                              }
                                                            },
                                                            child: const Text(
                                                              "Ok",
                                                              style: TextStyle(
                                                                  color: Color(
                                                                      0xFF818181)),
                                                            )),
                                                      )
                                                    ],
                                                  ),
                                                )
                                              ]);
                                       
                                        } else {
                                          controller
                                              .updaterelationcurrentIndex(val);

                                          // Get.back();
                                        }
                                      },
                                    );
                                  })
                                ],
                              ),
                            )),
                            Expanded(
                              child: Container(
                                // color: Colors.green,
                                alignment: Alignment.center,
                                child: MaterialButton(
                                  visualDensity: VisualDensity.comfortable,
                                  minWidth: Get.width * 0.7,
                                  hoverElevation: 0,
                                  hoverColor: Colors.grey.shade100,
                                  padding: EdgeInsets.zero,
                                  shape: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(13)),
                                  splashColor: Colors.grey.shade100,
                                  onPressed: (() {
                                    // getRelations();
                                    validation(loader);
                                    // Get.toNamed("/HomePage");
                                  }),
                                  child: Container(
                                      height: Get.height * 0.06,
                                      width: Get.width * 0.7,
                                      decoration: BoxDecoration(
                                          gradient:
                                              const LinearGradient(colors: [
                                            Color(0xFFBDB2FF),
                                            Color(0xFF8AB6FF),
                                          ]),
                                          boxShadow: const [
                                            BoxShadow(
                                                blurRadius: 0.5,
                                                color: Color(0xFFA0C4FF))
                                          ],
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      alignment: Alignment.center,
                                      child: const Text("Add",
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontFamily: "Montserrat",
                                              fontWeight: FontWeight.w600,
                                              letterSpacing: 1,
                                              fontSize: 18))),
                                ),
                              ),
                            )
                          ],
                        ),
                      ))
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  void getRelations() {
    controller.relationoptions.value.relationoptions?.clear();
    controller.relationoptionsId.value.relationoptionsId?.clear();

    controller.updaterelationoptions("Add +");
    controller.updaterelationoptionsId(0);
    // relationoptions.add('Add +');
    // relationoptionsId.add(0);
    ApiRepository().getUserRelations().then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        log(jsonData.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            UserRelations userRelations = UserRelations.fromJson(jsonData);
            for (var relations in userRelations.data) {
              controller.updaterelationoptions(relations.name);
              controller.updaterelationoptionsId(relations.id);
            }

            // setState(() {});
            // Constant.showSnackbar(msg: socialSignUp.message.toString());
            // Shared.get().then((sharedPreference) {
            //   sharedPreference.setBool("login", true);
            //   socialSignUpResponse.childs!.isNotEmpty
            //       ? Get.offAllNamed("/HomePage")
            //       : Get.offAllNamed("/AddChild");
            //   log(sharedPreference.getBool("login").toString());
            // });
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
            // Shared.get().then((sharedPreference) {
            //   sharedPreference.setBool("login", false);
            // });

          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void addRelation(var relation, var loader) {
    ApiRepository()
        .addRelation({"name": relation.toString().trim()}).then((value) {
      if (value != null) {
        log(value.toString());
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            getRelations();
            Loader.hideLoader(loader);
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  /*
  
  if (Shared.pref?.getString("childId") != null &&
                  Shared.pref?.getString("childName") != null) {
                getUSerTimelineAlbums(Shared.pref?.getString("childId"));
                Shared.pref?.setString(
                    "childName", "${Shared.pref?.getString("childName")}");
              } else {
                Shared.pref?.setString(
                    "childId", "${userchildrens.data[0].childs_id.toString()}");
                Shared.pref?.setString(
                    "childName", "${userchildrens.data[0].name.toString()}");

                getUSerTimelineAlbums(Shared.pref?.getString("childId"));
              }
  */

  void addChild(Object modal, var loader) {
    ApiRepository().addChild(modal).then((value) {
      Loader.hideLoader(loader);
      if (value != null) {
        log("added ${value.toString()}");
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Constant.showSnackbar(msg: jsonData['message']);
            // getRelations();
            Shared.pref?.setBool(
                "Child", true); //jsonData['data']['childs_id'].toString()
            Shared.pref?.setString(
                "childId", "${jsonData['data']['childs_id'].toString()}");
            Shared.pref?.setString(
                "childName", "${jsonData['data']['name'].toString()}");

            Shared.pref
                ?.setString("type", "${jsonData['data']['type'].toString()}");
            Shared.pref
                ?.setString("id", "${jsonData['data']['id'].toString()}");
            Shared.pref?.setBool("permission", jsonData['data']['edit_option']);
            Shared.pref
                ?.setString("userId", jsonData['data']['user_id'].toString());

            Future.delayed(const Duration(milliseconds: 500))
                .then((value) => Get.offAllNamed("/UserTimeline")); //HomePage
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
  void initState() {
    // TODO: implement initState
    super.initState();

    Future.delayed(Duration(milliseconds: 50)).then((value) {
      getRelations();
      controller.updaterelationcurrentIndex(0);
    });
  }

  void validation(var loader) {
    String gender;
    if (controller.gendercurrentIndex.value.gendercurrentIndex == 0) {
      gender = "girl";
    } else if (controller.gendercurrentIndex.value.gendercurrentIndex == 1) {
      gender = "boy";
    } else {
      gender = "other";
    }

    print(controller.gendercurrentIndex.value.gendercurrentIndex.toString());

    if (childName.text.trim().isEmpty) {
      Constant.showSnackbar(msg: "Please Enter valid name");
    } else if (selectDate.text.isEmpty) {
      Constant.showSnackbar(msg: "Please Enter valid date");
    } else if (controller.relationcurrentIndex.value.relationcurrentIndex ==
        0) {
      Constant.showSnackbar(msg: "Please Select Relation with Child");
    } else {
      log("${childName.text.toString()} ${selectDate.text.toString()} ${gender.toString()} ");
      Overlay.of(context)!.insert(loader!);
      addChild(
          AddChildRequest(
                  name: childName.text.toString(),
                  dob: selectDate.text.toString(),
                  gender: gender.toString(),
                  relation_id: (controller
                          .relationoptionsId.value.relationoptionsId
                          ?.elementAt(controller.relationcurrentIndex.value
                              .relationcurrentIndex!))
                      .toString(),
                  type: "child")
              .toJson(),
          loader);
    }
  }

  @override
  Widget build(BuildContext context) {
    loader = Loader.overlayEntry(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return WillPopScope(
      onWillPop: () async {
        if (_lastQuitTime == null ||
            DateTime.now().difference(_lastQuitTime!).inSeconds > 1) {
          _lastQuitTime = DateTime.now();
          Get.parameters['insideAddChild'].toString() == "true"
              ? print("")
              : Constant.showSnackbar(msg: "Press back to exit");
          return Get.parameters['insideAddChild'].toString() == "true"
              ? true
              : false;
        } else {
          Get.back();
          return true;
        }
      },
      child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            iconTheme: IconThemeData(
                color: Get.parameters['insideAddChild'].toString() == "true"
                    ? Colors.blue
                    : Colors.white),
            backgroundColor: Colors.white,
            bottomOpacity: 0,
            automaticallyImplyLeading: true,
            centerTitle: true,
            title: const Text("Add Child",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF6790D3),
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                )),
            actions: [
              Visibility(
                visible: Get.parameters['insideAddChild'].toString() == "true"
                    ? false
                    : true,
                child: TextButton(
                    onPressed: () {
                      Get.toNamed("/UserTimeline");
                    },
                    child: Text("Skip")),
              )
            ],
          ),
          resizeToAvoidBottomInset: false,
          body: body(width, height)

          // bottomNavigationBar: bottomAppBar(1)
          ),
    );
  }
}

/**
 
Today task (point 10,11) : 
1.Add Visiblity functionality during upload album with add visiblity Api.
2.User child's Albums display on Timeline Screen.
3.User can switch the child and see the uploaded album images.
4.Show password and hide password functionality implement.
5.10 bug's resolved.
6.After logout and during Google signup and signin all time show different google account's functionality
7.Validations implemented.




 */
