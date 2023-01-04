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
import '../UserChildrens/UserChildrens.dart';
import '../UsersChildAlbums/UserChildAlbum.dart';

class CreateCustomGroup extends StatefulWidget {
  const CreateCustomGroup({Key? key}) : super(key: key);

  @override
  State<CreateCustomGroup> createState() => _CreateCustomGroupState();
}

class _CreateCustomGroupState extends State<CreateCustomGroup> {
  List childId = [];
  MyController controller = Get.put(MyController());
  OverlayEntry? loader;
  TextEditingController groupName = TextEditingController();
  List<String> permissionOptions = [
    'Admin',
    'Read Only',
  ];
  @override
  void initState() {
    super.initState();
    controller.isCheckeded.value.isChecked.forEach((element) {
      controller.updateIsChecked(
          false, controller.isCheckeded.value.isChecked.indexOf(element));
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context);

    void createCustomGroup(var modal, var loader) async {
      ApiRepository().createCustomGroup(modal).then((value) async {
        // print(value.body.toString());
        Loader.hideLoader(loader);
        if (value != null) {
          var jsonData = jsonDecode(value.toString());
          if (jsonData['message'].toString() == "Unauthenticated.") {
            Get.offAllNamed("/Login");
          } else {
            if (jsonData['status'] == 200 && jsonData['success'] == true) {
              Constant.showSnackbar(msg: jsonData['message']);
              if (Shared.pref?.getString("childId") != null &&
                  Shared.pref?.getString("childName") != null &&
                  Shared.pref?.getString("type") != null &&
                  Shared.pref?.getString("id") != null) {
                Shared.pref?.setString("childId",
                    "${Shared.pref?.getString("childId").toString()}");
                Shared.pref?.setString("childName",
                    "${Shared.pref?.getString("childName").toString()}");
                Shared.pref?.setString(
                    "type", "${Shared.pref?.getString("type").toString()}");
                Shared.pref?.setString(
                    "id", "${Shared.pref?.getString("id").toString()}");
              }

              Future.delayed(const Duration(milliseconds: 1000))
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
                        child: TextField(
                          keyboardType: TextInputType.text,
                          maxLines: 1,
                          autofocus: false,
                          //  focusNode: FocusNode(canRequestFocus: false),
                          inputFormatters: [
                            FilteringTextInputFormatter.deny(RegExp(
                                "[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]")),
                            // FilteringTextInputFormatter.allow(
                            //     RegExp("[a-zA-Z0-9 ]"))
                          ],
                          textInputAction: TextInputAction.done,
                          controller: groupName,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color(0xFF818181),
                          ),
                          enableInteractiveSelection: true,
                          decoration: InputDecoration(
                            // border: InputBorder.none,
                            hintText: "Write group name",
                            hintStyle: TextStyle(
                              color: Color(0xFF818181),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                            ),
                            isCollapsed: true,
                            contentPadding: EdgeInsets.symmetric(vertical: 5),
                            counter: Offstage(),
                          ),
                        ),
                      ),
                      Container(
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Text("Select Member's",
                            style: TextStyle(
                                color: Colors.black,
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.1,
                                fontSize: 16)),
                      ),
                      Obx(() {
                        return Visibility(
                          visible: int.parse(controller
                                          .userchildProfileDetail
                                          .value
                                          .childProfileDetail
                                          ?.childProfile
                                          .members
                                          .length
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
                              return ListTile(
                                  minVerticalPadding: 0,
                                  visualDensity: VisualDensity.comfortable,
                                  minLeadingWidth: 10,
                                  horizontalTitleGap: 15,
                                  leading: const Image(
                                      image: AssetImage(
                                          "assets/images/userPic.png")),
                                  trailing: Obx(() {
                                    return Checkbox(
                                        materialTapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                        activeColor: Color(0xFF6790D3),
                                        value: controller
                                            .isCheckeded.value.isChecked[index],
                                        onChanged: (checked) {
                                          if (checked == true) {
                                            print(
                                                "Plese cheked $checked $index");
                                            print(
                                                "child id ${controller.userchildProfileDetail.value.childProfileDetail?.childProfile.members[index].memberId}");
                                            controller.updateIsChecked(
                                                checked, index);
                                            childId.add(controller
                                                .userchildProfileDetail
                                                .value
                                                .childProfileDetail
                                                ?.childProfile
                                                .members[index]
                                                .memberId);
                                          } else {
                                            controller.updateIsChecked(
                                                checked, index);
                                          }
                                        });
                                  }),
                                  title: Text(
                                    (controller
                                                .userchildProfileDetail
                                                .value
                                                .childProfileDetail
                                                ?.childProfile
                                                .members[index]
                                                .name
                                                .toString() ==
                                            " ")
                                        ? "Unamed"
                                        : "${controller.userchildProfileDetail.value.childProfileDetail?.childProfile.members[index].name.toString().capitalizeFirst}",
                                    maxLines: 1,
                                    style: const TextStyle(
                                      color: Color(0xFF818181),
                                      fontFamily: "Montserrat",
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  subtitle: Text(
                                    "${(controller.userchildProfileDetail.value.childProfileDetail?.childProfile.members[index].relation != null) ? controller.userchildProfileDetail.value.childProfileDetail?.childProfile.members[index].relation : ""} ${"(${(controller.userchildProfileDetail.value.childProfileDetail?.childProfile.members[index].permission.toString().capitalizeFirst == "Read_only" ? "Read Only" : controller.userchildProfileDetail.value.childProfileDetail?.childProfile.members[index].permission.toString().capitalizeFirst)})"} ",
                                  ));
                            },
                            separatorBuilder: (cnt, index) {
                              return const Divider(
                                color: Color(0xFFDCDCDC),
                                height: 0.5,
                                thickness: 0.9,
                              );
                            },
                            itemCount: controller
                                    .userchildProfileDetail
                                    .value
                                    .childProfileDetail
                                    ?.childProfile
                                    .members
                                    .length ??
                                0);
                      }),
                      SizedBox(
                          width: width,
                          // color: Colors.deepPurple,
                          child: Obx(() {
                            return ChipList(
                                spacing: 10,
                                style: TextStyle(
                                  color: Color(0xFF818181),
                                  fontFamily: "Montserrat",
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1,
                                ),
                                axis: Axis.horizontal,
                                listOfChipNames: permissionOptions,
                                activeBgColorList: const [Color(0xFFFFADAD)],
                                inactiveBgColorList: [Colors.grey.shade50],
                                // activeTextColorList: [],
                                inactiveTextColorList: const [
                                  Color(0xFFA1A1A1)
                                ],
                                // activeBorderColorList: [],
                                inactiveBorderColorList: [Colors.grey.shade200],
                                listOfChipIndicesCurrentlySeclected: [
                                  controller.relationcurrentIndex.value
                                      .relationcurrentIndex!
                                ],
                                extraOnToggle: (val) {
                                  controller.updaterelationcurrentIndex(val);
                                });
                          }))
                    ],
                  ),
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
        title: const Text("Create Group",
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
              ),
              height: height * 0.07,
              width: width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ElevatedButton(
                      style: ButtonStyle(
                          backgroundColor:
                              MaterialStateProperty.all(Colors.green.shade600),
                          shape: MaterialStateProperty.all(StadiumBorder())),
                      onPressed: () async {
                        if (groupName.text.isEmpty) {
                          Constant.showSnackbar(msg: "Please Enter Group Name");
                        } else if (childId.isEmpty) {
                          Constant.showSnackbar(msg: "Please Select member");
                        } else {
                          print(childId.toList());
                          print(groupName.text.toString());
                          print(controller.userchildProfileDetail.value
                              .childProfileDetail?.childProfile.id);
                          print(controller
                              .relationcurrentIndex.value.relationcurrentIndex);
                          String permission = "";
                          if (controller.relationcurrentIndex.value
                                  .relationcurrentIndex ==
                              0) {
                            permission = "admin";
                          } else if (controller.relationcurrentIndex.value
                                  .relationcurrentIndex ==
                              1) {
                            permission = "read_only";
                          }
                          Overlay.of(context)!.insert(loader!);
                          createCustomGroup({
                            "child_id": controller.userchildProfileDetail.value
                                .childProfileDetail?.childProfile.childsId,
                            "permission": permission,
                            "name": groupName.text.toString(),
                            "member_id": childId.toList()
                          }, loader);
                        }

                        // validation(loader, uploadAlbumList, context);
                      },
                      child: Text("Create",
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
