import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:isolate';
import 'dart:ui';
import 'package:background_fetch/background_fetch.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_sim_country_code/flutter_sim_country_code.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Api_Repository/ApiRepository.dart';
import 'Auth/Login/ForgotPassword/ForgotPassword.dart';
import 'Auth/Login/Login.dart';
import 'Auth/Login/SignUp/SignUp.dart';
import 'Auth/Login/UserDetail.dart';
import 'BackgroundServices/ShortVideoGenerate.dart';
import 'Constant/ConstantDetail.dart';
import 'Favorites/BYTagFavoritesNotUseAtThisTime.dart';
import 'HelpDesk/HelpDesk.dart';
import 'Homepage/AllUSerAlbumComments/Album.dart';
import 'Homepage/AllUserAlbumImages/AlbumImages.dart';
import 'Homepage/AllUserAlbumImages/AlbumParticularImage/AlbumParticularComments/ParticularImageVideoComments.dart';
import 'Homepage/AllUserAlbumImages/AlbumParticularImage/AlbumParticularImage.dart';
import 'Homepage/DynamicSection/AlbumContent.dart';
import 'Homepage/DynamicSection/Homepage.dart';
import 'Homepage/DynamicSection/JournalView.dart';
import 'Homepage/DynamicSection/ParticularAlbum.dart';
import 'Homepage/DynamicSection/StoryView/StoryView.dart';
import 'Homepage/DynamicSection/UploadShortVideo.dart';
import 'Homepage/DynamicSection/UploadShortVideoWithMultichild.dart';
import 'Homepage/DynamicSection/UserDetail/FollowRequest.dart';
import 'Homepage/ShortVideoSection/GalleryMultiImages.dart';
import 'Homepage/ShortVideoSection/MusicLibrary/MusicLibrary.dart';
import 'TimelineUser/AddAlbum/AddAlbum.dart';
import 'TimelineUser/AddAlbum/PreviewImagesAndVideos/PreviewAlbum.dart';
import 'TimelineUser/AddAlbumChildPet/AddAlbumChildPet.dart';
import 'TimelineUser/AddChild/AddChild.dart';
import 'TimelineUser/AddPet/AddPetChild.dart';
import 'TimelineUser/AlbumImages/AlbumImages.dart';
import 'TimelineUser/AlbumImages/AlbumParticularImage/AlbumParticularImage.dart';
import 'TimelineUser/AlbumImages/MoveCopyContent/MoveCopyContent.dart';
import 'TimelineUser/AlbumImages/MoveCopyMultiContent/MultiCopyMoveContent.dart';
import 'TimelineUser/AllAlbums/AllAlbums.dart';
import 'TimelineUser/BatchMoveCopyAlbums/BatchMoveCopy.dart';
import 'TimelineUser/ChildrenProfile/ChildProfileEdit.dart';
import 'TimelineUser/ChildrenProfile/ChildProfileView.dart';
import 'TimelineUser/ChildrenProfile/ChildrenProfile.dart';
import 'TimelineUser/ChildrenProfile/CreateGroup.dart';
import 'TimelineUser/ChildrenProfile/Invite.dart';
import 'TimelineUser/ChildrenProfile/MoreSetting/MoreSetting.dart';
import 'TimelineUser/ChildrenProfile/MoreSetting/Storage/StoragePlan.dart';
import 'TimelineUser/ChildrenProfile/MoreSetting/Storage/Transaction.dart';
import 'TimelineUser/FavoriteAlbums/AllFavouritesAlbums.dart';
import 'TimelineUser/FavoriteAlbums/FavouriteAlbumsContent.dart';
import 'TimelineUser/Journal/AddJournal.dart';
import 'TimelineUser/Journal/EditJournal/JournalEdit.dart';
import 'TimelineUser/Journal/GalleryWithImage/GalleryWithImage.dart';
import 'TimelineUser/Journal/GalleryWithVideo/GalleryWithVideo.dart';
import 'TimelineUser/Journal/JournalDisplayAndEdit/JournalDisplayAndEdit.dart';
import 'TimelineUser/Journal/JournalDisplayAndEdit/PreviewImageAndVideo.dart';
import 'TimelineUser/Journal/SelectChildAndVisiblity.dart';
//import 'TimelineUser/Letter/AddJournal.dart';
import 'TimelineUser/Letter/AddLetter.dart';
import 'TimelineUser/Letter/EditLetter/LetterEdit.dart';
import 'TimelineUser/TimeCapsule/LetterView.dart';
import 'TimelineUser/TimeCapsule/Letters.dart';
import 'TimelineUser/UserTimeline.dart';
import 'TimelineUser/uploadAlbum/PreviewImageAndVideo/PreviewImageAndVideo.dart';
import 'TimelineUser/uploadAlbum/SelectMultiChild/UploadAlbumChilds.dart';
import 'TimelineUser/uploadAlbum/uploadAlbum.dart';
import 'UserProfile/EditProfile/ProfileEdit.dart';
import 'UserProfile/Followers/Followers.dart';
import 'UserProfile/Followers/RequestForChilds.dart';
import 'UserProfile/Profile/ProfileShow.dart';
import 'WelcomeScreen/WelcomePage.dart';
import 'WelcomeScreen/WelcomePage2.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClien(SecurityContext context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

// [Android-only] This "Headless Task" is run when the Android app
// is terminated with enableHeadless: true
void backgroundFetchHeadlessTask(HeadlessTask task) async {
  String taskId = task.taskId;
  bool isTimeout = task.timeout;
  if (isTimeout) {
    // This task has exceeded its allowed running-time.
    // You must stop what you're doing and immediately .finish(taskId)
    print("[BackgroundFetch] Headless task timed-out: $taskId");
    BackgroundFetch.finish(taskId);
    return;
  }
  print('[BackgroundFetch] Headless event received.');
  // Do your work here...
  BackgroundFetch.finish(taskId);
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: FirebaseOptions(
        apiKey: "AIzaSyDOwrA5YyW1_vbvM6sEbvhQPO1DnRnbvVo",
        appId: "1:496916947759:android:ccae4f4a20fadab04cf7da",
        messagingSenderId: "496916947759",
        projectId: "littlest-family-album"),
  );
  await setupFlutterNotifications();

  //showFlutterNotification(message);
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  print('Handling a background message ${message.toMap()}');
}

/// Create a [AndroidNotificationChannel] for heads up notifications
late AndroidNotificationChannel channel;

bool isFlutterLocalNotificationsInitialized = false;

Future<void> setupFlutterNotifications() async {
  if (isFlutterLocalNotificationsInitialized) {
    return;
  }
  channel = const AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    description: '', // description
    playSound: true,
    showBadge: true,
    enableLights: true,

    importance: Importance.high,
    enableVibration: true,
  );
  flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  /// Create an Android Notification Channel.
  ///
  /// We use this channel in the `AndroidManifest.xml` file to override the
  /// default FCM channel to enable heads up notifications.
  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);

  /// Update the iOS foreground notification presentation options to allow
  /// heads up notifications.

  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );

  isFlutterLocalNotificationsInitialized = true;
}

void showFlutterNotification(RemoteMessage message) {
  // print('Message also contained a notification: ${message.toMap()}');
  // if (message.notification != null) {
  //   print('Message also contained a notification: ${message.toMap()}');
  // }
  RemoteNotification? notification = message.notification;
  AndroidNotification? android = message.notification?.android;
  if (notification != null && android != null && !kIsWeb) {
    flutterLocalNotificationsPlugin.show(
      notification.hashCode,
      notification.title,
      notification.body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          channel.id,
          channel.name,
          channelDescription: channel.description,
          // TODO add a proper drawable resource to android, for now using
          //      one that already exists in example app.
          icon: '@mipmap/ic_launcher',

          playSound: true,
          channelShowBadge: true, category: AndroidNotificationCategory.message,
          fullScreenIntent: true,
          groupAlertBehavior: GroupAlertBehavior.summary,
          setAsGroupSummary: true,
          styleInformation: BigTextStyleInformation(channel.name,
              htmlFormatBigText: true,
              htmlFormatContent: true,
              htmlFormatContentTitle: true,
              htmlFormatTitle: true,
              summaryText: channel.description),
          enableLights: true,
          enableVibration: true,
          importance: Importance.high,
          showProgress: true,
        ),
      ),
    );
  }
}

/// Initialize the [FlutterLocalNotificationsPlugin] package.
late FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;
main(List<String> args) async {
  //String? countryCode;
  WidgetsFlutterBinding.ensureInitialized();
  Shared.pref = await SharedPreferences.getInstance();

  HttpOverrides.global = new MyHttpOverrides();

  appDocsDir = await getApplicationDocumentsDirectory();

  await Firebase.initializeApp(
    options: FirebaseOptions(
        apiKey: "AIzaSyDOwrA5YyW1_vbvM6sEbvhQPO1DnRnbvVo",
        appId: "1:496916947759:android:ccae4f4a20fadab04cf7da",
        messagingSenderId: "496916947759",
        projectId: "littlest-family-album"),
  );
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  await FlutterDownloader.initialize(
    debug: true,
    ignoreSsl: true,
  );

  NotificationSettings requestPermission = await FirebaseMessaging.instance
      .requestPermission(
          alert: true,
          announcement: true,
          badge: true,
          carPlay: true,
          criticalAlert: true,
          provisional: true,
          sound: true);

  String? getToken = await FirebaseMessaging.instance.getToken(
      vapidKey:
          "AAAAc7KO4y8:APA91bETCF8h7FZRPxo22u2gcoAHgQlxp0weaH_VidhZat2YYVQTkjIs3F6_XBG5cxqG3MgqVpfOwDvxt5dJPPZvKTJ7t8AMD0vLLLn4WFWbBJBTgTa9wcEX8KQtwNbH2z-EwKO3dyR-");

  print("requestPermission ${requestPermission}  getToken ${getToken}");

  //print("locale ${countryCode}");
  Shared.pref?.setString("DeviceToken", getToken.toString());
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
  ));
  // Get.put(MyController());
  //Shared.pref.setString("VersionApp", packageInfo.version.toString());
  //Shared.pref
  //  .setString("DeviceType", Platform.isAndroid ? "Android" : "Iphone");
  if (!kIsWeb) {
    await setupFlutterNotifications();
  }

  runApp(FamilyAlbum());
  // runApp(DevicePreview(
  //   enabled: !kReleaseMode,
  //   builder: (context) => const FamilyAlbum(), // Wrap your app
  // ));
  // );
  BackgroundFetch.registerHeadlessTask(backgroundFetchHeadlessTask);
  BackgroundFetch.start().then((int status) {
    print('[BackgroundFetch] start success: $status');
  }).catchError((e) {
    print('[BackgroundFetch] start FAILURE: $e');
  });
}

class FamilyAlbum extends StatefulWidget {
  FamilyAlbum({Key? key}) : super(key: key);
  @pragma('vm:entry-point')
  static void downloadCallback(
      String id, DownloadTaskStatus status, int progress) {
    final SendPort? send =
        IsolateNameServer.lookupPortByName('downloader_send_port');
    send?.send([id, status, progress]);
  }

  @override
  State<FamilyAlbum> createState() => _FamilyAlbumState();
}

class _FamilyAlbumState extends State<FamilyAlbum> {
  ReceivePort _port = ReceivePort();
  // Platform messages are asynchronous, so we initialize in an async method.
  final albumImages = Directory("storage/emulated/0/ShortVideo");
  final littlestShortVideo = Directory("storage/emulated/0/LittlestShortVideo");
  @override
  void initState() {
    super.initState();
    var initializationSettingsAndroid =
        new AndroidInitializationSettings('ic_launcher');
    var initialzationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    var initializationSettings =
        InitializationSettings(android: initialzationSettingsAndroid);
    flutterLocalNotificationsPlugin.initialize(initializationSettings);
    IsolateNameServer.registerPortWithName(
        _port.sendPort, 'downloader_send_port');
    _port.listen((dynamic data) {
      String id = data[0];
      DownloadTaskStatus status = data[1];
      int progress = data[2];
      setState(() {});
    });

    FlutterDownloader.registerCallback(FamilyAlbum.downloadCallback);

    initPlatformState();
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initPlatformState() async {
    // Configure BackgroundFetch.
    int status = await BackgroundFetch.configure(
        BackgroundFetchConfig(
            minimumFetchInterval: 15,
            stopOnTerminate: false,
            enableHeadless: true,
            requiresBatteryNotLow: true,
            requiresCharging: false,
            requiresStorageNotLow: true,
            requiresDeviceIdle: false,
            startOnBoot: true,
            requiredNetworkType: NetworkType.ANY), (String taskId) async {
      // <-- Event handler
      // This is the fetch-event callback.
      print("[BackgroundFetch] Event received $taskId");
      // setState(() {
      //   _events.insert(0, new DateTime.now());
      // });
      // IMPORTANT:  You must signal completion of your task or the OS can punish your app
      // for taking too long in the background.
      switch (taskId) {
        case 'com.transistorsoft.customtask':
          print("Received custom task");
          Shared.get().then((sharedPreference) {
            if (sharedPreference.getBool("login") != null) {
              if (sharedPreference.getBool("login") == true) {
                shortVideoGenerate();
              }
            }
          });

          break;
        default:
          print("Default fetch task");
          Shared.get().then((sharedPreference) {
            if (sharedPreference.getBool("login") != null) {
              if (sharedPreference.getBool("login") == true) {
                shortVideoGenerate();
              }
            }
          });
          break;
      }
      BackgroundFetch.finish(taskId);
    }, (String taskId) async {
      // <-- Task timeout handler.
      // This task has exceeded its allowed running-time.  You must stop what you're doing and immediately .finish(taskId)
      print("[BackgroundFetch] TASK TIMEOUT taskId: $taskId");
      BackgroundFetch.finish(taskId);
    });
    print('[BackgroundFetch] configure success: $status');
    // setState(() {
    //   _status = status;
    // });

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) return;
  }

  @override
  void dispose() {
    IsolateNameServer.removePortNameMapping('downloader_send_port');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // localeResolutionCallback: (
      //   locale,
      //   supportedLocales,
      // ) {
      //   return locale;
      // },
      builder: (context, child) {
        return MediaQuery(
          child: child!,
          data: MediaQuery.of(context).copyWith(textScaleFactor: 0.8),
        );
      },
      transitionDuration: Duration(milliseconds: 0),
      theme: ThemeData(
          bottomSheetTheme: BottomSheetThemeData(
              backgroundColor: Colors.black.withOpacity(0))),
      //locale: DevicePreview.locale(context),
      //builder: DevicePreview.appBuilder,
      debugShowCheckedModeBanner: false,
      // theme: ThemeData(primaryColor: Colors.teal.shade900),
      title: "IPFS Family Album",
      initialRoute: "/",
      getPages: [
        //Leader Screen
        GetPage(
            name: "/",
            page: () => WelcomePage(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.leftToRight), //WelcomeUser
        GetPage(
            name: "/WelcomeUser",
            page: () => WelcomeUser(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.leftToRight),
        GetPage(
            name: "/SignUp",
            page: () => SignUp(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition
                .fadeIn), //VerifyIdentity HomePage MultiChoiceQuestion
        GetPage(
            name: "/ForgotPasswprd",
            page: () => ForgotPasswprd(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.fadeIn),
        // GetPage(
        //     name: "/VerifyIdentity",
        //     page: () => VerifyIdentity(),
        //     transition: Transition.fadeIn),
        GetPage(
            name: "/Login",
            page: () => Login(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.fadeIn),
        // GetPage(
        //     name: "/OnboardingScreen",
        //     page: () => OnboardingScreen(),
        //     transition: Transition.zoom),ParticularAlbum
        GetPage(
            name: "/ParticularAlbum",
            page: () => ParticularAlbum(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/HomePage",
            page: () => HomePage(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/Favorites",
            page: () => Favorites(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        // ,
        GetPage(
            name: "/AllUserAlbum",
            page: () => AllUserAlbum(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/AlbumParticularComments",
            page: () => AlbumParticularComments(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/UsersAlbumImages",
            page: () => UsersAlbumImages(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/AlbumParticularImage",
            transitionDuration: Duration(milliseconds: 0),
            page: () => AlbumParticularImage(),
            transition: Transition
                .noTransition), //CreateCustomGroup USerChildProfileSetting  TimelineAlbumParticularImage
        GetPage(
            name: "/USerChildProfileSetting",
            transitionDuration: Duration(milliseconds: 0),
            page: () => USerChildProfileSetting(),
            transition: Transition.noTransition),
        GetPage(
            name: "/TimelineAlbumParticularImage",
            transitionDuration: Duration(milliseconds: 0),
            page: () => TimelineAlbumParticularImage(),
            transition: Transition.noTransition),
        GetPage(
            name: "/CreateCustomGroup",
            page: () => CreateCustomGroup(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/UserTimeline",
            page: () => UserTimeline(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/PreviewAlbumImageAndVideo",
            transitionDuration: Duration(milliseconds: 0),
            page: () => PreviewAlbumImageAndVideo(),
            transition: Transition.noTransition),
        GetPage(
            name: "/JournalPreviewAlbumImageAndVideo",
            transitionDuration: Duration(milliseconds: 0),
            page: () => JournalPreviewAlbumImageAndVideo(),
            transition: Transition.noTransition),

        GetPage(
            name: "/PreviewAlbumGallery",
            page: () => PreviewAlbumGallery(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/UploadWithMultiChilds",
            transitionDuration: Duration(milliseconds: 0),
            page: () => UploadWithMultiChilds(),
            transition: Transition.noTransition),
        GetPage(
            name: "/MoveCopyContent",
            transitionDuration: Duration(milliseconds: 0),
            page: () => MoveCopyContent(),
            transition: Transition.noTransition), //MoveCopyBatchAlbums
        GetPage(
            name: "/MoveCopyBatchAlbums",
            transitionDuration: Duration(milliseconds: 0),
            page: () => MoveCopyBatchAlbums(),
            transition: Transition.noTransition),
        GetPage(
            name: "/EditJournal",
            page: () => EditJournal(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/SelectChildAndGivePermision",
            transitionDuration: Duration(milliseconds: 0),
            page: () => SelectChildAndGivePermision(),
            transition: Transition.noTransition),
        GetPage(
            name: "/Letters",
            page: () => Letters(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition), //
        GetPage(
            name: "/ViewSentLetter",
            page: () => ViewSentLetter(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/SoundTrack",
            page: () => SoundTrack(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/AllAlbumsChildrens",
            page: () => AllAlbumsChildrens(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/USerChildStoragePlans",
            transitionDuration: Duration(milliseconds: 0),
            page: () => USerChildStoragePlans(),
            transition: Transition.noTransition),
        GetPage(
            name: "/ChildAndPetsProfile",
            transitionDuration: Duration(milliseconds: 0),
            page: () => ChildAndPetsProfile(),
            transition: Transition.noTransition),
        GetPage(
            name: "/UploadJournalWithMultiChilds",
            transitionDuration: Duration(milliseconds: 0),
            page: () => UploadJournalWithMultiChilds(),
            transition: Transition.noTransition),
        GetPage(
            name: "/AddPetChild",
            page: () => AddPetChild(),
            transition: Transition.noTransition),

        GetPage(
            name: "/ChildProfileView",
            page: () => ChildProfileView(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/ChildProfileEdit",
            page: () => ChildProfileEdit(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),

        GetPage(
            name: "/Followers",
            page: () => Followers(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/RequestForChilds",
            page: () => RequestForChilds(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        //child Section       AddJournal ChildProfileEdit UserFavouriteAlbums Followers RequestForChilds

        GetPage(
            name: "/UserFavouriteAlbums",
            page: () => UserFavouriteAlbums(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/GalleryWithVideo",
            page: () => GalleryWithVideo(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/GalleryWithImages",
            page: () => GalleryWithImages(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/AddJournal",
            page: () => AddJournal(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/AddLetter",
            page: () => AddLetter(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        // GetPage(
        //     name: "/AddLetter",
        //     page: () => AddLetter(),
        //     transition: Transition.noTransition), AddLetter
        GetPage(
            name: "/AddChild",
            page: () => AddChild(),
            transition: Transition.noTransition),
        GetPage(
            name: "/AddAlbumChildPet",
            transitionDuration: Duration(milliseconds: 0),
            page: () => AddAlbumChildPet(),
            transition: Transition.noTransition),
        GetPage(
            name: "/GalleryMultiImages",
            page: () => GalleryMultiImages(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/AddAlbum",
            page: () => AddAlbum(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/UploadAlbum",
            page: () => const UploadAlbum(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/USerProfileEdit",
            page: () => USerProfileEdit(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.leftToRight),
        GetPage(
            name: "/USerProfileDetailShow",
            page: () => USerProfileDetailShow(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.leftToRight),
        GetPage(
            name: "/FavouriteAlbumsContent",
            transitionDuration: Duration(milliseconds: 0),
            page: () => FavouriteAlbumsContent()),
        GetPage(
            name: "/JournalDisplay",
            page: () => JournalDisplay(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/AlbumContent",
            page: () => AlbumContent(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/TimelineUsersAlbumImages",
            transitionDuration: Duration(milliseconds: 0),
            page: () => TimelineUsersAlbumImages(),
            transition: Transition.noTransition),
        GetPage(
            name: "/JournalDisplayAndEdit",
            page: () => JournalDisplayAndEdit(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/EditLetter",
            page: () => EditLetter(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/FollowToUser",
            page: () => FollowToUser(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition
                .noTransition), //EditLetter  USerProfileDetail UploadShortVideo
        GetPage(
            name: "/USerProfileDetail",
            page: () => USerProfileDetail(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),

        GetPage(
            name: "/UploadShortVideo",
            page: () => UploadShortVideo(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/ShowStoryView",
            page: () => ShowStoryView(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/TransactionHistory",
            page: () => TransactionHistory(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        GetPage(
            name: "/MoveCopyMultiContent",
            page: () => MoveCopyMultiContent(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        // //LeaderAdvanceExpanses LeaderAdvancesExpensesDetails LeaderClaimAdvances LeaderExpensesAssigned HelpDesk1
        GetPage(
            name: "/HelpDesk1",
            page: () => HelpDesk1(),
            transitionDuration: Duration(milliseconds: 0),
            transition: Transition.noTransition),
        // //Member Screens

        // GetPage(
        //     name: "/LoginScreen",
        //     page: () => LoginScreen(),
        //     transition: Transition.leftToRight),
        // // //LoginScreen
        // GetPage(
        //     name: "/OnboardingScreen",
        //     page: () => OnboardingScreen(),
        //     transition: Transition.zoom),
        // GetPage(
        //     name: "/MemberDashboard",
        //     page: () => MemberDashboard(),
        //     transition: Transition.zoom),
        // GetPage(
        //     name: "/MemberExpanses",
        //     page: () => const MemberExpanses(),
        //     transition: Transition.fadeIn),
        // GetPage(
        //     name: "/MemberExpensesDetail",
        //     page: () => MemberExpensesDetail(),
        //     transition: Transition.leftToRight),
        // GetPage(
        //     name: "/MemberAddExpense",
        //     page: () => const MemberAddExpense(),
        //     transition: Transition.leftToRight),
        // GetPage(
        //     name: "/MemberAddTrip",
        //     page: () => const MemberAddTrip(),
        //     transition: Transition.leftToRight),
        // GetPage(
        //   name: "/MemberAdvances",
        //   page: () => MemberAdvances(),
        //   transition: Transition.leftToRight,
        // ),
        // GetPage(
        //   name: "/MemberTravelRequestDetail",
        //   page: () => MemberTravelRequestDetail(),
        //   transition: Transition.rightToLeft,
        // ),
        // GetPage(
        //   name: "/MemberTravelRequestDetails",
        //   page: () => MemberTravelRequestDetails(),
        //   transition: Transition.fadeIn,
        // ), //MyOrders
        // GetPage(
        //   name: "/MemberTravelRequest",
        //   page: () => MemberTravelRequest(),
        //   transition: Transition.leftToRight,
        // ),
        // GetPage(
        //   name: "/MemberAdvanceDetail",
        //   page: () => MemberAdvanceDetail(),
        //   transition: Transition.leftToRight,
        // ), //AboutUs MemberTrips

        // GetPage(
        //   name: "/MemberTrips",
        //   page: () => MemberTrips(),
        //   transition: Transition.leftToRight,
        // ),
        // GetPage(
        //   name: "/MemberAdvance",
        //   page: () => MemberAdvance(),
        //   transition: Transition.leftToRight,
        // ), //ContactUs FileViewLeader
        // GetPage(
        //   name: "/FileViewLeader",
        //   page: () => FileViewLeader(),
        //   transition: Transition.leftToRight,
        // ),
        // GetPage(
        //   name: "/AssignedExpensesFileViewLeader",
        //   page: () => AssignedExpensesFileViewLeader(),
        //   transition: Transition.leftToRight,
        // ),
        // GetPage(
        //   name: "/FileViewMember",
        //   page: () => FileViewMember(),
        //   transition: Transition.leftToRight,
        // ), //Faqt
        // GetPage(
        //   name: "/ForgotPassword",
        //   page: () => ForgotPassword(),
        // ), //TermCondition //HowItWorks
        // GetPage(
        //   name: "/VerifyOTP",
        //   page: () => VerifyOTP(),
        // ),
        // GetPage(
        //   name: "/ChangePassword",
        //   page: () => ChangePassword(),
        //   transition: Transition.leftToRight,
        // ),
        // GetPage(
        //   name: "/TermCondition",
        //   page: () => TermCondition(),
        //   transition: Transition.leftToRight,
        // ),
        // GetPage(
        //   name: "/AddressShowDetails",
        //   page: () => AddressShowDetails(),
        //   transition: Transition.leftToRight,
        // ),
        // GetPage(
        //   name: "/UpdateAddress",
        //   page: () => UpdateAddress(),
        //   transition: Transition.leftToRight,
        // ),
        // GetPage(
        //   name: "/Checkout",
        //   page: () => Checkout(),
        //   transition: Transition.rightToLeft,
        // ),
        // GetPage(
        //   name: "/PersonalDetail",
        //   page: () => PersonalDetail(),
        //   transition: Transition.downToUp,
        // ),
        // GetPage(
        //   name: "/Referral",
        //   page: () => Referral(),
        //   transition: Transition.rightToLeft,
        // ) //Invoice
        // ,
        // GetPage(
        //   name: "/Invoice",
        //   page: () => Invoice(),
        //   transition: Transition.rightToLeft,
        // )
      ],
    );
  }
}
