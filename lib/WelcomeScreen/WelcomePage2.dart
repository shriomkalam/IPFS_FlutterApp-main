import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Constant/ConstantDetail.dart';

class WelcomeUser extends StatelessWidget {
  WelcomeUser({Key? key}) : super(key: key);
  DateTime? _lastQuitTime;
  Widget backGroundImage() {
    return SizedBox(
      //  color: Colors.blue,
      height: Get.height * double.infinity,
      width: Get.width * double.infinity,
      child: const Image(
        colorBlendMode: BlendMode.colorBurn,
        image: AssetImage("assets/images/WelcomePage2.png"),
        fit: BoxFit.cover,
        filterQuality: FilterQuality.high,
      ),
    );
  }

  Widget upperText() {
    return Expanded(
        child: Container(
      child: Column(
        children: [
          Expanded(
              child: Container(
            // color: Colors.amber,
            alignment: Alignment.bottomCenter,
            child: const Text(
              "Family Album",
              style: TextStyle(
                  color: Color(0xFF080B2C),
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                  fontSize: 25),
            ),
          )),
          Expanded(
              child: Container(
            //color: Colors.blue,
            alignment: Alignment.center,
            child: const Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit, seddo eiusmod tempor incididunt ut labore etc.",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Color(0xFF818181),
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.w400,
                    letterSpacing: 1,
                    fontSize: 16)),
          )),
        ],
      ),
    ));
  }

  Widget albumPhoto() {
    return Expanded(
        flex: 2,
        child: Container(
          //color: Colors.amber,
          child: const Image(
            colorBlendMode: BlendMode.colorBurn,
            image: AssetImage("assets/images/familyAlbum.png"),
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
          ),
        ));
  }

  Widget buttons() {
    return Expanded(
        flex: 1,
        child: Container(
          //color: Colors.cyanAccent,
          // alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [signUp(), login()],
          ),
        ));
  }

  Widget signUp() {
    return Container(
      // color: Colors.amber,
      alignment: Alignment.center,

      child: MaterialButton(
        animationDuration: const Duration(milliseconds: 0),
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
          Get.toNamed("/SignUp");
        }),
        child: Container(
            height: Get.height * 0.06,
            width: Get.width * 0.7,
            decoration: BoxDecoration(
                gradient: const LinearGradient(
                    colors: [Color(0xFF8AB6FF), Color(0xFFBDB2FF)]),
                boxShadow: const [
                  BoxShadow(blurRadius: 0.5, color: Color(0xFFA0C4FF))
                ],
                borderRadius: BorderRadius.circular(20)),
            alignment: Alignment.center,
            child: const Text("Sign Up",
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                    fontSize: 18))),
      ),
    );
  }

  Widget login() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      // color: Colors.amber,
      alignment: Alignment.center,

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
          print("object");
          Get.toNamed("/Login");
        }),
        child: Container(
            height: Get.height * 0.06,
            width: Get.width * 0.7,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
            alignment: Alignment.center,
            child: const Text("Login",
                style: TextStyle(
                    color: Color(0xFF8AB6FF),
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                    fontSize: 18))),
      ),
    );
  }

  Widget body() {
    return SizedBox(
        height: Get.height * double.infinity,
        width: Get.width * double.infinity,
        child: Stack(
          children: [
            backGroundImage(),
            Container(
                color: Colors.transparent,
                child: Column(
                  children: [upperText(), albumPhoto(), buttons()],
                ))
          ],
        ));
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: () async {
          if (_lastQuitTime == null ||
              DateTime.now().difference(_lastQuitTime!).inSeconds > 1) {
            _lastQuitTime = DateTime.now();
            Constant.showSnackbar(msg: "Press back to exit");
            return false;
          } else {
            Get.back();
            return true;
          }
        },
        child: Container(
            color: Colors.white,
            child: SafeArea(
                child: Scaffold(backgroundColor: Colors.white, body: body()))));
  }
}
