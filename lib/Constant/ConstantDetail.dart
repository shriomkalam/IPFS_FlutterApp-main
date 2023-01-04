// ignore: file_names
// ignore_for_file: avoid_unnecessary_containers

import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter_sim_country_code/flutter_sim_country_code.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:ipfs_family_album/Constant/LoaderClass.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:network_to_file_image/network_to_file_image.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_auth/simple_auth.dart' as simpleAuth;
import 'package:http/http.dart' as http;
import 'package:twitter_login/twitter_login.dart';
import 'package:path/path.dart' as path;
import '../TimelineUser/UserTimeline.dart';
import '../UserProfile/UserProfile.dart';

// ignore: constant_identifier_names

class Shared {
  static SharedPreferences? pref;

  static Future<SharedPreferences> get() async {
    return Shared.pref = await SharedPreferences.getInstance();
  }
}

const BaseURL = "https://infograinsdevelopment.com/Littlest-Precious/api/";

class Constant {
  static DateTime? _lastQuitTime;
  static AudioPlayer player = AudioPlayer();
  static const igClientId = "3027450500841376";
  static const igClientSecret = "0158115faa9f04414015b45c1b9d451f";
  static const igRedirectURI = "https://www.google.com/";

  // static LoginResponse? loginResponse;
  // static Color blueColor = Colors.blue;
  // static Color darkNavyBlue = Color(0xFF1B263B);
  // static Color lightNavyBlue = Color(0xFF2D4064);
  // static Color silverColor = Color(0xFF778DA9);
  static List childId = [];
  static void showSnackbar({String? msg}) {
    Get.snackbar("", "",
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(milliseconds: 1000),
        backgroundColor: const Color(0xFFFFFFFF),
        padding: const EdgeInsets.only(top: 20),
        borderRadius: 0,
        margin: const EdgeInsets.all(0),
        titleText: Center(
          child: Text(
            msg.toString(),
            // style: textWhiteStyle(),
            textAlign: TextAlign.center,
          ),
        ));
  }

  static Future getCountryCode() async {
    String? countryCode;
    try {
      await FlutterSimCountryCode.simCountryCode.then((value) {
        countryCode = value;
        print("locale ${countryCode}");
        if (countryCode?.isEmpty == true) {
          countryCode = Get.deviceLocale?.countryCode.toString();
          print("locale ${countryCode}");
        }
      });
    } on PlatformException {
      countryCode = Get.deviceLocale?.countryCode.toString();
    }
    print("countryCode ${countryCode}");
    return countryCode;
  }

  static void showSnackbarlong({String? msg}) {
    Get.snackbar("", "",
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 10),
        backgroundColor: const Color(0xFFFFFFFF),
        padding: const EdgeInsets.only(top: 20),
        borderRadius: 0,
        margin: const EdgeInsets.all(0),
        titleText: Center(
          child: Text(
            msg.toString(),
            // style: textWhiteStyle(),
            textAlign: TextAlign.center,
          ),
        ));
  }

  static Future<bool> applicationExit() async {
    if (_lastQuitTime == null ||
        DateTime.now().difference(_lastQuitTime!).inSeconds > 1) {
      _lastQuitTime = DateTime.now();
      Constant.showSnackbar(msg: "Press back to exit");

      return false;
    } else {
      SystemNavigator.pop();
      return true;
    }
  }

  // static List<GetPage<dynamic>>? path() {
  //   return [
  //     GetPage(
  //         name: "/",
  //         page: () => WelcomePage(),
  //         transition: Transition.leftToRight),
  //     GetPage(
  //         name: "/LoginScreen",
  //         page: () => LoginScreen(),
  //         transition: Transition.fade),
  //     GetPage(
  //         name: "/OTPVerification",
  //         page: () => OTPVerification(),
  //         transition: Transition.fadeIn),
  //     // // //LoginScreen OTPVerification LoginActivities AboutSlice TermCondition  Privacy_Policy AboutUSSlice

  //     GetPage(
  //         name: "/Privacy_Policy",
  //         page: () => Privacy_Policy(),
  //         transition: Transition.fade),

  //     GetPage(
  //         name: "/AboutUSSlice",
  //         page: () => AboutUSSlice(),
  //         transition: Transition.fade),

  //     GetPage(
  //         name: "/TermCondition",
  //         page: () => TermCondition(),
  //         transition: Transition.fade),
  //     GetPage(
  //         name: "/AboutSlice",
  //         page: () => AboutSlice(),
  //         transition: Transition.fade),
  //     GetPage(
  //         name: "/OnboardingScreen",
  //         page: () => OnboardingScreen(),
  //         transition: Transition.zoom),
  //     GetPage(
  //         name: "/ForgotPassword",
  //         page: () => ForgotPassword(),
  //         transition: Transition.fade),
  //     GetPage(
  //         name: "/RegistrationForm",
  //         page: () => RegistrationForm(),
  //         transition: Transition.fade),
  //     GetPage(
  //         name: "/PasswordVerification",
  //         page: () => PasswordVerification(),
  //         transition: Transition.fade),
  //     GetPage(
  //         name: "/HomePage",
  //         page: () => HomePage(),
  //         transition: Transition.noTransition,
  //         transitionDuration: Duration(milliseconds: 0)),
  //     GetPage(
  //       name: "/Balance",
  //       page: () => Balance(),
  //       transitionDuration: Duration(milliseconds: 0),
  //       transition: Transition.noTransition,
  //     ),
  //     GetPage(
  //       name: "/WithdrawFund",
  //       page: () => WithdrawFund(),
  //       transition: Transition.leftToRight,
  //     ),
  //     GetPage(
  //       name: "/WithdrawRequestStatus",
  //       page: () => WithdrawRequestStatus(),
  //       transition: Transition.leftToRight,
  //     ),
  //     GetPage(
  //       name: "/AddFund",
  //       page: () => AddFund(),
  //       transition: Transition.leftToRight,
  //     ),
  //     //MyOrders
  //     GetPage(
  //       name: "/Payment",
  //       page: () => Payment(),
  //       transition: Transition.leftToRight,
  //     ),
  //     GetPage(
  //       name: "/BankTransfered",
  //       page: () => BankTransfered(),
  //       transition: Transition.leftToRight,
  //     ), //AboutUs TransferToken
  //     GetPage(
  //       name: "/TransferToken",
  //       page: () => TransferToken(),
  //       transition: Transition.leftToRight,
  //     ),
  //     GetPage(
  //       name: "/ShareToken",
  //       page: () => ShareToken(),
  //       transition: Transition.leftToRight,
  //     ), //ContactUs //TransferedToken
  //     GetPage(
  //       name: "/TransferedToken",
  //       page: () => TransferedToken(),
  //       transition: Transition.leftToRight,
  //     ),
  //     GetPage(
  //       name: "/BuyToken",
  //       page: () => BuyToken(),
  //       transition: Transition.leftToRight,
  //     ), //Faqt SellToken
  //     GetPage(
  //       name: "/SellToken",
  //       page: () => SellToken(),
  //       transition: Transition.leftToRight,
  //     ),
  //     GetPage(
  //       name: "/Profile",
  //       page: () => Profile(),
  //       transitionDuration: Duration(milliseconds: 0),
  //       transition: Transition.noTransition,
  //     ),
  //     GetPage(
  //       name: "/HomeScreen",
  //       page: () => HomeScreen(),
  //       transitionDuration: Duration(milliseconds: 0),
  //       transition: Transition.noTransition,
  //     ),

  //     //TermCondition //HowItWorks
  //     // GetPage(
  //     //   name: "/VerifyOTP",
  //     //   page: () => VerifyOTP(),
  //     // ),
  //     GetPage(
  //       name: "/AccountSetting",
  //       page: () => AccountSetting(),
  //       transition: Transition.leftToRight,
  //     ),
  //     GetPage(
  //       name: "/KYCDocumentVerification",
  //       page: () => KYCDocumentVerification(),
  //       transition: Transition.leftToRight,
  //     ), //KYCDocumentResubmitVerification
  //     GetPage(
  //       name: "/KYCDocumentResubmitVerification",
  //       page: () => KYCDocumentResubmitVerification(),
  //       transition: Transition.leftToRight,
  //     ),
  //     GetPage(
  //       name: "/BankAccount",
  //       page: () => BankAccount(),
  //       transition: Transition.fadeIn,
  //     ),
  //     GetPage(
  //       name: "/Security",
  //       page: () => Security(),
  //       transition: Transition.leftToRight,
  //     ),
  //     GetPage(
  //       name: "/ChangePassword",
  //       page: () => ChangePassword(),
  //       transition: Transition.fadeIn,
  //     ),
  //     GetPage(
  //       name: "/ChangePassword",
  //       page: () => ChangePassword(),
  //       transition: Transition.fadeIn,
  //     ),
  //     GetPage(
  //       name: "/LoginActivities",
  //       page: () => LoginActivities(),
  //       transition: Transition.fade, //LoginActivities
  //     ),
  //     GetPage(
  //       name: "/ConfirmSecurityEnablePin",
  //       page: () => ConfirmSecurityEnablePin(),
  //       transition: Transition.fade,
  //     ),
  //     GetPage(
  //       name: "/SecurityEnablePin",
  //       page: () => SecurityEnablePin(),
  //       transition: Transition.fade,
  //     ),
  //     GetPage(
  //       name: "/FeedbackSuggestion",
  //       page: () => FeedbackSuggestion(),
  //       transition: Transition.leftToRight,
  //     ) //Invoice
  //     // ,
  //     // GetPage(
  //     //   name: "/Invoice",
  //     //   page: () => Invoice(),
  //     //   transition: Transition.rightToLeft,
  //     // )
  //   ];
  // }

  static Widget iosLoader() {
    return Center(
      child: CircularProgressIndicator.adaptive(
        //color: Color(0xFF4B77C9),
        backgroundColor: Colors.blue.shade400,
      ),
    );
  }

  // static Widget androidLoader() {
  //   return Center(
  //     child: CircularProgressIndicator(
  //       color: Constant.lightNavyBlue,
  //       backgroundColor: Colors.blue.shade400,
  //     ),
  //   );
  // }

}

// // ignore: non_constant_identifier_names
Widget Dialogue(var msg) {
  return Container(
    child: Column(
      children: [
        const Image(
          image: AssetImage("assets/Images/logo.png"),
          height: 40,
          width: 40,
        ),
        const SizedBox(
          height: 10,
        ),
        Text(
          "Your $msg round 1 dispute letter has been emailed to example@gmail.com",
          textAlign: TextAlign.center,
          style: const TextStyle(
            letterSpacing: 1,
            color: Color(0xFF2D4064),
          ),
        )
      ],
    ),
  );
}

Widget bottomAppBar(var index) {
  print("object $index");
  return BottomNavigationBar(
      currentIndex: index,
      elevation: 10,
      backgroundColor: Colors.white,
      selectedIconTheme: const IconThemeData(color: Colors.blue),
      selectedLabelStyle: const TextStyle(
        color: Color(0xFF818181),
        fontFamily: "Montserrat",
        fontWeight: FontWeight.w400,
        letterSpacing: 1,
      ),
      onTap: (indexing) {
        if (indexing == 0) {
          print("UserTimeline $indexing");
          Get.offAllNamed("/UserTimeline");
        } else if (indexing == 1) {
          print("HomePage");
          Get.offAllNamed("/HomePage");
        } else {
          print("ProfilePage");
          Get.to(() => USerProfile(), transition: Transition.noTransition);
//          Get.to(USerProfile());
        }
      },
      items: const [
        BottomNavigationBarItem(
            activeIcon: Image(
                color: Colors.blue,
                height: 20,
                image: AssetImage("assets/images/Timeline.png")),
            icon: Image(
                height: 20, image: AssetImage("assets/images/Timeline.png")),
            label: "Growth Records"),
        BottomNavigationBarItem(
            activeIcon: Image(
                height: 40,
                // color: Colors.blue,
                image: AssetImage("assets/images/HomepageActive.png")),
            icon: Image(
                height: 40,
                image: AssetImage("assets/images/HomepageInActive.png")),
            label: "dynamic"),
        BottomNavigationBarItem(
            activeIcon: Image(
                height: 20,
                color: Colors.blue,
                image: AssetImage("assets/images/Profile.png")),
            icon: Image(
                height: 20, image: AssetImage("assets/images/Profile.png")),
            label: "me"),
      ]);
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

//sign up with google Section

// Future<void> signupdata() async {
//   final GoogleSignIn googleSignIn = GoogleSignIn();
//   log(googleSignIn.clientId.toString());
//   final GoogleSignInAccount? googleSignInAccount =
//       await googleSignIn.signIn();
//   log(googleSignIn.currentUser?.email.toString() ?? "aman");
//   if (googleSignInAccount != null) {
//     final GoogleSignInAuthentication googleSignInAuthentication =
//         await googleSignInAccount.authentication;
//     final AuthCredential authCredential = GoogleAuthProvider.credential(
//         idToken: googleSignInAuthentication.idToken,
//         accessToken: googleSignInAuthentication.accessToken);

//     // Getting users credential
//     UserCredential result = await auth.signInWithCredential(authCredential);
//     User user = result.user!;
//   }
// }

Future<UserCredential> signInWithGoogle() async {
  // Trigger the authentication flow
  await googleSignIn.signOut();
  final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
  // _handleGetContact(googleUser!);
  // Obtain the auth details from the request
  final GoogleSignInAuthentication? googleAuth =
      await googleUser?.authentication;

  // Create a new credential
  final credential = GoogleAuthProvider.credential(
    accessToken: googleAuth?.accessToken,
    idToken: googleAuth?.idToken,
  );

  // Once signed in, return the UserCredential

  return await FirebaseAuth.instance.signInWithCredential(credential);
}

// String? _pickFirstNamedContact(Map<String, dynamic> data) {
//   final List<dynamic>? connections = data['connections'] as List<dynamic>?;
//   final Map<String, dynamic>? contact = connections?.firstWhere(
//     (dynamic contact) => contact['names'] != null,
//     orElse: () => null,
//   ) as Map<String, dynamic>?;
//   if (contact != null) {
//     final Map<String, dynamic>? name = contact['names'].firstWhere(
//       (dynamic name) => name['displayName'] != null,
//       orElse: () => null,
//     ) as Map<String, dynamic>?;
//     if (name != null) {
//       return name['displayName'] as String?;
//     }
//   }
//   return null;
// }

// Future<void> _handleGetContact(GoogleSignInAccount user) async {
//   // setState(() {
//   //   _contactText = 'Loading contact info...';
//   // });
//   final http.Response response = await http.get(
//     Uri.parse('https://people.googleapis.com/v1/people/me/connections'
//         '?requestMask.includeField=person.names'),
//     headers: await user.authHeaders,
//   );
//   if (response.statusCode != 200) {
//     // setState(() {
//     //   _contactText = 'People API gave a ${response.statusCode} '
//     //       'response. Check logs for details.';
//     // });
//     print('People API ${response.statusCode} response: ${response.body}');
//     return;
//   }
//   final Map<String, dynamic> data =
//       json.decode(response.body) as Map<String, dynamic>;
//   final String? namedContact = _pickFirstNamedContact(data);
//   log(data.toString());
//   // setState(() {
//   //   if (namedContact != null) {
//   //     _contactText = 'I see you know $namedContact!';
//   //   } else {
//   //     _contactText = 'No contacts to display.';
//   //   }
//   // });
// }

Future<UserCredential?> handleSignIn(var loader) async {
  try {
    return await signInWithGoogle();
    //await _googleSignIn.signIn();
  } catch (error) {
    Loader.hideLoader(loader!);
    log(error.toString());
  }
  return null;
}

// Future<void> _handleSignOut() => _googleSignIn.disconnect();
// Widget _buildBody() {
//   final GoogleSignInAccount? user = _currentUser;
//   if (user != null) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.spaceAround,
//       children: <Widget>[
//         ListTile(
//           leading: GoogleUserCircleAvatar(
//             identity: user,
//           ),
//           title: Text(user.displayName ?? ''),
//           subtitle: Text(user.email),
//         ),
//         const Text('Signed in successfully.'),
//         Text(_contactText),
//         ElevatedButton(
//           onPressed: _handleSignOut,
//           child: const Text('SIGN OUT'),
//         ),
//         ElevatedButton(
//           child: const Text('REFRESH'),
//           onPressed: () => _handleGetContact(user),
//         ),
//       ],
//     );
//   } else {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.spaceAround,
//       children: <Widget>[
//         const Text('You are not currently signed in.'),
//         ElevatedButton(
//           onPressed: _handleSignIn,
//           child: const Text('SIGN IN'),
//         ),
//       ],
//     );
//   }
// }

//SignUp With Facebook

//6263466681

Future<UserCredential?> signInWithFacebook() async {
  try {
    final LoginResult result = await FacebookAuth.instance.login(
        permissions: const ['openid', 'email', 'public_profile'],
        loginBehavior: LoginBehavior.nativeWithFallback);

    // log(result.accessToken?.toJson().toString() ?? "");

    // log(result.message.toString());
    switch (result.status) {
      case LoginStatus.success:
        print(
            "result.status.toString() ${result.accessToken!.toJson().toString()}");

        final AuthCredential facebookCredential =
            FacebookAuthProvider.credential(result.accessToken!.token);

        print("result ${facebookCredential.toString()} ");
        final userCredential = await FirebaseAuth.instance
            .signInWithCredential(facebookCredential);

        //  log("--------");
        //  log(facebookCredential.toString());
        //  log("--------");
        print("userCredential :${userCredential}");
        return userCredential;

      // return Resource(status: Status.Success);
      case LoginStatus.cancelled:
        Constant.showSnackbar(msg: "cancelled");
        log("----cancelled----");
        break;
      //return Resource(status: Status.Cancelled);
      case LoginStatus.failed:
        log("----failed----");
        Constant.showSnackbar(msg: "failed");
        break;
      //return Resource(status: Status.Error);
      default:
        log("----null----");
        return null;
    }
  } on FirebaseAuthException catch (e) {
    //print("e :- e${user.toString()}");
    Constant.showSnackbar(
        msg: "This email ${e.email.toString()} is already registered ");
    log(e.message.toString());

    log('This email ${e.email.toString()} is already registered');
  }
  return null;
}

//SignUp With Instagram
loginAndGetData(var loader) {
  var detail;
  try {
    _igApi.authenticate().then((value) async {
      Loader.hideLoader(loader!);
      var data = value;

      simpleAuth.OAuthAccount oAuthAccount = data as simpleAuth.OAuthAccount;
      log(oAuthAccount.token.toString());

      // var data = jsonDecode(value.toString());
      final queryParameters = {
        "fields": "username,id,account_type,media_count",
        "access_token": oAuthAccount.token.toString(),
      };
      final uri = Uri.https('graph.instagram.com', '/me', queryParameters);
      final response = await http.get(uri);
      log(response.body.toString());
      detail = jsonDecode(response.body);
      log(detail.toString());
    });
  } catch (e) {
    print(e.toString());
    Loader.hideLoader(loader!);
  }
}

File fileFromDocsDir(String filename) {
  //log("filename $filename  and appDocsDir!.path ${appDocsDir!.path}");
  String pathName = path.join(
      appDocsDir!.path, filename.toString().split("/").last.toString());
  return File(pathName);
}

NetworkToFileImage getImages(var url) {
  print(url);
  // if (url.toString().endsWith("mp4")) {
  //   return getVideo(url.toString());
  // } else
  //   // log(url.toString());
  return NetworkToFileImage(
    url: "${url}",
    file: fileFromDocsDir("${url.toString()}"),
    debug: true,
  );
}

Widget drawer(MyController controller) {
  return Container(
    decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
            // topRight: Radius.circular(60),
            )),
    width: Get.width * 0.6,
    child: Column(
      children: [
        Container(
            // height: 100,
            //color: Colors.red,

            margin: const EdgeInsets.only(top: 40),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                        //  color: Colors.green,
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        height: 30,
                        width: 30,
                        child: const Image(
                          image: AssetImage("assets/images/SwitchBaby.png"),
                        )),
                    Expanded(
                      flex: 2,
                      child: Container(
                        // color: Colors.purple,
                        child: const Text(
                          "Switch Baby",
                          style: TextStyle(
                              color: Color(0xFF6790D3),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                              fontSize: 20),
                          textAlign: TextAlign.left,
                        ),
                      ),
                    )
                  ],
                ),
                // Container(
                //   padding: const EdgeInsets.all(5),
                //   color: const Color(0xFF0466C8),
                //   alignment: Alignment.center,
                //   child: const Text(
                //     "Leader",
                //     style: TextStyle(
                //         fontSize: 20, letterSpacing: 1, color: Colors.white),
                //     textAlign: TextAlign.left,
                //   ),
                // ),
              ],
            )),

        //have to use Reorable flutter package for reorder widget list ..
        Expanded(child: Obx(() {
          return ListView.separated(
              padding: const EdgeInsets.all(0),
              itemBuilder: (cnt, index) {
                return ListTile(
                  onTap: (() {
                    print(controller
                        .userChildrens.value.userChildrens?[index].childs_id
                        .toString());
                    Shared.get().then((sharedPreference) {
                      sharedPreference.setString("childName",
                          "${controller.userChildrens.value.userChildrens?[index].name.toString() ?? ""}");
                      sharedPreference.setString("childId",
                          "${controller.userChildrens.value.userChildrens?[index].childs_id.toString() ?? ""}");

                      sharedPreference.setString("type",
                          "${controller.userChildrens.value.userChildrens?[index].type.toString() ?? ""}");

                      Shared.pref?.setString("id",
                          "${controller.userChildrens.value.userChildrens?[index].id.toString()}");
                      Shared.pref?.setString("icon",
                          "${controller.userChildrens.value.userChildrens?[index].icon.toString()}");
                      Shared.pref?.setBool(
                          "permission",
                          controller.userChildrens.value.userChildrens![index]
                              .edit_option);
                    }).then((value) {
                      print(
                          "id of child is : ${Shared.pref?.getString("childId")}");
                      Get.offAllNamed("/UserTimeline", parameters: {
                        "getAlbumById": "${Shared.pref?.getString("childId")}"
                      });
                    });
                  }),
                  minVerticalPadding: 0,
                  visualDensity: VisualDensity.comfortable,
                  minLeadingWidth: 10,
                  horizontalTitleGap: 10,
                  leading: CircleAvatar(
                    backgroundColor: Colors.transparent,
                    foregroundImage: getImages(controller
                        .userChildrens.value.userChildrens?[index].icon),
                  ),
                  title: Text(
                    controller.userChildrens.value.userChildrens?[index].name
                            .toString() ??
                        ".....",
                    maxLines: 1,
                    style: const TextStyle(
                      color: Color(0xFF818181),
                      fontFamily: "Montserrat",
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    "${controller.userChildrens.value.userChildrens?[index].old_birth_date.toString()}",
                  ),
                  trailing: Visibility(
                    visible: controller.userChildrens.value
                            .userChildrens?[index].isPremium !=
                        'free',
                    child: Image(
                      image: AssetImage("assets/images/premium.png"),
                      height: 20,
                    ),
                  ),
                );
              },
              separatorBuilder: (cnt, index) {
                return const Divider(
                  color: Color(0xFFDCDCDC),
                  height: 0.5,
                  thickness: 0.9,
                );
              },
              itemCount:
                  controller.userChildrens.value.userChildrens?.length ?? 0);
        })),
        ListTile(
          onTap: (() {
            Get.offAllNamed("/UserTimeline",
                parameters: {"SearchUser": "SearchUser"});
          }),
          minVerticalPadding: 0,
          visualDensity: VisualDensity.comfortable,
          minLeadingWidth: 10,
          horizontalTitleGap: 10,
          leading: const Image(
            image: AssetImage("assets/images/Search.png"),
            height: 40,
          ),
          title: const Text(
            "Add someone else album",
            style: TextStyle(
              color: Color(0xFF6790D3),
              fontFamily: "Montserrat",
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        ListTile(
          onTap: (() {
            Get.toNamed("/AddAlbumChildPet");
          }),
          minVerticalPadding: 0,
          visualDensity: VisualDensity.comfortable,
          minLeadingWidth: 10,
          horizontalTitleGap: 10,
          leading: const Image(
            image: AssetImage("assets/images/AddAlbum.png"),
            height: 40,
          ),
          title: const Text(
            "Add album",
            style: TextStyle(
              color: Color(0xFF6790D3),
              fontFamily: "Montserrat",
              fontWeight: FontWeight.w600,
            ),
          ),
        )
      ],
    ),
  );
}

//Twitter Section :-
class Resource {
  final Status status;
  Resource({required this.status});
}

enum Status { Success, Error, Cancelled }

//+1202 51061667
Future<Resource?> signInWithTwitter() async {
  final twitterLogin = TwitterLogin(
    apiKey: "TJJ5O33tCEKDirwuGtGIBfCf3",
    apiSecretKey: "s5CO2ooob8oQst9ZQKWMK9nDLnD9IC7cDd5GhRHMQoaS0dHRrg",
    redirectURI:
        "https://littlest-family-album.firebaseapp.com/__/auth/handler",
  );
  print("Credential ${twitterLogin.apiKey.toString()}");

  final authResult = await twitterLogin.loginV2();

  print("authResult ${authResult.toString()}");
  print("errorMessage ${authResult.errorMessage.toString()}");

  print("authToken ${authResult.authToken.toString()}");
  print("authTokenSecret ${authResult.authTokenSecret.toString()}");

  print("status ${authResult.status.toString()}");
  switch (authResult.status) {
    case TwitterLoginStatus.loggedIn:
      final AuthCredential twitterAuthCredential =
          TwitterAuthProvider.credential(
              accessToken: authResult.authToken!,
              secret: authResult.authTokenSecret!);
      print("twitter : - ${twitterAuthCredential.asMap().toString()}");
      final userCredential = await FirebaseAuth.instance
          .signInWithCredential(twitterAuthCredential);
      print(
          "userCredential : - ${userCredential.additionalUserInfo.toString()}");
      return Resource(status: Status.Success);
    case TwitterLoginStatus.cancelledByUser:
      return Resource(status: Status.Success);
    case TwitterLoginStatus.error:
      return Resource(status: Status.Error);
    default:
      return null;
  }
}
