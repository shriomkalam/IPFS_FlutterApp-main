import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/Api_Repository/ApiRepository.dart';

import '../../Constant/ConstantDetail.dart';

class USerProfileDetailShow extends StatelessWidget {
  USerProfileDetailShow({Key? key}) : super(key: key);
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  // MyController controller = Get.put(MyController());

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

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
                minVerticalPadding: 0,
                visualDensity: VisualDensity.comfortable,
                minLeadingWidth: 10,
                horizontalTitleGap: 20,
                leading: CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.white,
                  backgroundImage: NetworkImage(
                      "${(Shared.pref?.getString("profilePic") == "null") ? "https://infograinsdevelopment.com//Littlest-Precious//public//dist//img//user-logo.jpg" : "${Shared.pref?.getString("profilePic")}"}"),
                ),
              ),
            ),
            Expanded(
              flex: 5,
              child: Container(
                // color: Colors.red,
                child: Column(
                  children: [
                    Expanded(
                        child: Container(
                      width: Get.width * 0.9,
                      //     color: Colors.blueAccent,
                      alignment: Alignment.bottomLeft,
                      child: const Text(
                        "First Name",
                        style: TextStyle(
                            color: Color(0xFF33568F),
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                            fontSize: 14),
                      ),
                    )),
                    Expanded(
                        child: Container(
                      width: Get.width * 0.9,
                      alignment: Alignment.bottomCenter,
                      // color: Colors.deepOrange,
                      child: TextField(
                        readOnly: true,

                        // controller: userEmailId,
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                        enableInteractiveSelection: true,
                        decoration: InputDecoration(
                            hintText:
                                "${(Shared.pref?.getString("firstName") == "null") ? "Unamed" : "${Shared.pref?.getString("firstName")}"}",
                            isCollapsed: true,
                            counter: Offstage()),
                      ),
                    )),
                    Expanded(
                        child: Container(
                      width: Get.width * 0.9,
                      //     color: Colors.blueAccent,
                      alignment: Alignment.bottomLeft,
                      child: const Text(
                        "Last Name",
                        style: TextStyle(
                            color: Color(0xFF33568F),
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                            fontSize: 14),
                      ),
                    )),
                    Expanded(
                        child: Container(
                      width: Get.width * 0.9,
                      alignment: Alignment.bottomCenter,
                      // color: Colors.deepOrange,
                      child: TextField(
                        // controller: userEmailId,
                        style: TextStyle(
                          fontSize: 18,
                        ),
                        enableInteractiveSelection: true,
                        decoration: InputDecoration(
                            hintText:
                                "${(Shared.pref?.getString("lastName") == "null") ? "Unamed" : "${Shared.pref?.getString("lastName")}"}",
                            isCollapsed: true,
                            counter: Offstage()),
                        readOnly: true,
                      ),
                    )),
                    Expanded(
                        child: Container(
                      width: Get.width * 0.9,
                      //     color: Colors.blueAccent,
                      alignment: Alignment.bottomLeft,
                      child: const Text(
                        "Birthday",
                        style: TextStyle(
                            color: Color(0xFF33568F),
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                            fontSize: 14),
                      ),
                    )),
                    Expanded(
                        child: Container(
                      width: Get.width * 0.9,
                      alignment: Alignment.bottomCenter,
                      // color: Colors.deepOrange,
                      child: TextField(
                        // controller: userEmailId,
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                        enableInteractiveSelection: true,
                        decoration: InputDecoration(
                            hintText:
                                "${(Shared.pref?.getString("dob") == "null") ? "Not Available" : "${Shared.pref?.getString("dob")}"}",
                            isCollapsed: true,
                            counter: Offstage()),
                        readOnly: true,
                      ),
                    )),
                    Expanded(
                        child: Container(
                      width: Get.width * 0.9,
                      //     color: Colors.blueAccent,
                      alignment: Alignment.bottomLeft,
                      child: const Text(
                        "Gender",
                        style: TextStyle(
                            color: Color(0xFF33568F),
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                            fontSize: 14),
                      ),
                    )),
                    Expanded(
                        child: Container(
                      width: Get.width * 0.9,
                      alignment: Alignment.bottomCenter,
                      // color: Colors.deepOrange,
                      child: TextField(
                        // controller: userEmailId,
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                        enableInteractiveSelection: true,
                        decoration: InputDecoration(
                            hintText:
                                "${(Shared.pref?.getString("gender") == "null") ? "Not Available" : "${Shared.pref?.getString("gender")}"}",
                            isCollapsed: true,
                            counter: Offstage()),
                        readOnly: true,
                      ),
                    )),
                    Expanded(
                        child: Container(
                      width: Get.width * 0.9,
                      //     color: Colors.blueAccent,
                      alignment: Alignment.bottomLeft,
                      child: const Text(
                        "Phone Number",
                        style: TextStyle(
                            color: Color(0xFF33568F),
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                            fontSize: 14),
                      ),
                    )),
                    Expanded(
                        child: Container(
                      width: Get.width * 0.9,
                      alignment: Alignment.bottomCenter,
                      // color: Colors.deepOrange,
                      child: TextField(
                        // controller: userEmailId,
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                        enableInteractiveSelection: true,
                        decoration: InputDecoration(
                            hintText:
                                "${(Shared.pref?.getString("phoneNumber") == "null") ? "Not Available" : "${Shared.pref?.getString("phoneNumber")}"}",
                            isCollapsed: true,
                            counter: Offstage()),
                        readOnly: true,
                      ),
                    )),
                    Expanded(
                        child: Container(
                      width: Get.width * 0.9,
                      //     color: Colors.blueAccent,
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
                    )),
                    Expanded(
                        child: Container(
                      width: Get.width * 0.9,
                      alignment: Alignment.bottomCenter,
                      // color: Colors.deepOrange,
                      child: TextField(
                        // controller: userEmailId,
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                        enableInteractiveSelection: true,
                        decoration: InputDecoration(
                            hintText:
                                "${(Shared.pref?.getString("email") == "null") ? "Not Available" : "${Shared.pref?.getString("email")}"}",
                            isCollapsed: true,
                            counter: Offstage()),
                        readOnly: true,
                      ),
                    )),
                  ],
                ),
              ),
            ),
            Expanded(flex: 2, child: Container())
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
