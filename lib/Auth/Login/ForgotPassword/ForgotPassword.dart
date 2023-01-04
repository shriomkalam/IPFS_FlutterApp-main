import 'dart:convert';
import 'dart:io';

import 'package:country_pickers/countries.dart';
import 'package:country_pickers/country.dart';
import 'package:country_pickers/country_picker_dropdown.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sim_country_code/flutter_sim_country_code.dart';
import 'package:get/get.dart';

import '../../../Api_Repository/ApiRepository.dart';
import '../../../Constant/ConstantDetail.dart';
import '../../../Constant/LoaderClass.dart';
import 'RequestModal/ForgotPassword.dart';

class ForgotPasswprd extends StatefulWidget {
  ForgotPasswprd({Key? key}) : super(key: key);

  @override
  State<ForgotPasswprd> createState() => _ForgotPasswprdState();
}

class _ForgotPasswprdState extends State<ForgotPasswprd> {
  OverlayEntry? loader;

  TextEditingController userEmailId = TextEditingController();

  TextEditingController userCountryCode = TextEditingController();

  TextEditingController userContact = TextEditingController();
  String? countryCode;

  bool? _isValid;

  final emailValidation =
      RegExp(r'^.+@[a-zA-Z]+\.{1}[a-zA-Z]+(\.{0,1}[a-zA-Z]+)$');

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
              "Forget password",
              style: TextStyle(
                  color: Color(0xFF6790D3),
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
            child: Text(
                "Enter the ${Get.parameters['Email'].toString() == "Email" ? "email address" : "Number"} associated with your account.",
                textAlign: TextAlign.center,
                style: const TextStyle(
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

  void forgotPassword(var loader, Object modal) {
    print("modal $modal");
    ApiRepository().forgotPassword(modal).then((value) {
      print("modal $value");
      Loader.hideLoader(loader);
      if (value != null) {
        var jsonData = jsonDecode(value);
        print(value.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Get.defaultDialog(
                title: "",
                titlePadding: EdgeInsets.zero,
                barrierDismissible: false,
                content: Column(children: [
                  Container(
                    // color: Colors.red,
                    child: const Image(
                      colorBlendMode: BlendMode.colorBurn,
                      image: AssetImage("assets/images/Confirmation.png"),
                      fit: BoxFit.cover,
                      filterQuality: FilterQuality.high,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                    width: Get.width * 0.9,
                    //  color: Colors.blueAccent,
                    alignment: Alignment.center,
                    child: Text(
                      "${jsonData['message']}",
                      style: const TextStyle(
                        color: Color(0xFF6790D3),
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  )
                ]));
            Future.delayed(const Duration(seconds: 3))
                .then((value) => Get.offAllNamed("/Login"));
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void validation(var context, var loader) {
    if (Get.parameters['Email'].toString() == "Email") {
      if (userEmailId.text.isEmpty ||
          EmailValidator.validate(userEmailId.text.toString(), true, true) ==
              false ||
          emailValidation.hasMatch(userEmailId.text.toString()) == false) {
        Constant.showSnackbar(msg: "Please Enter valid email");
      } else {
        Overlay.of(context)!.insert(loader!);
        forgotPassword(
            loader,
            UserForgotPassword(
                    email: userEmailId.text.toString(),
                    action: "0",
                    countryCode: "",
                    phoneNumber: "")
                .toJson());
      }
    } else {
      if (userContact.text.isEmpty || userContact.text.length < 4) {
        Constant.showSnackbar(msg: "Please Enter valid phone number ");
      } else {
        countryList.forEach((e) {
          if (e.isoCode.toString() == userCountryCode.text.toString()) {
            userCountryCode.text = "+${e.phoneCode}";
          }
        });

        Overlay.of(context)!.insert(loader!);
        forgotPassword(
            loader,
            UserForgotPassword(
                    email: "",
                    action: "1",
                    countryCode: userCountryCode.text.toString(),
                    phoneNumber: userContact.text.toString())
                .toJson());
      }
    }
  }

  Widget fields() {
    return Expanded(
        flex: 1,
        child: SizedBox(
            //color: Colors.amber,
            width: Get.width * double.infinity,
            child: Column(
              children: [
                Expanded(
                    child: Container(
                  width: Get.width * 0.9,
                  // color: Colors.blueAccent,
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "Your ${Get.parameters['Email'].toString() == "Email" ? "Email" : "Number"}",
                    style: const TextStyle(
                        color: Color(0xFF818181),
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                        fontSize: 14),
                  ),
                )),
                Get.parameters['Email'].toString() == "Email"
                    ? Expanded(
                        child: Container(
                        width: Get.width * 0.9,
                        alignment: Alignment.bottomCenter,
                        // color: Colors.deepOrange,
                        child: TextField(
                          keyboardType: TextInputType.emailAddress,
                          maxLength: 40,
                          inputFormatters: [
                            FilteringTextInputFormatter.deny(RegExp(
                                "[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]"))
                          ],
                          controller: userEmailId,
                          style: const TextStyle(fontSize: 18),
                          enableInteractiveSelection: true,
                          decoration: const InputDecoration(
                              isCollapsed: true, counter: Offstage()),
                        ),
                      ))
                    : Expanded(
                        child: Container(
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
                                    future: Constant.getCountryCode(),
                                    builder: (cnt, data) {
                                      if (data.connectionState ==
                                          ConnectionState.done) {
                                        print("if ${data.data.toString()}");
                                        userCountryCode.text =
                                            data.data.toString();
                                        return FittedBox(
                                          child: CountryPickerDropdown(
                                            isDense: false,
                                            initialValue:
                                                userCountryCode.text.toString(),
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
                                controller: userContact,
                                //style: personalDetailsTextStyle(),
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp("[0-9]"))
                                ],
                                keyboardType: Platform.isAndroid
                                    ? TextInputType.number
                                    : const TextInputType.numberWithOptions(
                                        signed: true),
                                maxLength: 15,
                                style: const TextStyle(fontSize: 18),
                                enableInteractiveSelection: true,
                                decoration: const InputDecoration(
                                    isCollapsed: true, counter: Offstage()),
                              ),
                            ),
                          ],
                        ),
                      )),
                Expanded(
                    child: Container(
                  width: Get.width * 0.9,
                  // color: Colors.blueAccent,
                  alignment: Alignment.center,
                  child: Text(
                    "We will ${Get.parameters['Email'].toString() == "Email" ? "Email" : "Send"} you a link to reset your password.",
                    style: const TextStyle(
                        color: Color(0xFF818181),
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                        fontSize: 14),
                  ),
                )),
              ],
            )));
  }

  Widget buttons(var context, var loader) {
    return Expanded(
        flex: 2,
        child: Container(
            margin: const EdgeInsets.symmetric(vertical: 20),
            //color: Colors.cyanAccent,
            alignment: Alignment.bottomCenter,
            child: sendLink(context, loader)));
  }

  Widget sendLink(var context, var loader) {
    return Container(
      //color: Colors.amber,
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
          // Get.toNamed("/SignUp");
          validation(context, loader);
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
            child: const Text("Send",
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                    fontSize: 20))),
      ),
    );
  }

  Widget body(var context) {
    return SizedBox(
        height: Get.height * double.infinity,
        width: Get.width * double.infinity,
        child: Stack(
          children: [
            backGroundImage(),
            Container(
                color: Colors.transparent,
                child: Column(
                  children: [upperText(), fields(), buttons(context, loader)],
                ))
          ],
        ));
  }

  getLocale() async {
    String? countryCodeDetail;
    try {
      countryCodeDetail = await FlutterSimCountryCode.simCountryCode;

      Shared.pref?.setString("countryCode", countryCodeDetail.toString());
    } on PlatformException {
      countryCodeDetail = Get.deviceLocale?.countryCode.toString();

      Shared.pref?.setString("countryCode", countryCodeDetail.toString());
    }
    print(countryCodeDetail.toString());
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Shared.pref?.setString("countryCodedata", "null");
    getLocale();
    //initPlatformState();
    //getLocale();
  }

  @override
  Widget build(BuildContext context) {
    loader = Loader.overlayEntry(context);
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
        ),
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body: body(context));
  }
}

Widget _buildDropdownItem(Country country) => Container(
      child: Text("+${country.phoneCode}(${country.isoCode})"),
    );
