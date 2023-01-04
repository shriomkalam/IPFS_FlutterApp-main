import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:background_fetch/background_fetch.dart';
import 'package:dart_ipify/dart_ipify.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ffmpeg/flutter_ffmpeg.dart';
import 'package:get/get.dart';
import 'package:network_to_file_image/network_to_file_image.dart';
import 'package:permission_handler/permission_handler.dart';

import '../Api_Repository/ApiRepository.dart';
import '../Constant/ConstantDetail.dart';
import '../StateManagement/MyController.dart';
import '../TimelineUser/UsersChildAlbums/UserChildAlbum.dart';
import '../UserProfile/UserProfileResponse.dart';
import '../main.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({Key? key}) : super(key: key);

  @override
  WelcomePageState createState() => WelcomePageState();
}

class WelcomePageState extends State<WelcomePage> {
  MyController controller = Get.put(MyController());
  //StreamSubscription<ConnectivityResult> subscription;

  @override
  void initState() {
    super.initState();
    // Workmanager().registerPeriodicTask(
    //   simplePeriodicTask,
    //   simplePeriodicTask,
    //   frequency: Duration(minutes: 15),
    //   initialDelay: Duration(seconds: 10),
    // );
    print(
        'A new onMessageOpenedApp event was published! message init state comes}');

    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      print(
          'A new onMessageOpenedApp event was published! message ${message?.toMap()}');
      // if (message != null) {
      //   Navigator.pushNamed(context, '/message',
      //       arguments: FirebaseMessaging.instance.getInitialMessage());
      // }
    });

    FirebaseMessaging.onMessage.listen(showFlutterNotification);

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      if (message.notification != null) {
        print(
            'A new onMessageOpenedApp event was published! A new onMessageOpenedApp event was published! ${message.toMap()}');

        Get.toNamed("/HomePage");
      }

      // Navigator.pushNamed(context, '/message',
      //     arguments: MessageArguments(message, true));
    });
    navigateUser();
  }

  Future<bool> _promptPermissionSetting() async {
    // &&
//            await Permission.manageExternalStorage.request().isGranted

    final deviceInfoPlugin = DeviceInfoPlugin();
    final String ipv4json;
    var map;
    try {
      ipv4json = await Ipify.ipv4(format: Format.TEXT);

      if (Platform.isAndroid) {
        final deviceInfo = await deviceInfoPlugin.androidInfo;
        map = deviceInfo.toMap();
        log("device information ${map.toString()}");
      } else if (Platform.isIOS) {
        final deviceInfo = await deviceInfoPlugin.iosInfo;
        map = deviceInfo.toMap();
      }
    } catch (e) {
      if (e == null) {}
    }

    if (Platform.isIOS &&
                await Permission.storage.request().isGranted &&
                await Permission.photos.request().isGranted ||
            int.parse(map['version']['release'].toString()) <= 10
        ? (Platform.isAndroid && await Permission.storage.request().isGranted)
        : (Platform.isAndroid &&
            await Permission.storage.request().isGranted &&
            await Permission.manageExternalStorage.request().isGranted)) {
      return true;
    }
    return _promptPermissionSetting();
  }

  void getUserProfile() {
    Future.delayed(Duration(milliseconds: 50)).then((value) {
      controller.updateuserProfileRespons(null);
    });
    ApiRepository().getUserProfile().then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        log("userprofile details ${jsonData}");

        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            UserProfileResponse userProfileResponse =
                UserProfileResponse.fromJson(jsonData);
            controller.updateuserProfileRespons(userProfileResponse);
            // controller.updateuserchildLetters(childLetter);

          } else {}
        }
      } else {}
    });
  }

  void navigateUser() {
    log("userProfile user ${Shared.pref?.getBool("userProfile")}");
    if ((Shared.pref?.getBool("login") == true)) {
      getUserProfile();
    }

    getDeviceInformation();

    Timer(const Duration(seconds: 3), () {
      _promptPermissionSetting().then((value) {
        print("Permissiong checked $value ");
        BackgroundFetch.scheduleTask(TaskConfig(
                enableHeadless: true,
                stopOnTerminate: false,
                requiresStorageNotLow: true,
                startOnBoot: true,
                requiredNetworkType: NetworkType.ANY,
                requiresNetworkConnectivity: true,
                taskId: "com.transistorsoft.customtask",
                delay: 60000 // <-- milliseconds
                ))
            .then((value) => {print("value of this task $value")});
        Shared.get().then((sharedPreference) {
          if (sharedPreference.getBool("login") != null) {
            (sharedPreference.getBool("login") == true)
                ? (sharedPreference.getBool("userProfile") == true)
                    ? (sharedPreference.getBool("Child") == true)
                        ? Get.offAllNamed(
                            "/UserTimeline") // Get.offAllNamed("/HomePage")
                        : Get.offAllNamed("/AddChild")
                    : Get.offAllNamed("/USerProfileDetail")
                : Get.toNamed("/WelcomeUser");
          } else {
            Get.toNamed("/WelcomeUser");
          }
        });
      });
    });
  }

  void getAcceptInvitationLink(var modal) {
    log(" request ${modal.toString()}");
    ApiRepository().invitationAccept(modal).then((value) {
      if (value != null) {
        log("request ${value.toString()}");
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          //  Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
          } else {
            // Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        //Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void getDeviceInformation() async {
    final deviceInfoPlugin = DeviceInfoPlugin();
    final String ipv4json;
    try {
      ipv4json = await Ipify.ipv4(format: Format.TEXT);

      if (Platform.isAndroid) {
        final deviceInfo = await deviceInfoPlugin.androidInfo;
        final map = deviceInfo.toMap();

        getAcceptInvitationLink({
          "deviceName": "Android ${map['version']['release']}", //
          "deviceModel": "${map['model']}",
          "userIp": ipv4json.toString()
        });
      } else if (Platform.isIOS) {
        final deviceInfo = await deviceInfoPlugin.iosInfo;
        final map = deviceInfo.toMap();
        // log(map.toString());
        getAcceptInvitationLink({
          "deviceName": "${map['systemName']} ${map['systemVersion']} ", //
          "deviceModel": "${map['model']}",
          "userIp": ipv4json.toString()
        });
      }
    } catch (e) {
      if (e == null) {}
    }
  }

  @override
  void dispose() {
    //subscription.cancel();
    super.dispose();
  }

  NetworkToFileImage getImagesWidget(var url) {
    try {
      return NetworkToFileImage(
        url: "${url}",
        file: fileFromDocsDir("${url.toString()}"),
        debug: true,
      );
    } catch (e) {
      print("error $e");
      return NetworkToFileImage(
        url: "",
        debug: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SizedBox(
            height: Get.height,
            width: Get.width,
            // color: Colors.red,
            child: Shared.pref?.getString("randomImage") == null
                ? Image(
                    image: AssetImage("assets/images/WelcomePage1.png"),
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.high,
                  )
                : Column(
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height * 0.84,
                        decoration: BoxDecoration(
                            //  color: Colors.red,

                            ),
                        child: Image(
                          image: getImagesWidget(
                              Shared.pref?.getString("randomImage").toString()),
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.high,
                          errorBuilder: (e, f, g) {
                            return SizedBox();
                          },
                        ),
                      ),
                      ListTile(
                        horizontalTitleGap: 5,
                        subtitle: Text(
                          "Moment's",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Color(0xFF6790D3),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1,
                              fontSize: 22),
                        ),
                        leading: Image(
                          image: AssetImage("assets/images/AppIcon.png"),
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.high,
                        ),
                        title: Text(
                          "Littlest Precious Family Album",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Color(0xFF6790D3),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1,
                              fontSize: 18),
                        ),
                      )
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
