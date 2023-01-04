import 'dart:developer';
import 'dart:io';

import 'package:country_pickers/countries.dart';
import 'package:country_pickers/country.dart';
import 'package:country_pickers/country_picker_dropdown.dart';
import 'package:email_validator/email_validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sim_country_code/flutter_sim_country_code.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:simple_auth/simple_auth.dart' as simpleAuth;
import 'package:simple_auth_flutter/simple_auth_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:ipfs_family_album/Auth/Login/SignUp/RequestModal/SocialSignUp.dart';
import 'package:ipfs_family_album/Auth/Login/SignUp/RequestModal/Socialinformation.dart';

import 'package:ipfs_family_album/Constant/ConstantDetail.dart';

import 'dart:convert' show json, jsonDecode;

import '../../../Api_Repository/ApiRepository.dart';
import '../../../Constant/LoaderClass.dart';
import 'RequestModal/SignUp.dart';
import 'ResponseModal/SocialSignupModal.dart';

class SignUp extends StatefulWidget {
  const SignUp({Key? key}) : super(key: key);

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  OverlayEntry? loader;
  TextEditingController userEmailId = TextEditingController();
  TextEditingController userContact = TextEditingController();
  TextEditingController userPassword = TextEditingController();
  TextEditingController userCountryCode = TextEditingController();
  MyController controller = Get.put(MyController());
  bool? _isValid;
  final emailValidation =
      RegExp(r'^.+@[a-zA-Z]+\.{1}[a-zA-Z]+(\.{0,1}[a-zA-Z]+)$');

  void validation() {
    if (userContact.text.isNotEmpty) {
      if (userContact.text.length < 4) {
        Constant.showSnackbar(msg: "Please enter valid mobile number");
      } else if (userCountryCode.text.isEmpty) {
        Constant.showSnackbar(msg: "Please Select Country Code");
      } else if (userEmailId.text.isEmpty ||
          EmailValidator.validate(userEmailId.text.toString(), true, true) ==
              false ||
          emailValidation.hasMatch(userEmailId.text.toString()) == false) {
        Constant.showSnackbar(msg: "Please Enter valid email");
      } else if (userPassword.text.isEmpty) {
        Constant.showSnackbar(msg: "Please Enter valid password");
      } else if (userPassword.text.length < 8) {
        Constant.showSnackbar(msg: "Password must be more than 8 character");
      } else {
        print("checked");
        // userCountryCode.clear();
        // if (Shared.pref?.getString("countryCodedetails") != "null") {

        // } else {
        //   countryList.forEach((e) {
        //     if (e.isoCode.toString() ==
        //         Shared.pref?.getString("countryCode").toString()) {
        //       print(e.phoneCode.toString());
        //       userCountryCode.text = "+${e.phoneCode}";
        //     }
        //   });
        // }
        countryList.forEach((e) {
          if (e.isoCode.toString() == userCountryCode.text.toString()) {
            userCountryCode.text = "+${e.phoneCode}";
          }
        });

        print(SignUpUser(
                email: userEmailId.text.toString(),
                action: "1",
                countryCode: userCountryCode.text.toString(),
                deviceToken: "${Shared.pref?.getString("DeviceToken")}",
                deviceType: Platform.isAndroid ? "android" : "ios",
                password: userPassword.text.toString(),
                phoneNumber: userContact.text.toString())
            .toJson()
            .toString());
        Overlay.of(context)!.insert(loader!);
        UserSignUpWithEmail(
            loader,
            SignUpUser(
                    email: userEmailId.text.toString(),
                    action: "1",
                    countryCode: userCountryCode.text.toString(),
                    deviceToken: "${Shared.pref?.getString("DeviceToken")}",
                    deviceType: Platform.isAndroid ? "android" : "ios",
                    password: userPassword.text.toString(),
                    phoneNumber: userContact.text.toString(),
                    type_of_login: "email")
                .toJson());
      }
    } else {
      if (userEmailId.text.isEmpty ||
          EmailValidator.validate(userEmailId.text.toString(), true, true) ==
              false ||
          emailValidation.hasMatch(userEmailId.text.toString()) == false) {
        Constant.showSnackbar(msg: "Please Enter valid email");
      } else if (userPassword.text.isEmpty) {
        Constant.showSnackbar(msg: "Please Enter valid password");
      } else if (userPassword.text.length < 8) {
        Constant.showSnackbar(msg: "Password must be more than 8 character");
      } else {
        Overlay.of(context)!.insert(loader!);
        UserSignUpWithEmail(
            loader,
            SignUpUser(
                    email: userEmailId.text.toString(),
                    action: "1",
                    countryCode: "",
                    deviceToken: "${Shared.pref?.getString("DeviceToken")}",
                    deviceType: Platform.isAndroid ? "android" : "ios",
                    password: userPassword.text.toString(),
                    phoneNumber: "",
                    type_of_login: "email")
                .toJson());
      }
    }
  }

  void UserSignUpWithEmail(var loader, Object modal) {
    print("modal $modal");
    ApiRepository().signUpWithEmail(modal).then((value) {
      Loader.hideLoader(loader);
      if (value != null) {
        log(value.toString());
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            SocialSignUpResponse socialSignUp =
                SocialSignUpResponse.fromJson(jsonData);
            Data socialSignUpResponse = Data.fromJson(jsonData['data']);
            print(socialSignUpResponse.childs.toString());
            socialSignUpResponse.toSharedPreference();
            // print(Shared.pref?.getString("userFirstName"));

            Constant.showSnackbar(msg: socialSignUp.message.toString());

            Shared.get().then((sharedPreference) {
              sharedPreference.setBool("login", true);
              //important  //if baby not available so navigate to add baby else homepage.
              ApiRepository().getUserChilds().then((value) {
                if (value != null) {
                  var jsonDetails = jsonDecode(value);
                  print(jsonDetails['data'].isEmpty);

                  if (jsonDetails['message'].toString() == "Unauthenticated.") {
                    Get.offAllNamed("/Login");
                  } else {
                    print(socialSignUp.toJson());
                    if (socialSignUpResponse.firstName == null ||
                        socialSignUpResponse.email == null ||
                        socialSignUpResponse.phoneNumber == null) {
                      if (jsonDetails['data'].isEmpty) {
                        Shared.pref?.setBool("Child", false);
                      } else {
                        Shared.pref?.setBool("Child", true);
                        // Get.offAllNamed("/HomePage")
                      }
                      Get.offAllNamed("/USerProfileDetail");
                    } else {
                      if (jsonDetails['data'].isEmpty) {
                        Shared.pref?.setBool("Child", false);
                        Get.offAllNamed("/AddChild");
                      } else {
                        Shared.pref?.setBool("Child", true);
                        Get.offAllNamed(
                            "/UserTimeline"); // Get.offAllNamed("/HomePage")
                      }
                    }
                  }
                } else {
                  Constant.showSnackbar(msg: "No Internet connection");
                  Shared.get().then((sharedPreference) {
                    sharedPreference.setBool("login", false);
                  });
                }
              });
            });
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void UserSignUp(var loader, Object modal) {
    print("modal $modal");
    ApiRepository().signUp(modal).then((value) {
      Loader.hideLoader(loader);
      if (value != null) {
        FirebaseAuth.instance.currentUser?.delete();
        log(value.toString());
        var jsonData = jsonDecode(value);

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            SocialSignUpResponse socialSignUp =
                SocialSignUpResponse.fromJson(jsonData);
            Data socialSignUpResponse = Data.fromJson(jsonData['data']);
            print(socialSignUpResponse.childs!.isEmpty);
            socialSignUpResponse.toSharedPreference();
            //print(Shared.pref?.getString("userFirstName"));

            Constant.showSnackbar(msg: socialSignUp.message.toString());

            Shared.get().then((sharedPreference) {
              sharedPreference.setBool("login", true);
              //important  //if baby not available so navigate to add baby else homepage.
              ApiRepository().getUserChilds().then((value) {
                if (value != null) {
                  var jsonDetails = jsonDecode(value);
                  print(jsonDetails['data'].isEmpty);

                  if (jsonDetails['message'].toString() == "Unauthenticated.") {
                    Get.offAllNamed("/Login");
                  } else {
                    print(socialSignUp.toJson());
                    if (socialSignUpResponse.firstName == null ||
                        socialSignUpResponse.email == null ||
                        socialSignUpResponse.phoneNumber == null) {
                      if (jsonDetails['data'].isEmpty) {
                        Shared.pref?.setBool("Child", false);
                      } else {
                        Shared.pref?.setBool("Child", true);
                        // Get.offAllNamed("/HomePage")
                      }
                      Get.offAllNamed("/USerProfileDetail");
                    } else {
                      if (jsonDetails['data'].isEmpty) {
                        Shared.pref?.setBool("Child", false);
                        Get.offAllNamed("/AddChild");
                      } else {
                        Shared.pref?.setBool("Child", true);
                        Get.offAllNamed(
                            "/UserTimeline");
                      }
                    }
                  }
                } else {
                  Constant.showSnackbar(msg: "No Internet connection");
                  Shared.get().then((sharedPreference) {
                    sharedPreference.setBool("login", false);
                  });
                }
              });
            });
          } else {
            Shared.get().then((sharedPreference) {
              sharedPreference.setBool("login", false);
            });
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Shared.get().then((sharedPreference) {
          sharedPreference.setBool("login", false);
        });
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  Widget signUp() {
    return Container(
      // color: Colors.amber,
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
          validation();
        }),
        child: Container(
            height: Get.height * 0.06,
            width: Get.width * 0.7,
            decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [
                  Color(0xFFBDB2FF),
                  Color(0xFF8AB6FF),
                ]),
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

  Widget signUpUpper() {
    return Expanded(
        flex: 2,
        child: SizedBox(
          width: Get.width * double.infinity,
          //color: Colors.red,
          child: const Image(
            colorBlendMode: BlendMode.colorBurn,
            image: AssetImage("assets/images/SignUpUpper.png"),
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
          ),
        ));
  }

  Widget signUpFields() {
    return Expanded(
        flex: 3,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          width: Get.width * double.infinity,
          // color: Colors.amber,
          child: Column(
            children: [
              Expanded(
                  child: Container(
                width: Get.width * 0.9,
                //     color: Colors.blueAccent,
                alignment: Alignment.bottomLeft,
                child: const Text(
                  "Email",
                  style: TextStyle(
                      color: Color(0xFF818181),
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
                  keyboardType: TextInputType.emailAddress,
                  maxLength: 40,
                  inputFormatters: [
                    FilteringTextInputFormatter.deny(
                        RegExp("[#₹_&-+()/?!;:'''*~`|•√π÷×¶∆}{=°^¢¥€%©®™]"))
                  ],
                  controller: userEmailId,
                  style: const TextStyle(fontSize: 18),
                  enableInteractiveSelection: true,
                  decoration: const InputDecoration(
                    isCollapsed: true,
                    counter: Offstage(),
                  ),
                ),
              )),
              Expanded(
                  child: Container(
                width: Get.width * 0.9,
                //color: Colors.blueAccent,
                alignment: Alignment.bottomLeft,
                child: const Text(
                  "Mobile No (optional)",
                  style: TextStyle(
                      color: Color(0xFF818181),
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
                                userCountryCode.text = data.data.toString();
                                return FittedBox(
                                  child: CountryPickerDropdown(
                                    isDense: false,
                                    initialValue:
                                        userCountryCode.text.toString(),
                                    itemBuilder: _buildDropdownItem,
                                    onValuePicked: (Country country) {
                                      userCountryCode.clear();
                                      userCountryCode.text = country.isoCode;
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
                        maxLength: 15,
                        //style: personalDetailsTextStyle(),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp("[0-9]"))
                        ],

                        keyboardType: Platform.isAndroid
                            ? TextInputType.number
                            : const TextInputType.numberWithOptions(
                                signed: true),
                        autofocus: false,
                        style: const TextStyle(fontSize: 18),
                        enableInteractiveSelection: true,
                        decoration: const InputDecoration(
                          isCollapsed: true,
                          counter: Offstage(),
                        ),
                      ),
                    ),
                  ],
                ),
              )),
              Expanded(
                  child: Container(
                width: Get.width * 0.9,
                //color: Colors.blueAccent,
                alignment: Alignment.bottomLeft,
                child: const Text(
                  "Password",
                  style: TextStyle(
                      color: Color(0xFF818181),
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
                // child: TextField(
                //   controller: userPassword,
                //   obscureText: true,
                //   style: const TextStyle(fontSize: 18),
                //   enableInteractiveSelection: true,

                //   decoration: const InputDecoration(isCollapsed: true),
                // ),
                child: Obx(() {
                  return TextField(
                    controller: userPassword,

                    style: const TextStyle(fontSize: 18),
                    enableInteractiveSelection: true,

                    obscureText: controller
                                .newPasswordVisible.value.newPasswordVisible ==
                            true
                        ? false
                        : true,
                    //style: personalDetailsTextStyle(),

                    decoration: InputDecoration(
                        suffixIcon: Obx(() {
                          return (controller.newPasswordVisible.value
                                      .newPasswordVisible ==
                                  false)
                              ? IconButton(
                                  splashRadius: 20,
                                  padding: EdgeInsets.zero,
                                  onPressed: () {
                                    controller.updatenewPasswordVisible(true);
                                  },
                                  icon: const Icon(Icons.visibility_off),
                                  color: Colors.grey.shade400,
                                )
                              : IconButton(
                                  splashRadius: 20,
                                  padding: EdgeInsets.zero,
                                  onPressed: () {
                                    controller.updatenewPasswordVisible(false);
                                  },
                                  icon: const Icon(Icons.visibility),
                                  color: Colors.grey.shade400,
                                );
                        }),
                        // helperStyle:
                        //     personalDetailsHelperTextStyle(),
                        // helperText: controller
                        //     .userAddress
                        //     .value
                        //     .userAreaAddress
                        //     .toString(),
                        // isCollapsed: true,
                        hintStyle: TextStyle(color: Colors.grey.shade400)
                        // hintStyle:
                        //     personalDetailsTextStyle()
                        ),
                  );
                }),
              )),
            ],
          ),
        ));
  }

  Widget bottomSection(var context) {
    return Expanded(
        flex: 3,
        child: Container(
          //  color: Colors.green,
          child: Column(
            children: [
              signUp(),
              Expanded(
                  child: Container(
                width: Get.width,
                alignment: Alignment.center,
                //  color: Colors.yellow,
                child: const Text("OR",
                    style: TextStyle(
                        color: Color(0xFFA0C4FF),
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                        fontSize: 20)),
              )),
              Expanded(
                  child: Container(
                // color: Colors.red,
                width: Get.width,
                alignment: Alignment.center,
                child: const Text("Sign Up With",
                    style: TextStyle(
                        color: Color(0xFF818181),
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.5,
                        fontSize: 18)),
              )),
              Expanded(
                  flex: 2,
                  child: Container(
                    //color: Colors.amber,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        MaterialButton(
                          onPressed: () {
                            Overlay.of(context)!.insert(loader!);
                            handleSignIn(loader).then((value) {
                              Loader.hideLoader(loader!);
                              log("valued : ${FirebaseAuth.instance.currentUser?.delete().toString()}");
                              try {
                                var mapdata =
                                    value?.additionalUserInfo?.profile;
                                Map<String, dynamic> data =
                                    Map.from(mapdata as Map<String, dynamic>);
                                SocialGoogleInformation
                                    socialGoogleInformation =
                                    SocialGoogleInformation.fromJson(data);
                                log(socialGoogleInformation.email.toString());
                                UserSignUp(
                                    loader,
                                    SocialSignUp(
                                            email: socialGoogleInformation.email
                                                .toString(),
                                            firstName: socialGoogleInformation
                                                .givenName,
                                            lastName: socialGoogleInformation
                                                .familyName,
                                            socialiteId: value?.user
                                                    ?.providerData.last.uid
                                                    .toString() ??
                                                "",
                                            singupType: "1",
                                            deviceToken:
                                                " ${Shared.pref?.getString("DeviceToken")}  ",
                                            deviceType: Platform.isAndroid
                                                ? "android"
                                                : "ios",
                                            action: "1",
                                            phoneNumber: "",
                                            countryCode: "",
                                            type_of_login: "google")
                                        .toJson());
                              } catch (e) {
                                print(e.toString());
                              }
                            });
                            // signInWithGoogle().then((value) {
                            //   log(value.additionalUserInfo.toString());
                            //   log(value.credential.toString());
                            //   log(value.user.toString());
                            // });
                            // _googleSignIn.signIn().then((value) {
                            //   print(value?.displayName.toString());
                            //   print(value?.email.toString());
                            //   print(value?.id.toString());
                            //   print(value?.authentication.toString());
                            // });
                          },
                          visualDensity: VisualDensity.comfortable,
                          minWidth: Get.width * 0.01,
                          hoverElevation: 0,
                          hoverColor: Colors.grey.shade100,
                          padding: EdgeInsets.zero,
                          shape: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(21)),
                          splashColor: Colors.grey.shade100,
                          child: CircleAvatar(
                            radius: 25.3,
                            backgroundColor: Colors.grey.shade300,
                            child: const CircleAvatar(
                              radius: 25,
                              backgroundColor: Colors.white,
                              child: Image(
                                colorBlendMode: BlendMode.colorBurn,
                                image: AssetImage("assets/images/Google.png"),
                                fit: BoxFit.cover,
                                filterQuality: FilterQuality.high,
                              ),
                            ),
                          ),
                        ),
                        MaterialButton(
                          onPressed: () {
                            Overlay.of(context)!.insert(loader!);
                            signInWithFacebook().then((value) {
                              Loader.hideLoader(loader!);
                              log(value.toString());
                              try {
                                var mapdata =
                                    value?.additionalUserInfo?.profile;
                                Map<String, dynamic> data =
                                    Map.from(mapdata as Map<String, dynamic>);
                                SocialGoogleInformation
                                    socialGoogleInformation =
                                    SocialGoogleInformation.fromJsonFB(data);

                                UserSignUp(
                                    loader,
                                    SocialSignUp(
                                            email:
                                                socialGoogleInformation.email,
                                            firstName: socialGoogleInformation
                                                .givenName,
                                            lastName: socialGoogleInformation
                                                .familyName,
                                            socialiteId: value?.user
                                                    ?.providerData.last.uid
                                                    .toString() ??
                                                "",
                                            singupType: "1",
                                            deviceToken:
                                                " ${Shared.pref?.getString("DeviceToken")}  ",
                                            deviceType: Platform.isAndroid
                                                ? "android"
                                                : "ios",
                                            action: "1",
                                            phoneNumber: "",
                                            countryCode: "",
                                            type_of_login: "facebook")
                                        .toJson());
                              } catch (e) {
                                print(e.toString());
                              }
                            });
                          },
                          visualDensity: VisualDensity.comfortable,
                          minWidth: Get.width * 0.01,
                          hoverElevation: 0,
                          hoverColor: Colors.grey.shade100,
                          padding: EdgeInsets.zero,
                          shape: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(21)),
                          splashColor: Colors.grey.shade100,
                          child: CircleAvatar(
                            radius: 25.3,
                            backgroundColor: Colors.grey.shade300,
                            child: const CircleAvatar(
                              radius: 25,
                              backgroundColor: Colors.white,
                              child: Image(
                                colorBlendMode: BlendMode.colorBurn,
                                image: AssetImage("assets/images/fb.png"),
                                fit: BoxFit.cover,
                                filterQuality: FilterQuality.high,
                              ),
                            ),
                          ),
                        ),
                        MaterialButton(
                          onPressed: () {
                            signInWithTwitter().then((value) {
                              print("response $value");
                            });
                          },
                          visualDensity: VisualDensity.comfortable,
                          minWidth: Get.width * 0.01,
                          hoverElevation: 0,
                          hoverColor: Colors.grey.shade100,
                          padding: EdgeInsets.zero,
                          shape: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(21)),
                          splashColor: Colors.grey.shade100,
                          child: CircleAvatar(
                            radius: 25.3,
                            backgroundColor: Colors.grey.shade300,
                            child: const CircleAvatar(
                              radius: 25,
                              backgroundColor: Colors.white,
                              child: Image(
                                colorBlendMode: BlendMode.colorBurn,
                                image: AssetImage("assets/images/Twitter.png"),
                                fit: BoxFit.cover,
                                filterQuality: FilterQuality.high,
                              ),
                            ),
                          ),
                        ),
                        MaterialButton(
                          visualDensity: VisualDensity.comfortable,
                          minWidth: Get.width * 0.01,
                          hoverElevation: 0,
                          hoverColor: Colors.grey.shade100,
                          padding: EdgeInsets.zero,
                          shape: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(21)),
                          splashColor: Colors.grey.shade100,
                          onPressed: (() {
                            // getToken("590211039098699",
                            //     "5ae7ef0ab7ea5d11abd1b778cc3ca8d2");
                            Overlay.of(context)!.insert(loader!);
                            // var d = loginAndGetData(loader);
                            // print("object $d");
                            try {
                              _igApi.authenticate().then((value) async {
                                try {
                                  print("canctryled data ${value == null}");
                                  if (value == null) {
                                    print("hide");
                                    print("cancled data ${value == null}");
                                    Loader.hideLoader(loader!);
                                  } else {
                                    var data = value;

                                    simpleAuth.OAuthAccount oAuthAccount =
                                        data as simpleAuth.OAuthAccount;
                                    log(oAuthAccount.token.toString());

                                    // var data = jsonDecode(value.toString());
                                    final queryParameters = {
                                      "fields":
                                          "username,id,account_type,media_count",
                                      "access_token":
                                          oAuthAccount.token.toString(),
                                    };
                                    final uri = Uri.https('graph.instagram.com',
                                        '/me', queryParameters);
                                    final response = await http.get(uri);
                                    log(response.body.toString());
                                    var detail = jsonDecode(response.body);
                                    log(detail['id'].toString());
                                    UserSignUp(
                                        loader,
                                        SocialSignUp(
                                                email: "",
                                                firstName: "",
                                                lastName: "",
                                                socialiteId:
                                                    detail['id'].toString(),
                                                singupType: "1",
                                                deviceToken:
                                                    " ${Shared.pref?.getString("DeviceToken")}  ",
                                                deviceType: Platform.isAndroid
                                                    ? "android"
                                                    : "ios",
                                                action: "1",
                                                phoneNumber: "",
                                                countryCode: "",
                                                type_of_login: "instagram")
                                            .toJson());
                                  }
                                } catch (e) {
                                  print("cancled $value");
                                }
                              });
                            } catch (e) {
                              print("error");
                              print(e.toString());
                              Constant.showSnackbar(msg: "Please Try Again");
                              Loader.hideLoader(loader!);
                            }
                          }),
                          child: CircleAvatar(
                            radius: 25.3,
                            backgroundColor: Colors.grey.shade300,
                            child: const CircleAvatar(
                              radius: 25,
                              backgroundColor: Colors.white,
                              child: Image(
                                colorBlendMode: BlendMode.colorBurn,
                                image:
                                    AssetImage("assets/images/Instagram.png"),
                                fit: BoxFit.cover,
                                filterQuality: FilterQuality.high,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ))
            ],
          ),
        ));
  }

  Widget alreadySignUp() {
    return Expanded(
        child: Container(
      // color: Colors.deepOrange,
      alignment: Alignment.bottomRight,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              //  color: Colors.amber,
              child: const Text("Already signed Up?",
                  style: TextStyle(
                      color: Color(0xFF818181),
                      fontFamily: "Montserrat",
                      letterSpacing: 0.5,
                      fontWeight: FontWeight.w400,
                      //letterSpacing: 0.5,
                      fontSize: 18))),
          Container(
              //color: Colors.amber,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              child: GestureDetector(
                  onTap: () {
                    Get.offAllNamed("/Login");
                  },
                  child: const Text("Login",
                      style: TextStyle(
                          color: Color.fromARGB(255, 111, 164, 250),
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w400,
                          //letterSpacing: 0.5,
                          fontSize: 18)))),
        ],
      ),
    ));
  }

  Widget body(var context) {
    return SizedBox(
        height: Get.height * double.infinity,
        width: Get.width * double.infinity,
        child: Column(
          children: [
            signUpUpper(),
            signUpFields(),
            bottomSection(context),
            alreadySignUp()
          ],
        ));
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print(Shared.pref?.getString("countryCode"));
    Shared.pref?.setString("countryCodedetails", "null");
    controller.updatenewPasswordVisible(false);
    SimpleAuthFlutter.init(context);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controller.updatenewPasswordVisible(false);
  }

  @override
  Widget build(BuildContext context) {
    loader = Loader.overlayEntry(context);
    return Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body: body(context));
  }
}

Widget _buildDropdownItem(Country country) => Container(
      child: Text("+${country.phoneCode}(${country.isoCode})"),
    );

//__________________________________________________________________________
GoogleSignIn googleSignIn = GoogleSignIn(
  // Optional clientId
  // clientId: '479882132969-9i9aqik3jfjd7qhci1nqf0bm2g71rm1u.apps.googleusercontent.com',
  scopes: <String>[
    'email',
    'https://www.googleapis.com/auth/contacts.readonly',
  ],
);
final simpleAuth.InstagramApi _igApi = simpleAuth.InstagramApi(
  "instagram",
  Constant.igClientId,
  Constant.igClientSecret,
  Constant.igRedirectURI,
  scopes: [
    'user_profile', // For getting username, account type, etc.
    'user_media', // For accessing media count & data like posts, videos etc.
  ],
);

class constantsInstagram {
  static String APP_ID = "";
  static String APP_SECRET = "";
}
