import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:email_validator/email_validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sim_country_code/flutter_sim_country_code.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:simple_auth_flutter/simple_auth_flutter.dart';
import 'package:simple_auth/simple_auth.dart' as simpleAuth;
import 'package:http/http.dart' as http;
import '../../Api_Repository/ApiRepository.dart';
import '../../Constant/ConstantDetail.dart';
import '../../Constant/LoaderClass.dart';
import '../../StateManagement/MyController.dart';
import 'SignUp/RequestModal/SignUp.dart';
import 'SignUp/RequestModal/SocialSignUp.dart';
import 'SignUp/RequestModal/Socialinformation.dart';
import 'SignUp/ResponseModal/SocialSignupModal.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  MyController myController = Get.put(MyController());
  DateTime? _lastQuitTime;
  OverlayEntry? loader;
  String? countryCode;

  TextEditingController userEmailId = TextEditingController();
  TextEditingController userPassword = TextEditingController();
  bool? _isValid;
  final emailValidation =
      RegExp(r'^.+@[a-zA-Z]+\.{1}[a-zA-Z]+(\.{0,1}[a-zA-Z]+)$');
  void UserSignIn(var loader, Object modal) {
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
            print(
                "profile pic :- ${socialSignUpResponse.profilePic.toString()}");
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
            Shared.get().then((sharedPreference) {
              sharedPreference.setBool("login", false);
            });
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
        Shared.get().then((sharedPreference) {
          sharedPreference.setBool("login", false);
        });
      }
    });
  }

  void validation() {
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
      UserSignINWithEmail(
          loader,
          SignUpUser(
                  email: userEmailId.text.toString(),
                  action: "0",
                  countryCode: "",
                  deviceToken: " ${Shared.pref?.getString("DeviceToken")}  ",
                  deviceType: Platform.isAndroid ? "android" : "ios",
                  password: userPassword.text.toString(),
                  type_of_login: "",
                  phoneNumber: "")
              .toJson());
    }
  }

  void UserSignINWithEmail(var loader, Object modal) {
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
            print(
                "profile pic :- ${socialSignUpResponse.profilePic.toString()}");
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
            Shared.get().then((sharedPreference) {
              sharedPreference.setBool("login", false);
            });
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
        Shared.get().then((sharedPreference) {
          sharedPreference.setBool("login", false);
        });
      }
    });
  }

  Widget login() {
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
          print(Shared.pref?.getString("countryCode"));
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
            child: const Text("Login",
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                    fontSize: 18))),
      ),
    );
  }

  Widget loginUpper() {
    return Expanded(
        flex: 2,
        child: SizedBox(
          width: Get.width * double.infinity,
          //color: Colors.red,
          child: const Image(
            colorBlendMode: BlendMode.colorBurn,
            image: AssetImage("assets/images/LoginUpper.png"),
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
          ),
        ));
  }

  Widget loginFields() {
    return Expanded(
        flex: 2,
        child: SizedBox(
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
                  style: const TextStyle(
                    fontSize: 18,
                  ),
                  enableInteractiveSelection: true,
                  decoration: const InputDecoration(
                      isCollapsed: true, counter: Offstage()),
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
                child: Obx(() {
                  return TextField(
                    controller: userPassword,

                    style: const TextStyle(fontSize: 18),
                    enableInteractiveSelection: true,

                    obscureText: myController
                                .newPasswordVisible.value.newPasswordVisible ==
                            true
                        ? false
                        : true,
                    //style: personalDetailsTextStyle(),

                    decoration: InputDecoration(
                        suffixIcon: Obx(() {
                          return (myController.newPasswordVisible.value
                                      .newPasswordVisible ==
                                  false)
                              ? IconButton(
                                  splashRadius: 20,
                                  padding: EdgeInsets.zero,
                                  onPressed: () {
                                    myController.updatenewPasswordVisible(true);
                                  },
                                  icon: const Icon(Icons.visibility_off),
                                  color: Colors.grey.shade400,
                                )
                              : IconButton(
                                  splashRadius: 20,
                                  padding: EdgeInsets.zero,
                                  onPressed: () {
                                    myController
                                        .updatenewPasswordVisible(false);
                                  },
                                  icon: const Icon(Icons.visibility),
                                  color: Colors.grey.shade400,
                                );
                        }),
                        // helperStyle:
                        //     personalDetailsHelperTextStyle(),
                        // helperText: myController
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
              Expanded(
                  child: Container(
                width: Get.width * 0.9,
                //color: Colors.blueAccent,
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    myController.updateselectByEmail(0);

                    Get.defaultDialog(
                        title: "Select One",
                        titleStyle: TextStyle(
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.5,
                        ),
                        content: Column(
                          children: [
                            ListTile(
                              title: const Text(
                                "by Email",
                                style: TextStyle(
                                  fontFamily: "Montserrat",
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              trailing: Obx(() {
                                return Radio(
                                    value: 1,
                                    groupValue: myController
                                        .selectByEmail.value.selectByEmail,
                                    onChanged: (v) {
                                      myController.updateselectByEmail(v);
                                      Get.toNamed("/ForgotPasswprd",
                                              parameters: {"Email": "Email"})
                                          ?.then((value) => Get.back());
                                    });
                              }),
                            ),
                            ListTile(
                              title: const Text("by Number",
                                  style: TextStyle(
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 0.5,
                                  )),
                              trailing: Obx(() {
                                return Radio(
                                    value: 2,
                                    groupValue: myController
                                        .selectByEmail.value.selectByEmail,
                                    onChanged: (v) {
                                      myController.updateselectByEmail(v);
                                      print(countryCode.toString());
                                      Get.toNamed("/ForgotPasswprd",
                                          parameters: {
                                            "Phone": "Phone",
                                          })?.then((value) => Get.back());
                                    });
                              }),
                            )
                          ],
                        ));
                  },
                  child: const Text(
                    "Forget password?",
                    style: TextStyle(
                        color: Color(0xFF6790D3),
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                        fontSize: 14),
                  ),
                ),
              )),
            ],
          ),
        ));
  }

  Widget bottomSection(var context) {
    return Expanded(
        flex: 2,
        child: Container(
          // color: Colors.green,
          child: Column(
            children: [
              login(),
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
                child: const Text("Login Using",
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
                              log(value.toString());

                              try {
                                var mapdata =
                                    value?.additionalUserInfo?.profile;
                                Map<String, dynamic> data =
                                    Map.from(mapdata as Map<String, dynamic>);
                                SocialGoogleInformation
                                    socialGoogleInformation =
                                    SocialGoogleInformation.fromJson(data);

                                UserSignIn(
                                    loader,
                                    SocialSignUp(
                                            email:
                                                socialGoogleInformation.email,
                                            firstName: "",
                                            lastName: "",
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
                                            action: "0",
                                            phoneNumber: "",
                                            countryCode: "",
                                            type_of_login: "google")
                                        .toJson());
                                value?.user?.delete();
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
                                image: AssetImage("assets/images/Google.png"),
                                fit: BoxFit.cover,
                                filterQuality: FilterQuality.high,
                              ),
                            ),
                          ),
                        ),
                        MaterialButton(
                          onPressed: () {
                            // Overlay.of(context)!.insert(loader!);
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

                                UserSignIn(
                                    loader,
                                    SocialSignUp(
                                            email:
                                                socialGoogleInformation.email,
                                            firstName: "",
                                            lastName: "",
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
                                            action: "0",
                                            phoneNumber: "",
                                            type_of_login: "facebook",
                                            countryCode: "")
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
                            Overlay.of(context)!.insert(loader!);
                            try {
                              _igApi.authenticate().then((value) async {
                                try {
                                  if (value == null) {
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
                                    UserSignIn(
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
                                                action: "0",
                                                phoneNumber: "",
                                                countryCode: "",
                                                type_of_login: "instagram")
                                            .toJson());
                                  }
                                } catch (e) {}
                              });
                            } catch (e) {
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

  Widget notHaveAccount() {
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
              child: const Text("Not have an account?",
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
                    Get.offAllNamed("/SignUp");
                  },
                  child: const Text("Sign Up",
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
            loginUpper(),
            loginFields(),
            bottomSection(context),
            notHaveAccount()
          ],
        ));
  }

  // Future<void> initPlatformState() async {
  //   String? platformVersion;
  //   // Platform messages may fail, so we use a try/catch PlatformException.

  //   // If the widget was removed from the tree while the asynchronous platform
  //   // message was in flight, we want to discard the reply rather than calling
  //   // setState to update our non-existent appearance.
  //   if (!mounted) return;
  // }

  @override
  void initState() {
    super.initState();

    myController.updatenewPasswordVisible(false);
    SimpleAuthFlutter.init(context);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    myController.updatenewPasswordVisible(false);
  }

  @override
  Widget build(BuildContext context) {
    loader = Loader.overlayEntry(context);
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
      child: Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: Colors.white,
          body: body(context)),
    );
  }
}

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
