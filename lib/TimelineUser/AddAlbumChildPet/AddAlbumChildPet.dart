import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Constant/ConstantDetail.dart';
import '../../StateManagement/MyController.dart';

class AddAlbumChildPet extends StatefulWidget {
  const AddAlbumChildPet({Key? key}) : super(key: key);

  @override
  State<AddAlbumChildPet> createState() => _AddAlbumChildPetState();
}

class _AddAlbumChildPetState extends State<AddAlbumChildPet> {
  TextEditingController addTag = TextEditingController();
  MyController controller = Get.put(MyController());
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    Widget body() {
      return Container(
          height: height,
          width: width,
          // color: Colors.green,
          margin: const EdgeInsets.symmetric(vertical: 10),
          child: Obx(() {
            return controller.userProfileRespons.value.userProfileRespons
                        ?.userProfileDetail.isExpire ==
                    "expire"
                ? controller.userProfileRespons.value.userProfileRespons
                                ?.userProfileDetail.childs?.isEmpty ==
                            false &&
                        Shared.pref?.getBool("permission") == true
                    ? ListTile(
                        onTap: (() {
                          Get.toNamed("/AddAlbum");
                        }),
                        trailing: const Icon(
                          Icons.navigate_next_rounded,
                          color: Color(0xFF6790D3),
                        ),
                        leading: const Image(
                            image: AssetImage("assets/images/Album.png")),
                        title: Text(
                          "Add Photos/Videos",
                          maxLines: 1,
                          style: TextStyle(
                            color: Color(0xFF818181),
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    : Center(
                        child: Text("Your Plan has been expired",
                            style: TextStyle(
                              color: Color(0xFF6790D3),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1,
                            )))
                : ListView(
                    children: [
                      ListTile(
                        onTap: (() {
                          Get.toNamed("/AddAlbum");
                        }),
                        trailing: const Icon(
                          Icons.navigate_next_rounded,
                          color: Color(0xFF6790D3),
                        ),
                        leading: const Image(
                            image: AssetImage("assets/images/Album.png")),
                        title: const Text(
                          "Add Photos/Videos",
                          maxLines: 1,
                          style: TextStyle(
                            color: Color(0xFF818181),
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const Divider(),
                      ListTile(
                        onTap: (() {
                          Get.toNamed("/AddChild",
                              parameters: {"insideAddChild": "true"});
                        }),
                        trailing: const Icon(
                          Icons.navigate_next_rounded,
                          color: Color(0xFF6790D3),
                        ),
                        visualDensity: VisualDensity.comfortable,
                        minLeadingWidth: 10,
                        leading: const Image(
                            image: AssetImage("assets/images/child.png")),
                        title: const Text(
                          "Add child",
                          maxLines: 1,
                          style: TextStyle(
                            color: Color(0xFF818181),
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const Divider(),
                      ListTile(
                        onTap: (() {
                          Get.toNamed("/AddPetChild",
                              parameters: {"insideAddChild": "true"});
                        }),
                        trailing: const Icon(
                          Icons.navigate_next_rounded,
                          color: Color(0xFF6790D3),
                        ),
                        visualDensity: VisualDensity.comfortable,
                        minLeadingWidth: 10,
                        leading: const Image(
                            image: AssetImage("assets/images/pet.png")),
                        title: const Text(
                          "Add pet",
                          maxLines: 1,
                          style: TextStyle(
                            color: Color(0xFF818181),
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    ],
                  );
          }));
    }

    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
          title: const Text("Add",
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
        body: body());
  }
}
// To parse this JSON data, do
//
//     final signUp = signUpFromJson(jsonString);
