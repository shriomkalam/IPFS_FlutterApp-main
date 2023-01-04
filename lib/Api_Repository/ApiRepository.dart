// // ignore: file_names
// // ignore: file_names
// //Post Apis Repository :-
import 'dart:convert';
import 'dart:core';
import 'package:ipfs_family_album/BackgroundServices/ShortVideoGenerate.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';
import 'package:just_audio/just_audio.dart' as jsAudio;

// import 'package:html/parser.dart' show parse;
import 'dart:developer';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_video_info/flutter_video_info.dart';
import 'package:get/get_connect/http/src/multipart/multipart_file.dart';
import 'package:http/io_client.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:ipfs_family_album/Api_Repository/Testing.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:dio/dio.dart' as dio;
import '../Constant/ConstantDetail.dart';

class ApiRepository {
  //Sign up and sign in with Social Media.

  Future signUp(Object modal) async {
    String url = "${BaseURL}auth/login-signup-socialite";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal);
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  //Sign up with email and password
  Future signUpWithEmail(Object modal) async {
    String url = "${BaseURL}auth/login-signup-email";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal);
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  //Forgot Password
  Future forgotPassword(Object modal) async {
    String url = "${BaseURL}auth/forget-password";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal);
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getUserRelations() async {
    String url = "${BaseURL}user-relation";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      log(body.body.toString());
      print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getUserProfile() async {
    String url = "${BaseURL}auth-user";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      log(body.body.toString());
      print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getUserTags() async {
    String url = "${BaseURL}user-tags/";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      log(body.body.toString());
      print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getUserChilds() async {
    String url = "${BaseURL}user-childs";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      log(Shared.pref?.getString("accessToken").toString() ?? "");
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getChildPlanTransaction(var childId) async {
    String url = "${BaseURL}purchase-plan?child_id=$childId";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getFollowersRequest() async {
    String url = "${BaseURL}get-follow-request";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      log(Shared.pref?.getString("accessToken").toString() ?? "");
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getUserChildLetters(childId) async {
    String url = "${BaseURL}letter?childs_id=$childId";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      log(Shared.pref?.getString("accessToken").toString() ?? "");
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getUserChildUploadFiles() async {
    String url = "${BaseURL}get-content-id";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      log(Shared.pref?.getString("accessToken").toString() ?? "");
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getUserparticularChildLetter(letterID) async {
    String url = "${BaseURL}letter/$letterID";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getAllSearchUsers() async {
    String url = "${BaseURL}user-search";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: {
        "search": '""',
        "type": "all"
      }, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getSearchUser(var userID) async {
    String url = "${BaseURL}get-child-someone-else";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: {
        "user_id": userID,
      }, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getuserChildsBaby() async {
    String url = "${BaseURL}user-childs?type=child";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getuserPetsBaby() async {
    String url = "${BaseURL}user-childs?type=pet";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getUserFavAlbumByAlbumID(var id) async {
    String url = "${BaseURL}favourite/$id";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      //  log(Shared.pref?.getString("accessToken").toString() ?? "");
      //print(body.body.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getUserChildContentByAlbumID(var id) async {
    String url = "${BaseURL}user-album-content?album_id=$id";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      //log(body.toString());
      //print(body.body.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getUserChildContentByAlbumId(var id) async {
    String url = "${BaseURL}user-album-content/$id";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      //log(body.toString());
      //print(body.body.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getUserChildAlbums(var id) async {
    String url = "${BaseURL}user-timeline?childs_id=$id";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getUserAlbums() async {
    String url = "${BaseURL}get-all-album";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getUserAllFavAlbums() async {
    String url = "${BaseURL}favourite";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      //  log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getUserChildAlbumsComments(var id) async {
    String url = "${BaseURL}get-album-comment?albums_id=$id";
    //  log(Shared.pref?.getString("accessToken").toString() ?? "");

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      //  log("comment :${body.body.toString()}");
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      ///   print("Exception ");
      return null;
    }
  }

  Future getUserChildAlbumsParticularComments(var id) async {
    String url = "${BaseURL}get-content-comment?content_id=$id";
    //  log(Shared.pref?.getString("accessToken").toString() ?? "");

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      log("comments : 0-${body.body.toString()}");
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getUserAlbumslikes(var id) async {
    String url = "${BaseURL}user-timeline/$id";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getUserChildsPet() async {
    String url = "${BaseURL}get-all-child-pet";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      log(body.body.toString());
      print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getChildProfile(var id, var type) async {
    String url = "${BaseURL}user-childs/$id?type=$type";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      log(body.body.toString());
      print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

//UserTags
  Future addUserTags(Object modal) async {
    String url = "${BaseURL}user-tags";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future addOthers(Object modal) async {
    String url = "${BaseURL}user-relation";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future changePermission(Object modal) async {
    String url = "${BaseURL}change-member-access";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future addAlbumLike(Object modal) async {
    String url = "${BaseURL}album-like";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future addAlbumParticulaLike(Object modal) async {
    String url = "${BaseURL}content-like";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future addAlbumComments(Object modal) async {
    String url = "${BaseURL}add-album-comment";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future addAlbumToFav(Object modal) async {
    String url = "${BaseURL}favourite";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future addAlbumRemoveToFav(Object modal) async {
    String url = "${BaseURL}remove-favourite";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future planPurchase(Object modal) async {
    String url = "${BaseURL}purchase-plan";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future invitationAccept(Object modal) async {
    String url = "${BaseURL}add-child";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      log(Shared.pref?.getString("accessToken").toString() ?? "");
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future albumDelete(var albumId) async {
    String url = "${BaseURL}user-timeline/$albumId";
    print(url);
    print(albumId.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.delete(Uri.parse(url), headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future childRemove(var childId, var childType) async {
    String url = "${BaseURL}user-childs/$childId?type=$childType";
    print(url);

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.delete(Uri.parse(url), headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future albumContentDelete(var contentId) async {
    String url = "${BaseURL}user-album-content/$contentId";
    print(url);
    print(contentId.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.delete(Uri.parse(url), headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future letterDelete(var letterId) async {
    String url = "${BaseURL}letter/$letterId";
    print(url);
    print(letterId.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.delete(Uri.parse(url), headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future addAlbumChangePArticularVisiblity(var modal) async {
    String url = "${BaseURL}change-content-visibility";
    print("modal ${url}");
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };
      log("modal ${Shared.pref?.getString("accessToken").toString()}");
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      request.fields['visible'] = modal['visible'];
      request.fields['album_id'] = modal['album_id'];
      for (var i = 0; i < modal['content_id'].length; i++) {
        // print(modal['content_id'][i].toString());
        request.fields['content_id[$i]'] = modal['content_id'][i].toString();
      }

      log(request.fields.toString());

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future multiContentDelete(var modal) async {
    String url = "${BaseURL}delete-content";
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };
      log("modal ${Shared.pref?.getString("accessToken").toString()}");
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      request.fields['album_id'] = modal['album_id'];
      for (var i = 0; i < modal['content_id'].length; i++) {
        // print(modal['content_id'][i].toString());
        request.fields['content_id[$i]'] = modal['content_id'][i].toString();
      }

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getShortVideoYearlyFiles(var modal) async {
    String url = "${BaseURL}get-rendom-images";

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };

      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);

      request.fields['year'] = modal['year'];

      for (var i = 0; i < modal['child_id'].length; i++) {
        // print(modal['content_id'][i].toString());
        request.fields['child_id[$i]'] = modal['child_id'][i].toString();
      }

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getLastYEarShortVideoYearlyFiles(var modal) async {
    String url = "${BaseURL}get-lastYear-rendomImages";

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };

      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      for (var i = 0; i < modal['child_id'].length; i++) {
        // print(modal['content_id'][i].toString());
        request.fields['child_id[$i]'] = modal['child_id'][i].toString();
      }

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future batchAlbumsDateChange(var modal) async {
    String url = "${BaseURL}modify-batch";
    print("modal ${url}");
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };
      log("modal ${Shared.pref?.getString("accessToken").toString()}");
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      request.fields['child_id'] = modal['child_id'];
      request.fields['date'] = modal['date'];

      request.fields['visible'] = "";

      for (var i = 0; i < modal['album_id'].length; i++) {
        // print(modal['content_id'][i].toString());
        request.fields['album_id[$i]'] = modal['album_id'][i].toString();
      }

      log(request.fields.toString());

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
      // log(body.body.toString());
      // print(body.statusCode.toString());
      // return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future batchAlbumsDelete(var modal) async {
    String url = "${BaseURL}delete-batch";
    print("modal ${url}");
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };
      log("modal ${Shared.pref?.getString("accessToken").toString()}");
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      request.fields['child_id'] = modal['child_id'];
      for (var i = 0; i < modal['album_id'].length; i++) {
        // print(modal['content_id'][i].toString());
        request.fields['album_id[$i]'] = modal['album_id'][i].toString();
      }

      log(request.fields.toString());

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
      // log(body.body.toString());
      // print(body.statusCode.toString());
      // return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future batchAlbumsVisiblityChange(var modal) async {
    String url = "${BaseURL}betch-album-visibility";
    print("modal ${url}");
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };
      log("modal ${Shared.pref?.getString("accessToken").toString()}");
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      request.fields['visible'] = modal['visible'];
      for (var i = 0; i < modal['album_id'].length; i++) {
        // print(modal['content_id'][i].toString());
        request.fields['album_id[$i]'] = modal['album_id'][i].toString();
      }

      log(request.fields.toString());

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
      // log(body.body.toString());
      // print(body.statusCode.toString());
      // return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future sendFollowRequest(var modal) async {
    String url = "${BaseURL}send-follow-request";
    print("modal ${modal}");
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      request.fields['user_id'] = modal['user_id'].toString();
      for (var i = 0; i < modal['child_id'].length; i++) {
        // print(modal['content_id'][i].toString());
        request.fields['child_id[$i]'] = modal['child_id'][i].toString();
      }

      log(request.fields.toString());

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
      // log(body.body.toString());
      // print(body.statusCode.toString());
      // return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future followBack(var modal) async {
    String url = "${BaseURL}accept-or-decline";
    print("modal ${modal}");
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      request.fields['request_id'] = modal['request_id'].toString();
      request.fields['user_id'] = modal['user_id'].toString();
      request.fields['type'] = modal['type'].toString();
      for (var i = 0; i < modal['child_id'].length; i++) {
        // print(modal['content_id'][i].toString());
        request.fields['child_id[$i]'] = modal['child_id'][i].toString();
      }

      log(request.fields.toString());

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
      // log(body.body.toString());
      // print(body.statusCode.toString());
      // return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future albumParticularContentChangeDate(var modal) async {
    String url = "${BaseURL}change-content-date";
    print("modal ${modal}");
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };
      log("modal ${Shared.pref?.getString("accessToken").toString()}");
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      request.fields['date'] = modal['date'];
      request.fields['album_id'] = modal['album_id'];
      for (var i = 0; i < modal['content_id'].length; i++) {
        // print(modal['content_id'][i].toString());
        request.fields['content_id[$i]'] = modal['content_id'][i].toString();
      }

      log(request.fields.toString());

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
      // log(body.body.toString());
      // print(body.statusCode.toString());
      // return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future moveAndCopyContentToChild(var modal) async {
    String url = "${BaseURL}move-copy-content";
    print("modal ${modal}");
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };
      log("modal ${Shared.pref?.getString("accessToken").toString()}");
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      request.fields['action'] = modal['action'];
      request.fields['album_id'] = modal['album_id'];
      for (var i = 0; i < modal['to_child_id'].length; i++) {
        // print(modal['content_id'][i].toString());
        request.fields['to_child_id[$i]'] = modal['to_child_id'][i].toString();
      }
      for (var i = 0; i < modal['content_id'].length; i++) {
        // print(modal['content_id'][i].toString());
        request.fields['content_id[$i]'] = modal['content_id'][i].toString();
      }

      log(request.fields.toString());

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
      // log(body.body.toString());
      // print(body.statusCode.toString());
      // return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future moveAndCopyBatchAlbumsToChild(var modal) async {
    String url = "${BaseURL}move-copy-album-multiple";
    print("modal ${modal}");
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };
      log("modal ${Shared.pref?.getString("accessToken").toString()}");
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      request.fields['action'] = modal['action'];

      for (var i = 0; i < modal['to_child_id'].length; i++) {
        // print(modal['content_id'][i].toString());
        request.fields['to_child_id[$i]'] = modal['to_child_id'][i].toString();
      }
      for (var i = 0; i < modal['album_id'].length; i++) {
        // print(modal['content_id'][i].toString());
        request.fields['album_id[$i]'] = modal['album_id'][i].toString();
      }

      log(request.fields.toString());

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
      // log(body.body.toString());
      // print(body.statusCode.toString());
      // return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future moveAndCopyAlbumMultiContentToChild(var modal) async {
    String url = "${BaseURL}move-copy-content";
    print("modal ${url}");
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };
      log("modal ${Shared.pref?.getString("accessToken").toString()}");
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      request.fields['action'] = modal['action'];
      request.fields['album_id'] = modal['album_id'];
      for (var i = 0; i < modal['to_child_id'].length; i++) {
        // print(modal['content_id'][i].toString());
        request.fields['to_child_id[$i]'] = modal['to_child_id'][i].toString();
      }
      for (var i = 0; i < modal['content_id'].length; i++) {
        // print(modal['content_id'][i].toString());
        request.fields['content_id[$i]'] = modal['content_id'][i].toString();
      }

      log(request.fields.toString());

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
      // log(body.body.toString());
      // print(body.statusCode.toString());
      // return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future addAlbumChangeVisiblity(Object modal) async {
    String url = "${BaseURL}change-album-visibility";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future addAlbumPArticularToFav(var modal) async {
    String url = "${BaseURL}favourite";

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };

      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      request.fields['album_id'] = modal['album_id'];
      request.fields['action'] = modal['action'];
      for (var i = 0; i < modal['content_id'].length; i++) {
        print(modal['content_id'][i].toString());
        request.fields['content_id[$i]'] = modal['content_id'][i].toString();
      }

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
      // log(body.body.toString());
      // print(body.statusCode.toString());
      // return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future addAlbumPArticularRemoveToFav(var modal) async {
    String url = "${BaseURL}remove-favourite";

    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };

      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      request.fields['album_id'] = modal['album_id'];
      request.fields['action'] = modal['action'];
      for (var i = 0; i < modal['content_id'].length; i++) {
        print(modal['content_id'][i].toString());
        request.fields['content_id[$i]'] = modal['content_id'][i].toString();
      }

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
      // log(body.body.toString());
      // print(body.statusCode.toString());
      // return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future addAlbumParticularComments(Object modal) async {
    String url = "${BaseURL}add-content-comment";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future addAlbumCommentsReply(Object modal) async {
    String url = "${BaseURL}reply-album-comment";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future addAlbumParticularCommentsReply(Object modal) async {
    String url = "${BaseURL}reply-content-comment";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  ///update-content-description
  ///  "description": storyOfDay.text.toString().trim(),
  //  "content_id": [content_id]

  Future updateContentDescription(var modal) async {
    String url = "${BaseURL}update-content-description";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      request.fields['description'] = modal['description'];

      for (var i = 0; i < modal['content_id'].length; i++) {
        request.fields['content_id[$i]'] = modal['content_id'][i].toString();
      }

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future addRelation(Object modal) async {
    String url = "${BaseURL}user-relation";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future addChild(Object modal) async {
    String url = "${BaseURL}user-childs";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var body = await httpdata.post(Uri.parse(url), body: modal, headers: {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // log(body.body.toString());
      // print(body.statusCode.toString());
      return body.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future getInvitationLing(var modal) async {
    String url = "${BaseURL}child-invit";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      request.fields['relation_id'] = modal['relation_id'];

      request.fields['permission'] = modal['permission'];

      request.fields['group'] = modal['group'];
      for (var i = 0; i < modal['childs_id'].length; i++) {
        request.fields['childs_id[$i]'] = modal['childs_id'][i].toString();
      }

      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future createCustomGroup(var modal) async {
    print(modal);
    String url = "${BaseURL}custom-group";
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };
      log(Shared.pref?.getString("accessToken").toString() ?? "");
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      request.fields['child_id'] = modal['child_id'].toString();
      request.fields['name'] = modal['name'];
      request.fields['permission'] = modal['permission'];

      for (var i = 0; i < modal['member_id'].length; i++) {
        request.fields['member_id[$i]'] = modal['member_id'][i].toString();
      }

      var bodyData = await request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });
      print(bodyData.body.toString());
      return bodyData.body;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future updateProfile(var modal) async {
    String url = "${BaseURL}auth-user-update";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var headers = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };

      // [{"":"file"}];
      // content:
      // [dffd, image];
      // duretion:
      // [34, null];
      // thumb:
      // [thumb, null];

      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(headers);
      request.fields['first_name'] = modal['first_name'];
      if (modal['last_name'] != null) {
        request.fields['last_name'] = modal['last_name'];
      }
      if (modal['dob'] != null) request.fields['dob'] = modal['dob'];
      if (modal['gender'] != null) request.fields['gender'] = modal['gender'];

      request.fields['countryCode'] = modal['countryCode'];
      request.fields['phoneNumber'] = modal['phoneNumber'];
      if (modal['profilePic'].toString().isNotEmpty) {
        var multipartFile = await http.MultipartFile.fromPath(
            "profilePic", modal['profilePic'],
            contentType: MediaType.parse("image/png"));
        request.files.add(multipartFile);
      }

      log(request.fields.toString());
      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });
      // bodyData.then((value) {
      //   log(value.body.toString());
      //   log(request.fields.toString());
      // });
      return bodyData;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future updateChildProfile(var modal, var childId, var childtype) async {
    String url = "${BaseURL}user-childs/$childId";
    print(url);
    print(modal.toString());
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var headers = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };
      log(Shared.pref?.getString("accessToken").toString() ?? "");
      // [{"":"file"}];
      // content:
      // [dffd, image];
      // duretion:
      // [34, null];
      // thumb:
      // [thumb, null];

      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(headers);
      request.fields['name'] = modal['name'].toString();
      request.fields['dob'] = modal['dob'];
      request.fields['gender'] = modal['gender'];
      request.fields['_method'] = "PUT";
      request.fields['type'] = childtype;
      if (modal['icon'].toString().isNotEmpty) {
        var multipartFile = await http.MultipartFile.fromPath(
            "icon", modal['icon'],
            contentType: MediaType.parse("image/png"));
        request.files.add(multipartFile);
      }

      log(request.fields.toString());
      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });
      // bodyData.then((value) {
      //   log(value.body.toString());
      //   log(request.fields.toString());
      // });
      return bodyData;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future addChildAlbum(var modal) async {
    List<Map<String, dynamic?>> content = [];

    List durations = [];
//     //List files = [];
    String url = "${BaseURL}user-timeline";

    try {
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll({
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });
      // request.fields['name'] = modal['name'];

      request.fields['date'] = modal['date'];
      request.fields['description'] = modal['description'];

      request.fields['visible'] = modal[
          'visible']; //  request.fields['childs_id'] = modal['childs_id'];

      for (var i = 0; i < modal['childs_id'].length; i++) {
        print(modal['childs_id'][i].toString());
        request.fields['childs_id[$i]'] = modal['childs_id'][i].toString();
      }

      for (var i = 0; i < modal['tags'].length; i++) {
        // print(modal['tags'][i].toString());
        request.fields['tags[$i]'] = modal['tags'][i].toString();
      }
      log("tags added : - ${request.fields.toString()}");
// tags added : - {date: 2022-10-01, description: , visible: parents, childs_id[0]: 227, tags[0]: 31}
      for (var i = 0; i < modal['content'].length; i++) {
        if (modal['content'][i]['file'].path.toString().endsWith("mp4")) {
          //print("Yes video file ${modal['content'][i]['file']}");
          print("Yes video file ${modal['content'][i]['file'].path}");

          final videoInfo = FlutterVideoInfo();

          var info = videoInfo
              .getVideoInfo(modal['content'][i]['file'].path.toString());

          var information = await info;
          print(
              "${modal['content'][i]['file'].path.toString()} informations is : ${information?.duration.toString()}");

          final fileName = await VideoThumbnail.thumbnailFile(
            video: "${modal['content'][i]['file'].path.toString()}",
            thumbnailPath: (await getTemporaryDirectory()).path,
            imageFormat: ImageFormat.PNG,
            // maxHeight:
            //     64, // specify the height of the thumbnail, let the width auto-scaled to keep the source aspect ratio
            quality: 100,
          );

          var multipartFile = await http.MultipartFile.fromPath(
              "content[]", modal['content'][i]['file'].path.toString(),
              contentType: (modal['content'][i]['file']
                      .absolute
                      .path
                      .split("/")
                      .last
                      .endsWith("mp4"))
                  ? MediaType.parse("video/mp4")
                  : MediaType.parse("image/png"));
          request.files.add(multipartFile);

          var multipartFileThumbnail = await http.MultipartFile.fromPath(
              "thumb[]", fileName.toString(),
              contentType: (fileName.toString().split("/").last.endsWith("mp4"))
                  ? MediaType.parse("video/mp4")
                  : MediaType.parse("image/png"));

          request.files.add(multipartFileThumbnail);
          durations.add((double.parse(information!.duration.toString()) / 1000)
              .toString());
          // request.fields["duration[]"] = durations.toList().toString();
          durations.forEach((videoDuration) {
            request.fields["duration[$i]"] = videoDuration.toString();
            print("durations :  ${request.fields}");
          });
          request.fields["contentId[$i]"] =
              modal['content'][i]['contentId'].toString();
        } else {
          try {
            var multipartFile = await http.MultipartFile.fromPath(
                "content[]", modal['content'][i]['file'].path.toString(),
                contentType: (modal['content'][i]['file']
                        .absolute
                        .path
                        .split("/")
                        .last
                        .endsWith("mp4"))
                    ? MediaType.parse("video/mp4")
                    : MediaType.parse("image/png"));
            request.files.add(multipartFile);
          } catch (e) {
            print("image file upload error $e");
          }

          request.fields["contentId[$i]"] =
              modal['content'][i]['contentId'].toString();
          request.fields["thumb[$i]"] = "";
          request.fields["duration[$i]"] = "";
        }
      }
      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });
      bodyData.then((value) {
        log(value.body.toString());
      });

      return bodyData;
    } on SocketException {
      print("Exception ");
      return null;
    }

// //   //   // try {
// //   //   //   final url = Uri.parse('https://prosperbe.com/emp_api/login');
// //   //   //   Map<String, String> requestBody = <String, String>{
// //   //   //     "emp_email": 'Caman6709@gmail.com',
// //   //   //     "password": 'Aman@12345'
// //   //   //   };

// //   //   //   var request = http.MultipartRequest('POST', url);
// //   //   //   //..fields.addAll(requestBody);

// //   //   //   var response = await request.send();
// //   //   //   final respStr = await response.stream.bytesToString();
// //   //   //   print(
// //   //   //     jsonDecode(respStr),
// //   //   //   );
// //   //   //   print("This is the Status Code$respStr");
// //   //   // } catch (error) {
// //   //   //   print(error);
// //   //   // }
  }

  Future addShortVideo(var modal, var bdayKey) async {
    String url = "${BaseURL}user-timeline";

    try {
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll({
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      });

      request.fields['date'] = modal['date'];
      request.fields['description'] = modal['description'];
      request.fields['visible'] = modal['visible'];
      for (var i = 0; i < modal['childs_id'].length; i++) {
        print("the childs id is  :- ${modal['childs_id'][i].toString()}");
        request.fields['childs_id[$i]'] = modal['childs_id'][i].toString();
      }
      for (var i = 0; i < modal['tags'].length; i++) {
        request.fields['tags[$i]'] = modal['tags'][i].toString();
      }

      request.fields['short'] = bdayKey.toString();

      var multipartFile = await http.MultipartFile.fromPath(
          "content[]", modal['content'].path.toString(),
          contentType: MediaType.parse("video/mp4"));
      request.files.add(multipartFile);
      var multipartFileThumbnail = await http.MultipartFile.fromPath(
          "thumb[]", modal['thumb'].toString(),
          contentType:
              (modal['thumb'].toString().split("/").last.endsWith("mp4"))
                  ? MediaType.parse("video/mp4")
                  : MediaType.parse("image/png"));
      request.files.add(multipartFileThumbnail);
      request.fields["duration[]"] = modal['duration'].toString();
      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });

      return bodyData;
    } on SocketException {
      print("Exception ${'on error'} ");
      return null;
    }
  }

  Future postJournal(var modal) async {
    List<Map<String, dynamic?>> content = [];
    List durations = [];
    String url = "${BaseURL}journal";
    dio.Response? response;
    Map<String, dynamic> journalPost = {};
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}",
        'Content-Type': 'multipart/form-data',
      };
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      // request.fields['name'] = modal['name'];
      log(modal.toString());
      for (var i = 0; i < modal.length; i++) {
        if (modal[i]['content'].toString().isEmpty) {
          journalPost.addAll({
            "$i": {
              "date": modal[i]['date'].toString(),
              "childs_id": modal[i]['childs_id'].toString(),
              "visible": modal[i]['visible'].toString(),
              "content": "",
              "thumb": "",
              "duration": "",
              "description": modal[i]['description'].toString()
            },
          });
        } else if (modal[i]['content'].path.toString().endsWith("mp4")) {
          // print("modal$i : - ${modal[i]}");
          final videoInfo = FlutterVideoInfo();
          var info =
              videoInfo.getVideoInfo(modal[i]['content'].path.toString());
          var information = await info;
          final fileName = await VideoThumbnail.thumbnailFile(
            video: "${modal[i]['content'].path.toString()}",
            thumbnailPath: (await getTemporaryDirectory()).path,
            imageFormat: ImageFormat.PNG,
            quality: 100,
          );
          var multipartFile = await http.MultipartFile.fromPath(
              "content", modal[i]['content'].path.toString(),
              contentType: MediaType.parse("video/mp4"));
          var multipartFileThumbnail = await http.MultipartFile.fromPath(
              "thumb", fileName.toString(),
              contentType: MediaType.parse("video/mp4"));
          print(
              "information : ${information?.duration.toString()} : ${(double.parse(information!.duration.toString()) / 1000).toString()}");
//very important code with multi object of array.
          journalPost.addAll({
            "$i": {
              "date": modal[i]['date'].toString(),
              "childs_id": modal[i]['childs_id'].toString(),
              "visible": modal[i]['visible'].toString(),
              "content": await dio.MultipartFile.fromFile(
                  modal[i]['content'].path.toString(),
                  filename: modal[i]['content']
                      .path
                      .toString()
                      .split("/")
                      .last
                      .toString(),
                  contentType: MediaType.parse("video/mp4")),
              "thumb": await dio.MultipartFile.fromFile(fileName.toString(),
                  filename: fileName.toString().split("/").last.toString(),
                  contentType: MediaType.parse("image/png")),
              "duration": (double.parse(information.duration.toString()) / 1000)
                  .toString(),
              "description": modal[i]['description'].toString()
            },
          });
        } else if (modal[i]['content'].path.toString().endsWith("m4a")) {
          //Audio file uploaded in seconds formate duration and video file upload in miliseconds.
          var audioDuration = await jsAudio.AudioPlayer()
              .setUrl(modal[i]['content'].path.toString());
          print("Audio duration is ${audioDuration?.inMilliseconds}");
          journalPost.addAll({
            "$i": {
              "date": modal[i]['date'].toString(),
              "childs_id": modal[i]['childs_id'].toString(),
              "visible": modal[i]['visible'].toString(),
              "content": await dio.MultipartFile.fromFile(
                  modal[i]['content'].path.toString(),
                  filename: modal[i]['content']
                      .path
                      .toString()
                      .split("/")
                      .last
                      .toString(),
                  contentType: MediaType.parse("audio/mpeg")),
              "thumb": "",
              "duration": audioDuration?.inSeconds.toString(),
              "description": modal[i]['description'].toString()
            },
          });
        } else {
          journalPost.addAll({
            "$i": {
              "date": modal[i]['date'].toString(),
              "childs_id": modal[i]['childs_id'].toString(),
              "visible": modal[i]['visible'].toString(),
              "content": await dio.MultipartFile.fromFile(
                  modal[i]['content'].path.toString(),
                  filename: modal[i]['content']
                      .path
                      .toString()
                      .split("/")
                      .last
                      .toString(),
                  contentType: MediaType.parse("image/png")),
              "thumb": "",
              "duration": "",
              "description": modal[i]['description'].toString()
            },
          });
        }
      }
      journalPost.forEach((key, value) {
        print("data $key : $value");
      });
      var formData = dio.FormData.fromMap(journalPost);
      final response = await dio.Dio().post(url, data: formData,
          onReceiveProgress: (received, total) {
        int percentage = ((received / total) * 100).floor();

        print(
            "on onReceiveProgress progress ${received} $total   percentage $percentage");
        ConstantFunction.controller.updateJournalProgress(100);
      }, onSendProgress: (sent, total) {
        print(
            'progress: ${(sent / total * 100).toStringAsFixed(0)}% ($sent/$total)');

        if (int.parse((sent / total * 100).toStringAsFixed(0)) > 0 &&
            int.parse((sent / total * 100).toStringAsFixed(0)) < 100) {
          Future.delayed(Duration(milliseconds: 50)).then((value) {
            ConstantFunction.controller.updateJournalProgress(
                int.parse((sent / total * 100).toStringAsFixed(0)));
          });
        }
      },
          options: dio.Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: header,
          ));
      log("allDetail :- ${response}");
      return response;
    } on SocketException {
      print("Exception ");
      return null;
    }

// //   //   // try {
// //   //   //   final url = Uri.parse('https://prosperbe.com/emp_api/login');
// //   //   //   Map<String, String> requestBody = <String, String>{
// //   //   //     "emp_email": 'Caman6709@gmail.com',
// //   //   //     "password": 'Aman@12345'
// //   //   //   };

// //   //   //   var request = http.MultipartRequest('POST', url);
// //   //   //   //..fields.addAll(requestBody);

// //   //   //   var response = await request.send();
// //   //   //   final respStr = await response.stream.bytesToString();
// //   //   //   print(
// //   //   //     jsonDecode(respStr),
// //   //   //   );
// //   //   //   print("This is the Status Code$respStr");
// //   //   // } catch (error) {
// //   //   //   print(error);
// //   //   // }
  }

  Future updatePostJournal(var modal) async {
    List<Map<String, dynamic?>> content = [];
    List durations = [];
    String url = "${BaseURL}journal-edit";
    print(url);
    dio.Response? response;
    Map<String, dynamic> journalPost = {};
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}",
        'Content-Type': 'multipart/form-data',
      };
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      // request.fields['name'] = modal['name'];
      log(modal.toString());
      for (var i = 0; i < modal.length; i++) {
        if (modal[i]['contentId'].toString().isEmpty) {
          if (modal[i]['content'].toString().isEmpty) {
            journalPost.addAll({
              "$i": {
                "journalId": modal[i]['journalId'].toString(),
                "contentId": modal[i]['contentId'],
                "date": modal[i]['date'],
                "childs_id": modal[i]['childs_id'],
                "visible": modal[i]['visible'],
                "content": modal[i]['content'],
                "thumb": modal[i]['thumb'],
                "duration": modal[i]['duration'],
                "description": modal[i]['description'].toString(),
              },
            });
          } else if (modal[i]['content'].path.toString().endsWith("mp4")) {
            // print("modal$i : - ${modal[i]}");
            final videoInfo = FlutterVideoInfo();
            var info =
                videoInfo.getVideoInfo(modal[i]['content'].path.toString());
            var information = await info;
            final fileName = await VideoThumbnail.thumbnailFile(
              video: "${modal[i]['content'].path.toString()}",
              thumbnailPath: (await getTemporaryDirectory()).path,
              imageFormat: ImageFormat.PNG,
              quality: 100,
            );
            var multipartFile = await http.MultipartFile.fromPath(
                "content", modal[i]['content'].path.toString(),
                contentType: MediaType.parse("video/mp4"));
            var multipartFileThumbnail = await http.MultipartFile.fromPath(
                "thumb", fileName.toString(),
                contentType: MediaType.parse("video/mp4"));
            print(
                "information : ${information?.duration.toString()} : ${(double.parse(information!.duration.toString()) / 1000).toString()}");
//very important code with multi object of array.
            journalPost.addAll({
              "$i": {
                "journalId": modal[i]['journalId'].toString(),
                "contentId": modal[i]['contentId'],
                "date": modal[i]['date'],
                "childs_id": modal[i]['childs_id'],
                "visible": modal[i]['visible'],
                "content": await dio.MultipartFile.fromFile(
                    modal[i]['content'].path.toString(),
                    filename: modal[i]['content']
                        .path
                        .toString()
                        .split("/")
                        .last
                        .toString(),
                    contentType: MediaType.parse("video/mp4")),
                "thumb": await dio.MultipartFile.fromFile(fileName.toString(),
                    filename: fileName.toString().split("/").last.toString(),
                    contentType: MediaType.parse("image/png")),
                "duration":
                    (double.parse(information.duration.toString()) / 1000)
                        .toString(),
                "description": modal[i]['description'].toString(),
              },
            });
          } else if (modal[i]['content'].path.toString().endsWith("m4a")) {
            //Audio file uploaded in seconds formate duration and video file upload in miliseconds.
            var audioDuration = await jsAudio.AudioPlayer()
                .setUrl(modal[i]['content'].path.toString());
            print("Audio duration is ${audioDuration?.inMilliseconds}");
            journalPost.addAll({
              "$i": {
                "journalId": modal[i]['journalId'].toString(),
                "contentId": modal[i]['contentId'],
                "date": modal[i]['date'],
                "childs_id": modal[i]['childs_id'],
                "visible": modal[i]['visible'],
                "content": await dio.MultipartFile.fromFile(
                    modal[i]['content'].path.toString(),
                    filename: modal[i]['content']
                        .path
                        .toString()
                        .split("/")
                        .last
                        .toString(),
                    contentType: MediaType.parse("audio/mpeg")),
                "thumb": "",
                "duration": audioDuration?.inSeconds.toString(),
                "description": modal[i]['description'].toString()
              },
            });
          } else {
            journalPost.addAll({
              "$i": {
                "journalId": modal[i]['journalId'].toString(),
                "contentId": modal[i]['contentId'],
                "date": modal[i]['date'],
                "childs_id": modal[i]['childs_id'],
                "visible": modal[i]['visible'],
                "content": await dio.MultipartFile.fromFile(
                    modal[i]['content'].path.toString(),
                    filename: modal[i]['content']
                        .path
                        .toString()
                        .split("/")
                        .last
                        .toString(),
                    contentType: MediaType.parse("image/png")),
                "thumb": "",
                "duration": "",
                "description": modal[i]['description'].toString()
              },
            });
          }
        } else {
          if (modal[i]['content'].toString().isEmpty) {
            journalPost.addAll({
              "$i": {
                "journalId": modal[i]['journalId'].toString(),
                "contentId": modal[i]['contentId'],
                "date": modal[i]['date'],
                "childs_id": modal[i]['childs_id'],
                "visible": modal[i]['visible'],
                "content": modal[i]['content'],
                "thumb": modal[i]['thumb'],
                "duration": modal[i]['duration'],
                "description": modal[i]['description'].toString(),
              },
            });
          } else if (modal[i]['content'].toString().endsWith("mp4")) {
            // // print("modal$i : - ${modal[i]}");
            // final videoInfo = FlutterVideoInfo();
            // var info =
            //     videoInfo.getVideoInfo(modal[i]['content'].path.toString());
            // var information = await info;
            // final fileName = await VideoThumbnail.thumbnailFile(
            //   video: "${modal[i]['content'].path.toString()}",
            //   thumbnailPath: (await getTemporaryDirectory()).path,
            //   imageFormat: ImageFormat.PNG,
            //   quality: 100,
            // );
            // var multipartFile = await http.MultipartFile.fromPath(
            //     "content", modal[i]['content'].path.toString(),
            //     contentType: MediaType.parse("video/mp4"));
            // var multipartFileThumbnail = await http.MultipartFile.fromPath(
            //     "thumb", fileName.toString(),
            //     contentType: MediaType.parse("video/mp4"));
            // print(
            //     "information : ${information?.duration.toString()} : ${(double.parse(information!.duration.toString()) / 1000).toString()}");
//very important code with multi object of array.
            journalPost.addAll({
              "$i": {
                "journalId": modal[i]['journalId'].toString(),
                "contentId": modal[i]['contentId'],
                "date": modal[i]['date'],
                "childs_id": modal[i]['childs_id'],
                "visible": modal[i]['visible'],
                "content": modal[i]['content'],
                "thumb": modal[i]['thumb'],
                "duration": modal[i]['duration'],
                "description": modal[i]['description'].toString(),
              },
            });
          } else if (modal[i]['content'].toString().endsWith("m4a")) {
            //Audio file uploaded in seconds formate duration and video file upload in miliseconds.

            journalPost.addAll({
              "$i": {
                "journalId": modal[i]['journalId'].toString(),
                "contentId": modal[i]['contentId'],
                "date": modal[i]['date'],
                "childs_id": modal[i]['childs_id'],
                "visible": modal[i]['visible'],
                "content": modal[i]['content'],
                "thumb": modal[i]['thumb'],
                "duration": modal[i]['duration'],
                "description": modal[i]['description'].toString(),
              },
            });
          } else {
            journalPost.addAll({
              "$i": {
                "journalId": modal[i]['journalId'].toString(),
                "contentId": modal[i]['contentId'],
                "date": modal[i]['date'],
                "childs_id": modal[i]['childs_id'],
                "visible": modal[i]['visible'],
                "content": modal[i]['content'],
                "thumb": modal[i]['thumb'],
                "duration": modal[i]['duration'],
                "description": modal[i]['description'].toString(),
              },
            });
          }
        }
      }

      var formData = dio.FormData.fromMap(journalPost);
      final response = await dio.Dio().post(url,
          data: formData,
          options: dio.Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: header,
          ));
      log("allDetail :- ${journalPost}");
      return response;
    } on SocketException {
      print("Exception ");
      return null;
    }

// //   //   // try {
// //   //   //   final url = Uri.parse('https://prosperbe.com/emp_api/login');
// //   //   //   Map<String, String> requestBody = <String, String>{
// //   //   //     "emp_email": 'Caman6709@gmail.com',
// //   //   //     "password": 'Aman@12345'
// //   //   //   };

// //   //   //   var request = http.MultipartRequest('POST', url);
// //   //   //   //..fields.addAll(requestBody);

// //   //   //   var response = await request.send();
// //   //   //   final respStr = await response.stream.bytesToString();
// //   //   //   print(
// //   //   //     jsonDecode(respStr),
// //   //   //   );
// //   //   //   print("This is the Status Code$respStr");
// //   //   // } catch (error) {
// //   //   //   print(error);
// //   //   // }
  }

/*
 "delivery_date" : "2022-08-08",
        "childs_id" : [1,2],
        "content" : "image",
        "thumb" : "image",
        "duration" : "200",
        "description" : "jsdfhjsgfs sdjkfhsd jksdfhsd jksdfh sdfkhsfd"
*/
  Future sendLetter(var modal) async {
    List<Map<String, dynamic?>> content = [];
    List durations = [];
    String url = "${BaseURL}letter";
    dio.Response? response;
    Map<String, dynamic> journalPost = {};
    Map<String, dynamic> childIds = {};
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}",
        'Content-Type': 'multipart/form-data',
      };
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      log(Shared.pref?.getString("accessToken").toString() ?? "");
      for (var i = 0; i < modal[0]['childs_id'].length; i++) {
        // print(modal[0]['childs_id'][i].toString());
        // request.fields['childs_id[$i]'] = modal[0]['childs_id'][i].toString();

        childIds.addAll({"$i": modal[0]['childs_id'][i]});
      }
      var childsId =
          dio.FormData.fromMap({"childs_id[]": modal[0]['childs_id'].toList()});
      print(childsId.fields);
      for (var i = 0; i < modal.length; i++) {
        if (modal[i]['content'].toString().isEmpty) {
          journalPost.addAll({
            "$i": {
              "delivery_date": modal[i]['date'].toString(),
              "childs_id": childIds,
              "content": "",
              "thumb": "",
              "duration": "",
              "description": modal[i]['description'].toString(),
              "save_draft": "send"
            },
          });
        } else if (modal[i]['content'].path.toString().endsWith("mp4")) {
          // print("modal$i : - ${modal[i]}");
          final videoInfo = FlutterVideoInfo();
          var info =
              videoInfo.getVideoInfo(modal[i]['content'].path.toString());
          var information = await info;
          final fileName = await VideoThumbnail.thumbnailFile(
            video: "${modal[i]['content'].path.toString()}",
            thumbnailPath: (await getTemporaryDirectory()).path,
            imageFormat: ImageFormat.PNG,
            quality: 100,
          );
          var multipartFile = await http.MultipartFile.fromPath(
              "content", modal[i]['content'].path.toString(),
              contentType: MediaType.parse("video/mp4"));
          var multipartFileThumbnail = await http.MultipartFile.fromPath(
              "thumb", fileName.toString(),
              contentType: MediaType.parse("video/mp4"));
          print(
              "information : ${information?.duration.toString()} : ${(double.parse(information!.duration.toString()) / 1000).toString()}");
//very important code with multi object of array.
          journalPost.addAll({
            "$i": {
              "delivery_date": modal[i]['date'].toString(),
              "childs_id": childIds,
              "content": await dio.MultipartFile.fromFile(
                  modal[i]['content'].path.toString(),
                  filename: modal[i]['content']
                      .path
                      .toString()
                      .split("/")
                      .last
                      .toString(),
                  contentType: MediaType.parse("video/mp4")),
              "thumb": await dio.MultipartFile.fromFile(fileName.toString(),
                  filename: fileName.toString().split("/").last.toString(),
                  contentType: MediaType.parse("image/png")),
              "duration": (double.parse(information.duration.toString()) / 1000)
                  .toString(),
              "description": modal[i]['description'].toString(),
              "save_draft": "send"
            },
          });
        } else if (modal[i]['content'].path.toString().endsWith("m4a")) {
          //Audio file uploaded in seconds formate duration and video file upload in miliseconds.
          var audioDuration = await jsAudio.AudioPlayer()
              .setUrl(modal[i]['content'].path.toString());
          print("Audio duration is ${audioDuration?.inMilliseconds}");
          journalPost.addAll({
            "$i": {
              "delivery_date": modal[i]['date'].toString(),
              "childs_id": childIds,
              "content": await dio.MultipartFile.fromFile(
                  modal[i]['content'].path.toString(),
                  filename: modal[i]['content']
                      .path
                      .toString()
                      .split("/")
                      .last
                      .toString(),
                  contentType: MediaType.parse("audio/mpeg")),
              "thumb": "",
              "duration": audioDuration?.inSeconds.toString(),
              "description": modal[i]['description'].toString(),
              "save_draft": "send"
            },
          });
        } else {
          journalPost.addAll({
            "$i": {
              "delivery_date": modal[i]['date'].toString(),
              "childs_id": childIds,
              "content": await dio.MultipartFile.fromFile(
                  modal[i]['content'].path.toString(),
                  filename: modal[i]['content']
                      .path
                      .toString()
                      .split("/")
                      .last
                      .toString(),
                  contentType: MediaType.parse("image/png")),
              "thumb": "",
              "duration": "",
              "description": modal[i]['description'].toString(),
              "save_draft": "send"
            },
          });
        }
      }
      journalPost.forEach((key, value) {
        print("data $key : $value");
      });
      var formData = dio.FormData.fromMap(journalPost);
      final response = await dio.Dio().post(url,
          data: formData,
          options: dio.Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: header,
          ));
      log("allDetail :- ${response}");
      return response;
    } on SocketException {
      print("Exception ");
      return null;
    }

// //   //   // try {
// //   //   //   final url = Uri.parse('https://prosperbe.com/emp_api/login');
// //   //   //   Map<String, String> requestBody = <String, String>{
// //   //   //     "emp_email": 'Caman6709@gmail.com',
// //   //   //     "password": 'Aman@12345'
// //   //   //   };

// //   //   //   var request = http.MultipartRequest('POST', url);
// //   //   //   //..fields.addAll(requestBody);

// //   //   //   var response = await request.send();
// //   //   //   final respStr = await response.stream.bytesToString();
// //   //   //   print(
// //   //   //     jsonDecode(respStr),
// //   //   //   );
// //   //   //   print("This is the Status Code$respStr");
// //   //   // } catch (error) {
// //   //   //   print(error);
// //   //   // }
  }

  Future sendDraftLetter(var modal) async {
    List<Map<String, dynamic?>> content = [];
    List durations = [];
    String url = "${BaseURL}letter-draft";
    print(url);
    dio.Response? response;
    Map<String, dynamic> journalPost = {};
    Map<String, dynamic> childIds = {};
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}",
        'Content-Type': 'multipart/form-data',
      };
      var request = http.MultipartRequest('PUT', Uri.parse(url));
      request.headers.addAll(header);

      // for (var i = 0; i < modal[0]['childs_id'].length; i++) {
      //   // print(modal[0]['childs_id'][i].toString());
      //   // request.fields['childs_id[$i]'] = modal[0]['childs_id'][i].toString();

      //   childIds.addAll({"$i": modal[0]['childs_id'][i]});
      // }
      // var childsId =
      //     dio.FormData.fromMap({"childs_id[]": modal[0]['childs_id'].toList()});
      //print(childsId.fields);
      for (var i = 0; i < modal.length; i++) {
        if (modal[i]['contentId'].toString().isEmpty) {
          if (modal[i]['content'].toString().isEmpty) {
            journalPost.addAll({
              "$i": {
                "latterlId": modal[i]['latterlId'].toString(),
                "contentId": modal[i]['contentId'],
                "delivery_date": modal[i]['delivery_date'],
                "childs_id": modal[i]['childs_id'],
                "save_draft": modal[i]['save_draft'],
                "content": modal[i]['content'],
                "thumb": modal[i]['thumb'],
                "duration": modal[i]['duration'],
                "description": modal[i]['description'].toString(),
              },
            });
          } else if (modal[i]['content'].path.toString().endsWith("mp4")) {
            // print("modal$i : - ${modal[i]}");
            final videoInfo = FlutterVideoInfo();
            var info =
                videoInfo.getVideoInfo(modal[i]['content'].path.toString());
            var information = await info;
            final fileName = await VideoThumbnail.thumbnailFile(
              video: "${modal[i]['content'].path.toString()}",
              thumbnailPath: (await getTemporaryDirectory()).path,
              imageFormat: ImageFormat.PNG,
              quality: 100,
            );
            var multipartFile = await http.MultipartFile.fromPath(
                "content", modal[i]['content'].path.toString(),
                contentType: MediaType.parse("video/mp4"));
            var multipartFileThumbnail = await http.MultipartFile.fromPath(
                "thumb", fileName.toString(),
                contentType: MediaType.parse("video/mp4"));
            print(
                "information : ${information?.duration.toString()} : ${(double.parse(information!.duration.toString()) / 1000).toString()}");
//very important code with multi object of array.

            journalPost.addAll({
              "$i": {
                "latterlId": modal[i]['latterlId'].toString(),
                "contentId": modal[i]['contentId'],
                "delivery_date": modal[i]['delivery_date'],
                "childs_id": modal[i]['childs_id'],
                "save_draft": modal[i]['save_draft'],
                "content": await dio.MultipartFile.fromFile(
                    modal[i]['content'].path.toString(),
                    filename: modal[i]['content']
                        .path
                        .toString()
                        .split("/")
                        .last
                        .toString(),
                    contentType: MediaType.parse("video/mp4")),
                "thumb": await dio.MultipartFile.fromFile(fileName.toString(),
                    filename: fileName.toString().split("/").last.toString(),
                    contentType: MediaType.parse("image/png")),
                "duration":
                    (double.parse(information.duration.toString()) / 1000)
                        .toString(),
                "description": modal[i]['description'].toString(),
              },
            });
          } else if (modal[i]['content'].path.toString().endsWith("m4a")) {
            //Audio file uploaded in seconds formate duration and video file upload in miliseconds.
            var audioDuration = await jsAudio.AudioPlayer()
                .setUrl(modal[i]['content'].path.toString());
            print("Audio duration is ${audioDuration?.inMilliseconds}");
            journalPost.addAll({
              "$i": {
                "latterlId": modal[i]['latterlId'].toString(),
                "contentId": modal[i]['contentId'],
                "delivery_date": modal[i]['delivery_date'],
                "childs_id": modal[i]['childs_id'],
                "save_draft": modal[i]['save_draft'],
                "content": await dio.MultipartFile.fromFile(
                    modal[i]['content'].path.toString(),
                    filename: modal[i]['content']
                        .path
                        .toString()
                        .split("/")
                        .last
                        .toString(),
                    contentType: MediaType.parse("audio/mpeg")),
                "thumb": "",
                "duration": audioDuration?.inSeconds.toString(),
                "description": modal[i]['description'].toString(),
              },
            });
          } else {
            journalPost.addAll({
              "$i": {
                "latterlId": modal[i]['latterlId'].toString(),
                "contentId": modal[i]['contentId'],
                "delivery_date": modal[i]['delivery_date'],
                "childs_id": modal[i]['childs_id'],
                "save_draft": modal[i]['save_draft'],
                "content": await dio.MultipartFile.fromFile(
                    modal[i]['content'].path.toString(),
                    filename: modal[i]['content']
                        .path
                        .toString()
                        .split("/")
                        .last
                        .toString(),
                    contentType: MediaType.parse("image/png")),
                "thumb": "",
                "duration": "",
                "description": modal[i]['description'].toString(),
              },
            });
          }
        } else {
          if (modal[i]['content'].toString().isEmpty) {
            journalPost.addAll({
              "$i": {
                "latterlId": modal[i]['latterlId'].toString(),
                "contentId": modal[i]['contentId'],
                "delivery_date": modal[i]['delivery_date'],
                "childs_id": modal[i]['childs_id'],
                "save_draft": modal[i]['save_draft'],
                "content": modal[i]['content'],
                "thumb": modal[i]['thumb'],
                "duration": modal[i]['duration'],
                "description": modal[i]['description'].toString(),
              },
            });
          } else if (modal[i]['content'].toString().endsWith("mp4")) {
            // print("modal$i : - ${modal[i]}");
            // final videoInfo = FlutterVideoInfo();
            // var info =
            //     videoInfo.getVideoInfo(modal[i]['content'].path.toString());
            // var information = await info;
            // final fileName = await VideoThumbnail.thumbnailFile(
            //   video: "${modal[i]['content'].path.toString()}",
            //   thumbnailPath: (await getTemporaryDirectory()).path,
            //   imageFormat: ImageFormat.PNG,
            //   quality: 100,
            // );
            // var multipartFile = await http.MultipartFile.fromPath(
            //     "content", modal[i]['content'].path.toString(),
            //     contentType: MediaType.parse("video/mp4"));
            // var multipartFileThumbnail = await http.MultipartFile.fromPath(
            //     "thumb", fileName.toString(),
            //     contentType: MediaType.parse("video/mp4"));
            // print(
            //     "information : ${information?.duration.toString()} : ${(double.parse(information!.duration.toString()) / 1000).toString()}");
//very important code with multi object of array.
            journalPost.addAll({
              "$i": {
                "latterlId": modal[i]['latterlId'].toString(),
                "contentId": modal[i]['contentId'],
                "delivery_date": modal[i]['delivery_date'],
                "childs_id": modal[i]['childs_id'],
                "save_draft": modal[i]['save_draft'],
                "content": modal[i]['content'],
                "thumb": modal[i]['thumb'],
                "duration": modal[i]['duration'],
                "description": modal[i]['description'].toString(),
              },
            });
          } else if (modal[i]['content'].toString().endsWith("m4a")) {
            //Audio file uploaded in seconds formate duration and video file upload in miliseconds.

            journalPost.addAll({
              "$i": {
                "latterlId": modal[i]['latterlId'].toString(),
                "contentId": modal[i]['contentId'],
                "delivery_date": modal[i]['delivery_date'],
                "childs_id": modal[i]['childs_id'],
                "save_draft": modal[i]['save_draft'],
                "content": modal[i]['content'],
                "thumb": modal[i]['thumb'],
                "duration": modal[i]['duration'],
                "description": modal[i]['description'].toString(),
              },
            });
          } else {
            journalPost.addAll({
              "$i": {
                "latterlId": modal[i]['latterlId'].toString(),
                "contentId": modal[i]['contentId'],
                "delivery_date": modal[i]['delivery_date'],
                "childs_id": modal[i]['childs_id'],
                "save_draft": modal[i]['save_draft'],
                "content": modal[i]['content'],
                "thumb": modal[i]['thumb'],
                "duration": modal[i]['duration'],
                "description": modal[i]['description'].toString(),
              },
            });
          }
        }
      }

      var formData = dio.FormData.fromMap(journalPost);
      final response = await dio.Dio().post(url,
          data: formData,
          options: dio.Options(
            followRedirects: false,
            validateStatus: (status) => true,
            headers: header,
          ));
      log("allDetail :- ${response}");
      return response;
    } on SocketException {
      print("Exception ");
      return null;
    }
  }

  Future saveLetterToDraft(var modal) async {
    List<Map<String, dynamic?>> content = [];
    List durations = [];
    String url = "${BaseURL}letter";
    dio.Response? response;
    Map<String, dynamic> journalPost = {};
    Map<String, dynamic> childIds = {};
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}",
        'Content-Type': 'multipart/form-data',
      };
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      log(Shared.pref?.getString("accessToken").toString() ?? "");
      for (var i = 0; i < modal[0]['childs_id'].length; i++) {
        // print(modal[0]['childs_id'][i].toString());
        // request.fields['childs_id[$i]'] = modal[0]['childs_id'][i].toString();

        childIds.addAll({"$i": modal[0]['childs_id'][i]});
      }
      var childsId =
          dio.FormData.fromMap({"childs_id[]": modal[0]['childs_id'].toList()});
      print(childsId.fields);
      for (var i = 0; i < modal.length; i++) {
        if (modal[i]['content'].toString().isEmpty) {
          journalPost.addAll({
            "$i": {
              "delivery_date": modal[i]['date'].toString(),
              "childs_id": childIds,
              "content": "",
              "thumb": "",
              "duration": "",
              "description": modal[i]['description'].toString(),
              "save_draft": "draft"
            },
          });
        } else if (modal[i]['content'].path.toString().endsWith("mp4")) {
          // print("modal$i : - ${modal[i]}");
          final videoInfo = FlutterVideoInfo();
          var info =
              videoInfo.getVideoInfo(modal[i]['content'].path.toString());
          var information = await info;
          final fileName = await VideoThumbnail.thumbnailFile(
            video: "${modal[i]['content'].path.toString()}",
            thumbnailPath: (await getTemporaryDirectory()).path,
            imageFormat: ImageFormat.PNG,
            quality: 100,
          );
          var multipartFile = await http.MultipartFile.fromPath(
              "content", modal[i]['content'].path.toString(),
              contentType: MediaType.parse("video/mp4"));
          var multipartFileThumbnail = await http.MultipartFile.fromPath(
              "thumb", fileName.toString(),
              contentType: MediaType.parse("video/mp4"));
          print(
              "information : ${information?.duration.toString()} : ${(double.parse(information!.duration.toString()) / 1000).toString()}");
//very important code with multi object of array.
          journalPost.addAll({
            "$i": {
              "delivery_date": modal[i]['date'].toString(),
              "childs_id": childIds,
              "content": await dio.MultipartFile.fromFile(
                  modal[i]['content'].path.toString(),
                  filename: modal[i]['content']
                      .path
                      .toString()
                      .split("/")
                      .last
                      .toString(),
                  contentType: MediaType.parse("video/mp4")),
              "thumb": await dio.MultipartFile.fromFile(fileName.toString(),
                  filename: fileName.toString().split("/").last.toString(),
                  contentType: MediaType.parse("image/png")),
              "duration": (double.parse(information.duration.toString()) / 1000)
                  .toString(),
              "description": modal[i]['description'].toString(),
              "save_draft": "draft"
            },
          });
        } else if (modal[i]['content'].path.toString().endsWith("m4a")) {
          //Audio file uploaded in seconds formate duration and video file upload in miliseconds.
          var audioDuration = await jsAudio.AudioPlayer()
              .setUrl(modal[i]['content'].path.toString());
          print("Audio duration is ${audioDuration?.inMilliseconds}");
          journalPost.addAll({
            "$i": {
              "delivery_date": modal[i]['date'].toString(),
              "childs_id": childIds,
              "content": await dio.MultipartFile.fromFile(
                  modal[i]['content'].path.toString(),
                  filename: modal[i]['content']
                      .path
                      .toString()
                      .split("/")
                      .last
                      .toString(),
                  contentType: MediaType.parse("audio/mpeg")),
              "thumb": "",
              "duration": audioDuration?.inSeconds.toString(),
              "description": modal[i]['description'].toString(),
              "save_draft": "draft"
            },
          });
        } else {
          journalPost.addAll({
            "$i": {
              "delivery_date": modal[i]['date'].toString(),
              "childs_id": childIds,
              "content": await dio.MultipartFile.fromFile(
                  modal[i]['content'].path.toString(),
                  filename: modal[i]['content']
                      .path
                      .toString()
                      .split("/")
                      .last
                      .toString(),
                  contentType: MediaType.parse("image/png")),
              "thumb": "",
              "duration": "",
              "description": modal[i]['description'].toString(),
              "save_draft": "draft"
            },
          });
        }
      }
      journalPost.forEach((key, value) {
        print("data $key : $value");
      });
      var formData = dio.FormData.fromMap(journalPost);
      final response = await dio.Dio().post(url,
          data: formData,
          options: dio.Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: header,
          ));
      log("allDetail :- ${response}");
      return response;
    } on SocketException {
      print("Exception ");
      return null;
    }

// //   //   // try {
// //   //   //   final url = Uri.parse('https://prosperbe.com/emp_api/login');
// //   //   //   Map<String, String> requestBody = <String, String>{
// //   //   //     "emp_email": 'Caman6709@gmail.com',
// //   //   //     "password": 'Aman@12345'
// //   //   //   };

// //   //   //   var request = http.MultipartRequest('POST', url);
// //   //   //   //..fields.addAll(requestBody);

// //   //   //   var response = await request.send();
// //   //   //   final respStr = await response.stream.bytesToString();
// //   //   //   print(
// //   //   //     jsonDecode(respStr),
// //   //   //   );
// //   //   //   print("This is the Status Code$respStr");
// //   //   // } catch (error) {
// //   //   //   print(error);
// //   //   // }
  }

  Future addChildAlbumTesting(var modal) async {
    List<Map<String, dynamic?>> content = [];
    // log(modal.toString());
    List tag = [];
    List durations = [];
//     //List files = [];
    String url = "${BaseURL}test";

    tag.add(modal['tags']);
    // tag.add("3");
    // tag.add("2");
    try {
      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final httpdata = IOClient(ioc);
      var header = {
        'Accept': 'application/json',
        'Authorization':
            "Bearer ${Shared.pref?.getString("accessToken").toString()}"
      };
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(header);
      // request.fields['name'] = modal['name'];
      request.fields['childs_id'] = modal['childs_id'];

      request.fields['date'] = modal['date'];
      request.fields['description'] = modal['description'];

      request.fields['visible'] = modal['visible'];
      for (var i = 0; i < modal['tags'].length; i++) {
        request.fields['tags[$i]'] = modal['tags'][i].toString();
      }
      print(modal['tags']);

      for (var i = 0; i < modal['content'].length; i++) {
        if (modal['content'][i]['file'].path.toString().endsWith("mp4")) {
          //print("Yes video file ${modal['content'][i]['file']}");
          print("Yes video file ${modal['content'][i]['file'].path}");

          final videoInfo = FlutterVideoInfo();

          var info = videoInfo
              .getVideoInfo(modal['content'][i]['file'].path.toString());

          var information = await info;
          print(
              "${modal['content'][i]['file'].path.toString()} informations is : ${information?.duration.toString()}");

          final fileName = await VideoThumbnail.thumbnailFile(
            video: "${modal['content'][i]['file'].path.toString()}",
            thumbnailPath: (await getTemporaryDirectory()).path,
            imageFormat: ImageFormat.PNG,
            // maxHeight:
            //     64, // specify the height of the thumbnail, let the width auto-scaled to keep the source aspect ratio
            quality: 100,
          );

          var multipartFile = await http.MultipartFile.fromPath(
              "content[]", modal['content'][i]['file'].path.toString(),
              contentType: (modal['content'][i]['file']
                      .absolute
                      .path
                      .split("/")
                      .last
                      .endsWith("mp4"))
                  ? MediaType.parse("video/mp4")
                  : MediaType.parse("image/png"));
          request.files.add(multipartFile);

          var multipartFileThumbnail = await http.MultipartFile.fromPath(
              "thumb[]", fileName.toString(),
              contentType: (fileName.toString().split("/").last.endsWith("mp4"))
                  ? MediaType.parse("video/mp4")
                  : MediaType.parse("image/png"));

          request.files.add(multipartFileThumbnail);
          durations.add((double.parse(information!.duration.toString()) / 1000)
              .toString());
          // request.fields["duration[]"] = durations.toList().toString();
          durations.forEach((videoDuration) {
            request.fields["duration[$i]"] = videoDuration.toString();
            print("durations :  ${request.fields}");
          });
        } else {
          var multipartFile = await http.MultipartFile.fromPath(
              "content[]", modal['content'][i]['file'].path.toString(),
              contentType: (modal['content'][i]['file']
                      .absolute
                      .path
                      .split("/")
                      .last
                      .endsWith("mp4"))
                  ? MediaType.parse("video/mp4")
                  : MediaType.parse("image/png"));

          request.files.add(multipartFile);

          request.fields["thumb[$i]"] = "";
          request.fields["duration[$i]"] = "";
        }
      }
      var bodyData = request.send().then((response) {
        var body = http.Response.fromStream(response);

        return body;
      });
      bodyData.then((value) {});
      return bodyData;
    } on SocketException {
      print("Exception ");
      return null;
    }

// //   //   // try {
// //   //   //   final url = Uri.parse('https://prosperbe.com/emp_api/login');
// //   //   //   Map<String, String> requestBody = <String, String>{
// //   //   //     "emp_email": 'Caman6709@gmail.com',
// //   //   //     "password": 'Aman@12345'
// //   //   //   };

// //   //   //   var request = http.MultipartRequest('POST', url);
// //   //   //   //..fields.addAll(requestBody);

// //   //   //   var response = await request.send();
// //   //   //   final respStr = await response.stream.bytesToString();
// //   //   //   print(
// //   //   //     jsonDecode(respStr),
// //   //   //   );
// //   //   //   print("This is the Status Code$respStr");
// //   //   // } catch (error) {
// //   //   //   print(error);
// //   //   // }
  }
}

//   Future<http.Response> editUserProfile(Object modal) async {
//     String url =
//         BaseURL + "editProfile"; //<String, String>{'authorization': basicAuth}
//     try {
//       var body = await http.post(Uri.parse(url),
//           body: jsonEncode(modal),
//       headers: <String, String>{
//         'Content-Type': 'application/json',
//         'Accept': 'application/json',
//         'Authorization':
//             "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// log(body.body.toString());

// });
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

// Future<http.Response> Login(Object modal) async {
//     print("data $modal");
//     String username = "api@ProsperBe";
//     String password = "Vd#@fg5)@3vDO";
//     var basic = 'Basic ' + base64Encode(utf8.encode("$username:$password"));
//     String url = BaseURL + "login";
//     print("url data $url");
//     var body = await http
//         .post(Uri.parse(url), body: modal, headers: {"Authorization": basic});
//   log(body.body.toString());  print(body.body);
//     return body;
//   }

// //   // Future Login(Object modal) async {
// //   //   // print("data $modal");

// //   //   String url = "https://prosperbe.com/emp_api/login";

// //   //   // print("url data $basic");
// //   //   var bodydata = await http
// //   //       .post(Uri.parse(url), body: modal, headers: {"Authorization": basic});
// //   //   print(bodydata.body.toString());

// //   //   // try {
// //   //   //   final url = Uri.parse('https://prosperbe.com/emp_api/login');
// //   //   //   Map<String, String> requestBody = <String, String>{
// //   //   //     "emp_email": 'Caman6709@gmail.com',
// //   //   //     "password": 'Aman@12345'
// //   //   //   };

// //   //   //   var request = http.MultipartRequest('POST', url);
// //   //   //   //..fields.addAll(requestBody);

// //   //   //   var response = await request.send();
// //   //   //   final respStr = await response.stream.bytesToString();
// //   //   //   print(
// //   //   //     jsonDecode(respStr),
// //   //   //   );
// //   //   //   print("This is the Status Code$respStr");
// //   //   // } catch (error) {
// //   //   //   print(error);
// //   //   // }

// //   //   //return body;
// //   // }

// //   Future<http.Response> GetOTp(Object modal) async {
// //     print("data $modal");
// //     String url = BaseURL + "forgetPassOtp";
// //     String username = "api@ProsperBe";
// //     String password = "Vd#@fg5)@3vDO";
// //     var basic = 'Basic ' + base64Encode(utf8.encode("$username:$password"));
// //     print("url data $url");
// //     var body = await http
// //         .post(Uri.parse(url), body: modal, headers: {"Authorization": basic});
// //   log(body.body.toString());  print(body.body);
// //     return body;
// //   }

// //   Future<http.Response> forgotPassword(Object modal) async {
// //     print("data $modal");
// //     String url = BaseURL + "changeForgetPassAfterOtp";
// //     print("url data $url");
// //     String username = "api@ProsperBe";
// //     String password = "Vd#@fg5)@3vDO";
// //     var basic = 'Basic ' + base64Encode(utf8.encode("$username:$password"));
// //     print("url data $url");
// //     var body = await http
// //         .post(Uri.parse(url), body: modal, headers: {"Authorization": basic});
// //   log(body.body.toString());  print(body.body);
// //     return body;
// //   }

// //   Future<http.Response> ScheduleTask(Object modal) async {
// //     String apiKey = "E-Api-Key";
// //     LoginResponse r = LoginResponse();
// //     r.fromSharedPreference();
// //     print(r.employeeid.toString());
// //     print(r.uniqueApiKey.toString());
// //     final Map<String, String> headers = {
// //       "$apiKey": r.uniqueApiKey.toString(),
// //       "User-Id": r.employeeid.toString(),
// //     };

// //     String url = BaseURL +
// //         "addEmpPersonalTask"; //<String, String>{'authorization': basicAuth}
// //     var body = await http.post(Uri.parse(url), body: modal, headers: headers);

// //   log(body.body.toString());  print(body.body.toString());
// //     return body;
// //   }
// // //forgetPassOtp
// // //   Future<http.Response> resendOTP(Object modal) async {
// // //     String url = BaseURL + "reSendOtp";
// // //   log(body.body.toString());  var body = await http.post(Uri.parse(url), body: modal);
// // //     return body;
// // //   }

// // //   Future<http.Response> verifyOTP(Object modal) async {
// // //     String url = BaseURL + "verifyOtp";
// // //   log(body.body.toString());  var body = await http.post(Uri.parse(url), body: modal);
// // //     return body;
// // //   }

// // //   Future<http.Response> registerUSER(Object modal) async {
// // //     String url =
// // //         BaseURL + "editProfile"; //<String, String>{'authorization': basicAuth}
// // //     var body = await http.post(Uri.parse(url),
// // //         body: jsonEncode(modal),
// // //         headers: <String, String>{
// // //           'Content-Type': 'application/json',
// // //           'Accept': 'application/json',
// // //           'Authorization':
// // //               "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// // //   log(body.body.toString());      });
// // //     return body;
// // //   }

// // // //addcard
// //   Future<http.Response> getEmpDetail() async {
// //     String apiKey = "E-Api-Key";
// //     LoginResponse r = LoginResponse();
// //     r.fromSharedPreference();
// //     print(r.employeeid.toString());
// //     print(r.uniqueApiKey.toString());
// //     final Map<String, String> headers = {
// //       "$apiKey": r.uniqueApiKey.toString(),
// //       "User-Id": r.employeeid.toString(),
// //     };

// //     String url = BaseURL +
// //         "techEmpProfile"; //<String, String>{'authorization': basicAuth}
// //     var body = await http.get(Uri.parse(url), headers: headers);

// //   log(body.body.toString());  print(body.body.toString());
// //     return body;
// //   }

// //   static Future<List<GetAllProjects>> fetchProducts() async {
// //     String apiKey = "E-Api-Key";
// //     LoginResponse r = LoginResponse();
// //     r.fromSharedPreference();
// //     print(r.employeeid.toString());
// //     print(r.uniqueApiKey.toString());
// //     final Map<String, String> headers = {
// //       "$apiKey": r.uniqueApiKey.toString(),
// //       "User-Id": r.employeeid.toString(),
// //     };

// //     String url = BaseURL +
// //         "getAllProject"; //<String, String>{'authorization': basicAuth}

// //     List<GetAllProjects> category = [];
// //     var getresponse = await http.get(Uri.parse(url), headers: headers);
// //     var response = jsonDecode(getresponse.body);
// //     //print(response.body.toString());
// //     if (response['status'] == true && response['msg'] != "No Projects") {
// //       //print(response.toString());
// //       category = favouriteModelFromJson(json.decode(getresponse.body)["data"]);
// //       print("Category length ==== > ${category.length}");
// //       //globalFavouriteModel = category;
// //       return category;
// //     } else {
// //       return [];
// //     }
// //   }

// //   static Future<List<GetAllEmpPersonalTask>> fetchScheduleTask() async {
// //     String apiKey = "E-Api-Key";
// //     LoginResponse r = LoginResponse();
// //     r.fromSharedPreference();
// //     print(r.employeeid.toString());
// //     print(r.uniqueApiKey.toString());
// //     final Map<String, String> headers = {
// //       "$apiKey": r.uniqueApiKey.toString(),
// //       "User-Id": r.employeeid.toString(),
// //     };

// //     String url = BaseURL +
// //         "getAllEmpPersonalTask"; //<String, String>{'authorization': basicAuth}

// //     List<GetAllEmpPersonalTask> category = [];
// //     final response = await http.get(Uri.parse(url), headers: headers);
// //     if (response.statusCode == 200) {
// //       category = getAllEmpModelFromJson(json.decode(response.body)["data"]);
// //       print("Category length ==== > ${category.length}");
// //       //globalFavouriteModel = category;
// //       return category;
// //     } else {
// //       return [];
// //     }
// //   }

// // //headers: {"X-CMC_PRO_API_KEY": "cab79c7b-52e9-4e4b-94fc-b0f32da14799"});
// // //   Future<http.Response> addToCart(Object modal) async {
// // //     String url =
// // //         BaseURL + "addcard"; //<String, String>{'authorization': basicAuth}
// // //     var body = await http.post(Uri.parse(url),
// // //         body: jsonEncode(modal),
// // //         headers: <String, String>{
// // //           'Content-Type': 'application/json',
// // //           'Accept': 'application/json',
// // //           'Authorization':
// // //               "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// // //   log(body.body.toString());      });
// // //     return body;
// // //   }

// // //   Future<http.Response> userAddress(Object modal) async {
// // //     String url = BaseURL + "address";
// // //     var body = await http.post(Uri.parse(url),
// // //         body: jsonEncode(modal),
// // //         headers: <String, String>{
// // //           'Content-Type': 'application/json',
// // //           'Accept': 'application/json',
// // //           'Authorization':
// // //               "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// // //   log(body.body.toString());      });
// // //     return body;
// // //   }

// // //   Future<http.Response> getUserAddress() async {
// // //     String url = BaseURL + "address";
// // //     var body = await http.get(Uri.parse(url), headers: <String, String>{
// // //       'Content-Type': 'application/json',
// // //       'Accept': 'application/json',
// // //       'Authorization':
// // //           "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// // //   log(body.body.toString());  });
// // //     return body;
// // //   }

// // //   Future<http.Response> updateCustumerAddress(
// // //       var custumerAddressID, Object modal) async {
// // //     String url = BaseURL + "address/$custumerAddressID";
// // //     var body = await http
// // //         .put(Uri.parse(url), body: jsonEncode(modal), headers: <String, String>{
// // //       'Content-Type': 'application/json',
// // //       'Accept': 'application/json',
// // //       'Authorization':
// // //           "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// // //   log(body.body.toString());  });
// // //     return body;
// // //   }

// // //   Future<http.Response> deleteUserAddress(var userAddressID) async {
// // //     String url = BaseURL + "address/$userAddressID";
// // //     var body = await http.delete(Uri.parse(url), headers: <String, String>{
// // //       'Content-Type': 'application/json',
// // //       'Accept': 'application/json',
// // //       'Authorization':
// // //           "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// // //   log(body.body.toString());  });
// // //     return body;
// // //   }

// // //   Future<http.Response> deleteCart(var cartID) async {
// // //     String url = BaseURL + "addcard/$cartID";
// // //     var body = await http.delete(Uri.parse(url), headers: <String, String>{
// // //       'Content-Type': 'application/json',
// // //       'Accept': 'application/json',
// // //       'Authorization':
// // //           "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// // //   log(body.body.toString());  });
// // //     return body;
// // //   }

// // //   Future<http.Response> checkAvaliableArea(Object modal) async {
// // //     String url = BaseURL + "checkAvaliableArea";
// // //     var body = await http.post(Uri.parse(url),
// // //         body: jsonEncode(modal),
// // //         headers: <String, String>{
// // //           'Content-Type': 'application/json',
// // //           'Accept': 'application/json',
// // //           'Authorization':
// // //               "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// // //   log(body.body.toString());      });
// // //     return body;
// // //   }

// // //   Future<http.Response> getProductByCategory(var categGoryID) async {
// // //     String url = BaseURL + "getProductByCategory";
// // //     var body = await http.post(Uri.parse(url),
// // //         body: jsonEncode({"categoryId": categGoryID}),
// // //         headers: <String, String>{
// // //           'Content-Type': 'application/json',
// // //           'Accept': 'application/json',
// // //           'Authorization':
// // //               "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// // //   log(body.body.toString());      });
// // //     return body;
// // //   }

// // // //Get Apis Repository

// // //   Future<http.Response> getHomePageDetails() async {
// // //     String url = BaseURL + "home";
// // //     var body = await http.get(Uri.parse(url), headers: <String, String>{
// // //       'Content-Type': 'application/json',
// // //       'Accept': 'application/json',
// // //       'Authorization':
// // //           "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// // //   log(body.body.toString());  });
// // //     return body;
// // //   }

// // //   Future<http.Response> referAndEarn() async {
// // //     String url = BaseURL + "referEarn";
// // //     var body = await http.get(Uri.parse(url), headers: <String, String>{
// // //       'Content-Type': 'application/json',
// // //       'Accept': 'application/json',
// // //       'Authorization':
// // //           "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// // //   log(body.body.toString());  });
// // //     return body;
// // //   }

// // //   Future<http.Response> getSingleProduct(var productId) async {
// // //     String url = BaseURL + "product/$productId";
// // //   log(body.body.toString());  var body = await http.get(Uri.parse(url));
// // //     return body;
// // //   }

// // //   Future<http.Response> getSingleCategory(var categoryID) async {
// // //     String url = BaseURL + "catrgories/$categoryID";
// // //   log(body.body.toString());  var body = await http.get(Uri.parse(url));
// // //     return body;
// // //   }

// // //   Future<http.Response> getCategories() async {
// // //     String url = BaseURL + "catrgories";
// // //   log(body.body.toString());  var body = await http.get(Uri.parse(url));
// // //     return body;
// // //   }

// // //   Future<http.Response> getUser() async {
// // //     String url = BaseURL + "user";
// // //   log(body.body.toString());  var body = await http.get(Uri.parse(url));
// // //     return body;
// // //   }
// // }

// //_______________________________________________________________________________________________________________________

// class ApiRepository {
// //Post Apis Repository :-
//   Future<http.Response?> Login(var userContact, var userPassword) async {
//     String url = BaseURL + "Login?username=$userContact&password=$userPassword";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getMemberExpense() async {
//     String url = BaseURL +
//         "ExpensesMember?system_user_id=${Shared.pref.getInt("system_user_id").toString()}";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log("detail");
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getLeaderExpense() async {
//     String url = BaseURL +
//         "ExpensesLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}";
//     log(url.toString());
//     try {
//       var body = await http.post(Uri.parse(url));

//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getLeader() async {
//     String url = BaseURL +
//         "LeaderList?system_user_id=${Shared.pref.getInt("system_user_id").toString()}";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> approvedLeaderExpense(var expensesID) async {
//     String url = BaseURL +
//         "ApproveExpenseLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&expenses_id=$expensesID";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> approvedLeaderAdvances(var advances_id) async {
//     String url = BaseURL +
//         "ApproveAdvanceLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&advances_id=$advances_id";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }
//   //ApproveAdvanceLeader

//   Future<http.Response?> forwardLeaderExpense(
//       var expensesID, var leaderID) async {
//     String url = BaseURL +
//         "ForwardExpenseLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&expenses_id=$expensesID&to_leader_id=$leaderID";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> forwardLeaderAdvances(
//       var advances_id, var to_leader_id) async {
//     String url = BaseURL +
//         "ForwardAdvanceLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&advances_id=$advances_id&to_leader_id=$to_leader_id";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> rejectLeaderExpense(var expensesID, var reason) async {
//     String url = BaseURL +
//         "RejectExpenseLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&expenses_id=$expensesID&reason=$reason";
// //RejectExpenseLeader?system_user_id=7&expenses_id=5&reason=Test
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> rejectLeaderAdvances(
//       var advances_id, var reason) async {
//     String url = BaseURL +
//         "RejectAdvanceLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&advances_id=$advances_id&reason=$reason";
// //RejectExpenseLeader?system_user_id=7&expenses_id=5&reason=Test
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getLeaderTracksExpense() async {
//     String url = BaseURL +
//         "ExpenseTracks?system_user_id=${Shared.pref.getInt("system_user_id").toString()}";
// //https://schiller.expensetracks.in/ExpenseTracks?system_user_id=""
//     try {
//       var body = await http.post(Uri.parse(url));

//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getMemberTripLocations(var expId) async {
//     String url = BaseURL +
//         "ExpensesTrips?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&expenses_id=$expId";
// //https://schiller.expensetracks.in/ExpenseTracks?system_user_id=""
//     try {
//       var body = await http.post(Uri.parse(url));

//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getMemberDashboardDetail() async {
//     String url = BaseURL +
//         "DashboardMember?system_user_id=${Shared.pref.getInt("system_user_id").toString()}";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getLeaderDashboardDetail() async {
//     String url = BaseURL +
//         "DashboardLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}";
//     print(url.toString());
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getMemberTravelRequests() async {
//     String url = BaseURL +
//         "TravelRequestsMember?system_user_id=${Shared.pref.getInt("system_user_id").toString()}";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getMemberTravelRequestDetail(var travelID) async {
//     String url = BaseURL +
//         "TravelRequestDetailsMember?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&travel_request_id=$travelID";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getMemberAdvancesExpenses() async {
//     String url = BaseURL +
//         "AdvancesMember?system_user_id=${Shared.pref.getInt("system_user_id").toString()}";
//     log(url.toString());
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getLeaderAdvancesExpenses() async {
//     String url = BaseURL +
//         "AdvancesLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}";
//     log(url.toString());
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getExpenseTypes() async {
//     String url = BaseURL + "ExpenseType";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getControllerData() async {
//     String url = BaseURL +
//         "ControllerList?system_user_id=${Shared.pref.getInt("system_user_id").toString()}";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> addLeaderTrack(
//       var controllerID,
//       var trackName,
//       var description,
//       var trackType,
//       var track_frequency,
//       var budget,
//       var memberID) async {
//     String url = BaseURL +
//         "AddExpenseTrack?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&controller_id=$controllerID&name=$trackName&description=$description&track_type=$trackType&track_frequency=$track_frequency&track_budget=$budget&member_id=$memberID";
//     print(url);
//     //EditExpenseTrack?system_user_id=7&tracks_id=1&controller_id=1&name=ET1&description=ET1 TRACK&track_type=REIMBURSALE TRACK&track_frequency=RECURRING&track_budget=1000&member_id=2,3,1
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       print(e.toString());
//       return null;
//     }
//   }

//   Future<http.Response?> editLeaderTrack(
//       var controllerID,
//       var trackName,
//       var description,
//       var trackType,
//       var track_frequency,
//       var budget,
//       var memberID,
//       var trackID) async {
//     log(" ID : ${controllerID.toString()}");
//     String url = BaseURL +
//         "EditExpenseTrack?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&tracks_id=$trackID&controller_id=$controllerID&name=$trackName&description=$description&track_type=$trackType&track_frequency=$track_frequency&track_budget=$budget&member_id=$memberID";
//     print(url);
//     //EditExpenseTrack?system_user_id=7&tracks_id=trackID&controller_id=1&name=ET1&description=ET1 TRACK&track_type=REIMBURSALE TRACK&track_frequency=RECURRING&track_budget=1000&member_id=2,3,1
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       print(e.toString());
//       return null;
//     }
//   }

//   Future<http.Response?> getLeaderTrackTypes() async {
//     String url = BaseURL + "TrackType";

//     try {
//       var body = await http.get(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

// //MemberList?system_user_id=7
//   Future<http.Response?> getLeaderFrequency() async {
//     String url = BaseURL + "TrackFrequency";

//     try {
//       var body = await http.get(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getMembersDetail() async {
//     String url = BaseURL +
//         "MemberList?system_user_id=${Shared.pref.getInt("system_user_id").toString()}";

//     try {
//       var body = await http.post(Uri.parse(url));

//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getAssistanceType() async {
//     String url = BaseURL + "AssistanceType";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getNatureOfTravelData() async {
//     String url = BaseURL + "NatureOfTravel";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getOTPOnMobile(var contact) async {
//     String url =
//         BaseURL + "ForgotPassword?username=${contact.toString().trim()}";

//     try {
//       var body = await http.get(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> changePassword(
//       var userId, var otp, var password) async {
//     String url = BaseURL +
//         "ResetPassword?system_user_id=$userId&otp=$otp&new_password=$password";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> resetPassword(var oldPassword, var newpassword) async {
//     String url = BaseURL +
//         "ChangePassword?old_password=$oldPassword&new_password=$newpassword&system_user_id=${Shared.pref.getInt("system_user_id").toString()}";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

// //https://schiller.expensetracks.in/ExpenseDetailsMember?system_user_id=""&tracks_id=""&status="";
//   Future<http.Response?> getMemberExpenseDetails(var status) async {
//     String url = BaseURL +
//         "ExpenseDetailsMember?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&tracks_id=${Shared.pref.getInt("tracks_id").toString()}&status=$status";
//     try {
//       var body = await http.post(Uri.parse(url));
//       log("detail");
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getLeaderExpenseDetails(
//       var trackID, var status) async {
//     String url = BaseURL +
//         "ExpenseDetailsLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&tracks_id=$trackID&status=$status";
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getMemberAdvancesExpenseDetails(var status) async {
//     String url = BaseURL +
//         "AdvanceDetailsMember?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&tracks_id=${Shared.pref.getInt("advance_tracks_id").toString()}&status=$status";
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> approvedAssignedLeaderExpense(var expensesID) async {
//     String url = BaseURL +
//         "ApproveAssignedExpenseLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&expenses_forward_leader_id=$expensesID";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> approveAssignedAdvanceLeader(var expensesID) async {
//     String url = BaseURL +
//         "ApproveAssignedAdvanceLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&advances_forward_leader_id=$expensesID";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> rejectAssignedLeaderExpense(
//       var expensesID, var reason) async {
//     String url = BaseURL +
//         "RejectAssignedExpenseLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&expenses_forward_leader_id=$expensesID&reason=$reason";
// //RejectExpenseLeader?system_user_id=7&expenses_id=5&reason=Test
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> rejectAssignedAdvanceLeader(
//       var expensesID, var reason) async {
//     String url = BaseURL +
//         "RejectAssignedAdvanceLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&advances_forward_leader_id=$expensesID&reason=$reason";
// //RejectExpenseLeader?system_user_id=7&expenses_id=5&reason=Test
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getLeaderAdvancesExpenseDetails(
//       var trackID, var status) async {
//     String url = BaseURL +
//         "AdvanceDetailsLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&tracks_id=$trackID&status=$status";
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getLeaderExpensesAssignedLeader(var status) async {
//     String url = BaseURL +
//         "ExpensesAssignedLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&status=$status";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getLeaderAdvancesAssignedLeader(var status) async {
//     String url = BaseURL +
//         "AdvancesAssignedLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&status=$status";

//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getMemberInCompleteTripsDetails() async {
//     String url = BaseURL +
//         "TripsMember?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&trip_status=In-Complete&status=No";
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getMemberUnassignedTripDetails() async {
//     String url = BaseURL +
//         "TripsMember?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&trip_status=Complete&status=No";
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getLeaderUnassignedTripDetails() async {
//     String url = BaseURL +
//         "TripsLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&trip_status=Complete&status=No";
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> getMemberAssignedTripsDetails() async {
//     String url = BaseURL +
//         "TripsMember?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&trip_status=Complete&status=Yes";
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> memberTripEnd(
//       var tripID, var userCurrentLatitude, var userCurrentLongitute) async {
//     String url = BaseURL +
//         "EndTripMember?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&trips_id=$tripID&to_location_latitude=$userCurrentLatitude&to_location_longitude=$userCurrentLongitute";
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> addMemberExpenseImages(
//       var expenseID, List<ImageObject> _imgObjs) async {
//     String url = BaseURL +
//         "UploadExpenseFile?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&expenses_id=$expenseID";
//     try {
//       var request = http.MultipartRequest("POST", Uri.parse(url));
//       _imgObjs.map((element) async {
//         var imageMultipartFile = await http.MultipartFile.fromPath(
//             "receiptName", element.originalPath,
//             filename: element.originalPath.split("/").last);
//         request.files.add(imageMultipartFile);
//       }).toList();
//       var bodyData = request.send().then((response) {
//         // print(request.files.first.filename);
//         var body = http.Response.fromStream(response);
//         log(body.toString());
//         return body;
//       });
//       return bodyData;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> addLeaderExpenseImages(
//       var expenseID, List<ImageObject> _imgObjs) async {
//     String url = BaseURL +
//         "UploadExpenseFileLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&expenses_id=$expenseID";
//     try {
//       var request = http.MultipartRequest("POST", Uri.parse(url));
//       _imgObjs.map((element) async {
//         var imageMultipartFile = await http.MultipartFile.fromPath(
//             "receiptName", element.originalPath,
//             filename: element.originalPath.split("/").last);
//         request.files.add(imageMultipartFile);
//       }).toList();
//       var bodyData = request.send().then((response) {
//         // print(request.files.first.filename);
//         var body = http.Response.fromStream(response);
//         log(body.toString());
//         return body;
//       });
//       return bodyData;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> addTravelRequestDocument(
//       var travelRequestID, var documentName, List<ImageObject> _imgObjs) async {
//     String url = BaseURL +
//         "UploadTravelRequestFile?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&travel_request_id=${travelRequestID}&document_name=$documentName";
//     try {
//       var request = http.MultipartRequest("POST", Uri.parse(url));
//       _imgObjs.map((element) async {
//         var imageMultipartFile = await http.MultipartFile.fromPath(
//             "receiptName", element.originalPath,
//             filename: element.originalPath.split("/").last);
//         request.files.add(imageMultipartFile);
//       }).toList();
//       var bodyData = request.send().then((response) {
//         // print(request.files.first.filename);
//         var body = http.Response.fromStream(response);
//         log(body.toString());
//         return body;
//       });
//       return bodyData;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> addMemberExpense(
//       var tracks_id,
//       var expense_type_id,
//       var expense_date,
//       var amount,
//       var vendor_name,
//       var description,
//       var vendor_gst_no,
//       var vendor_gst_amount,
//       var trip_id) async {
//     log("___");
//     log(trip_id.toString());
//     String url = BaseURL +
//         "AddExpenseMember?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&tracks_id=$tracks_id&expense_type_id=$expense_type_id&expense_date=$expense_date&amount=$amount&vendor_name=${vendor_name.toString().trim()}&vendor_gst_no=$vendor_gst_no&vendor_gst_amount=$vendor_gst_amount&description=$description&latitude=${Shared.pref.getString("userlatitude").toString()}&longitude=${Shared.pref.getString("userlongitude").toString()}&trips_id=$trip_id";
//     log(url.toString());
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> addLeaderExpense(
//       var tracks_id,
//       var expense_type_id,
//       var expense_date,
//       var amount,
//       var vendor_name,
//       var description,
//       var vendor_gst_no,
//       var vendor_gst_amount,
//       var trip_id) async {
//     log("___");
//     log(trip_id.toString());
//     String url = BaseURL +
//         "AddExpenseLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&tracks_id=$tracks_id&expense_type_id=$expense_type_id&expense_date=$expense_date&amount=$amount&vendor_name=${vendor_name.toString().trim()}&vendor_gst_no=$vendor_gst_no&vendor_gst_amount=$vendor_gst_amount&description=$description&latitude=${Shared.pref.getString("userlatitude").toString()}&longitude=${Shared.pref.getString("userlongitude").toString()}&trips_id=$trip_id";
//     log(url.toString());
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> addMemberTrip(
//     var tripName,
//     var fromLocation,
//     var toLocation,
//     var currentLatitude,
//     var currentLongitude,
//   ) async {
//     String url = BaseURL +
//         "AddTripMember?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&name=$tripName&from_location=$fromLocation&to_location=$toLocation&from_location_latitude=$currentLatitude&from_location_longitude=$currentLongitude";
//     log(url.toString());
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

// //addTravelAssistance
//   Future<http.Response?> addTravelAssistance(var travelRequestId,
//       var travel_desk_assistance, var description, var assistance_date) async {
//     String url = BaseURL +
//         "AddTravelRequestDetailsMember?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&travel_request_id=$travelRequestId&travel_desk_assistance=$travel_desk_assistance&description=$description&assistance_date=$assistance_date";
//     log(url.toString());
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> addTravelRequest(
//       var travel_from_date,
//       var travel_to_date,
//       var nature_of_travel,
//       var travel_city,
//       var reason_for_travel,
//       var travel_desk_assistance_needed) async {
//     String url = BaseURL +
//         "AddTravelRequestMember?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&travel_from_date=${travel_from_date}&travel_to_date=${travel_to_date}&nature_of_travel=${nature_of_travel}&travel_city=${travel_city}&reason_for_travel=${reason_for_travel}&travel_desk_assistance_needed=${travel_desk_assistance_needed}&latitude=${Shared.pref.getString("userTravellatitude").toString()}&longitude=${Shared.pref.getString("userTravellongitude").toString()}";
//     log(url.toString());
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> addMemberAdvance(var tracks_id, var expense_date,
//       var amount, var vendor_name, var description, var lat, var long) async {
//     String url = BaseURL +
//         "AddAdvanceMember?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&tracks_id=$tracks_id&advance_date=$expense_date&amount=$amount&vendor_name=${vendor_name.toString().trim()}&description=$description&latitude=$lat&longitude=$long";
//     log(url.toString());
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<http.Response?> addLeaderAdvance(
//       var tracks_id,
//       var expense_date,
//       var amount,
//       var vendor_name,
//       var description,
//       var latitude,
//       var longitude) async {
//     String url = BaseURL +
//         "AddAdvanceLeader?system_user_id=${Shared.pref.getInt("system_user_id").toString()}&tracks_id=$tracks_id&advance_date=$expense_date&amount=$amount&vendor_name=${vendor_name.toString().trim()}&description=$description&latitude=$latitude&longitude=$longitude";
//     log(url.toString());
//     try {
//       var body = await http.post(Uri.parse(url));
//       log(body.body.toString());
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }
// //   Future<http.Response> resendOTP(Object modal) async {
// //     String url = BaseURL + "reSendOtp";
// //     try {
// //     log(body.body.toString());  var body = await http.post(Uri.parse(url), body: modal);
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }

// //https://schiller.expensetracks.in/AddExpenseMember?system_user_id=8&tracks_id=1
// //&expense_type_id=1&expense_date=20/03/2022&amount=350&vendor_name=SHREE SAI
// //&vendor_gst_no=1&vendor_gst_amount=15&description=Desc&latitude=75.56&longitude=65.67
// //   Future<http.Response> verifyOTP(Object modal) async {
// //     String url = BaseURL + "verifyOtp";
// //     try {
// //     log(body.body.toString());  var body = await http.post(Uri.parse(url), body: modal);
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }

// //   Future<http.Response> registerUSER(Object modal) async {
// //     String url =
// //         BaseURL + "editProfile"; //<String, String>{'authorization': basicAuth}
// //     try {
// //       var body = await http.post(Uri.parse(url),
// //           body: jsonEncode(modal),
// //           headers: <String, String>{
// //             'Content-Type': 'application/json',
// //             'Accept': 'application/json',
// //             'Authorization':
// //                 "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //     log(body.body.toString());      });
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }

//   Future<http.Response> editUserProfile(Object modal) async {
//     String url =
//         BaseURL + "editProfile"; //<String, String>{'authorization': basicAuth}
//     try {
//       var body = await http.post(Uri.parse(url),
//           body: jsonEncode(modal),
//           headers: <String, String>{
//             'Content-Type': 'application/json',
//             'Accept': 'application/json',
//             'Authorization':
//                 "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
//     log(body.body.toString());      });
//       return body;
//     } catch (e) {
//       return null;
//     }
//   }

// // //addcard
// //   Future<http.Response> getCartDetails() async {
// //     String url =
// //         BaseURL + "addcard"; //<String, String>{'authorization': basicAuth}
// //     try {
// //       var body = await http.get(Uri.parse(url), headers: <String, String>{
// //         'Content-Type': 'application/json',
// //         'Accept': 'application/json',
// //         'Authorization':
// //             "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //     log(body.body.toString());  });
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }

// //   Future<http.Response> addToCart(Object modal) async {
// //     String url =
// //         BaseURL + "addcard"; //<String, String>{'authorization': basicAuth}
// //     try {
// //       var body = await http.post(Uri.parse(url),
// //           body: jsonEncode(modal),
// //           headers: <String, String>{
// //             'Content-Type': 'application/json',
// //             'Accept': 'application/json',
// //             'Authorization':
// //                 "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //     log(body.body.toString());      });
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }

// //   Future<http.Response> userAddress(Object modal) async {
// //     String url = BaseURL + "address";
// //     try {
// //       var body = await http.post(Uri.parse(url),
// //           body: jsonEncode(modal),
// //           headers: <String, String>{
// //             'Content-Type': 'application/json',
// //             'Accept': 'application/json',
// //             'Authorization':
// //                 "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //     log(body.body.toString());      });
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   } //feedBack

// //   Future<http.Response> userFeedback(Object modal) async {
// //     String url = BaseURL + "feedBack";
// //     try {
// //       var body = await http.post(Uri.parse(url),
// //           body: jsonEncode(modal),
// //           headers: <String, String>{
// //             'Content-Type': 'application/json',
// //             'Accept': 'application/json',
// //             'Authorization':
// //                 "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //     log(body.body.toString());      });
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }

// //   Future<http.Response> getUserAddress() async {
// //     String url = BaseURL + "address";
// //     try {
// //       var body = await http.get(Uri.parse(url), headers: <String, String>{
// //         'Content-Type': 'application/json',
// //         'Accept': 'application/json',
// //         'Authorization':
// //             "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //     log(body.body.toString());  });
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }

// //   Future<http.Response> getParticularUserAddress(var addressID) async {
// //     String url = BaseURL + "address/$addressID";
// //     try {
// //       var body = await http.get(Uri.parse(url), headers: <String, String>{
// //         'Content-Type': 'application/json',
// //         'Accept': 'application/json',
// //         'Authorization':
// //             "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //     log(body.body.toString());  });
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }

// //   Future<http.Response> getStatesList() async {
// //     String url = BaseURL + "getState";
// //     try {
// //       var body = await http.get(Uri.parse(url), headers: <String, String>{
// //         'Content-Type': 'application/json',
// //         'Accept': 'application/json',
// //         'Authorization':
// //             "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //     log(body.body.toString());  });
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }

// //   Future<http.Response> updateCustumerAddress(
// //       var custumerAddressID, Object modal) async {
// //     String url = BaseURL + "address/$custumerAddressID";
// //     try {
// //       var body = await http.put(Uri.parse(url),
// //           body: jsonEncode(modal),
// //           headers: <String, String>{
// //             'Content-Type': 'application/json',
// //             'Accept': 'application/json',
// //             'Authorization':
// //                 "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //     log(body.body.toString());      });
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }

// //   Future<http.Response> deleteUserAddress(var userAddressID) async {
// //     String url = BaseURL + "address/$userAddressID";
// //     try {
// //       var body = await http.delete(Uri.parse(url), headers: <String, String>{
// //         'Content-Type': 'application/json',
// //         'Accept': 'application/json',
// //         'Authorization':
// //             "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //     log(body.body.toString());  });
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }

// //   Future<http.Response> deleteCart(var cartID) async {
// //     String url = BaseURL + "addcard/$cartID";
// //     try {
// //       var body = await http.delete(Uri.parse(url), headers: <String, String>{
// //         'Content-Type': 'application/json',
// //         'Accept': 'application/json',
// //         'Authorization':
// //             "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //     log(body.body.toString());  });
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }

// //   Future<http.Response> checkAvaliableArea(Object modal) async {
// //     String url = BaseURL + "checkAvaliableArea";
// //     try {
// //       var body = await http.post(Uri.parse(url),
// //           body: jsonEncode(modal),
// //           headers: <String, String>{
// //             'Content-Type': 'application/json',
// //             'Accept': 'application/json',
// //             'Authorization':
// //                 "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //     log(body.body.toString());      });
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }

// //   Future<http.Response> getProductByCategory(var categGoryID) async {
// //     if (Shared.pref.getString("uniqueToken") == null) {
// //       String url = BaseURL + "getProductIos";
// //       try {
// //         var body = await http.post(Uri.parse(url),
// //             body: jsonEncode({"categoryId": categGoryID}),
// //             headers: <String, String>{
// //               'Content-Type': 'application/json',
// //               'Accept': 'application/json',
// //               'Authorization':
// //                   "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //       log(body.body.toString());      });
// //         return body;
// //       } catch (e) {
// //         return null;
// //       }
// //     } else {
// //       String url = BaseURL + "getProductByCategory";
// //       try {
// //         var body = await http.post(Uri.parse(url),
// //             body: jsonEncode({"categoryId": categGoryID}),
// //             headers: <String, String>{
// //               'Content-Type': 'application/json',
// //               'Accept': 'application/json',
// //               'Authorization':
// //                   "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //       log(body.body.toString());      });
// //         return body;
// //       } catch (e) {
// //         return null;
// //       }
// //     }
// //   }

// //   Future<http.Response> placeOrder(Object modal) async {
// //     String url = BaseURL + "placeOrde";
// //     print("_________");
// //     print(url);
// //     print(modal.toString());
// //     print("token ${Shared.pref.getString("uniqueToken").toString()}");
// //     print("_________");
// //     // log(jsonEncode(modal));
// //     try {
// //       var body = await http.post(Uri.parse(url),
// //           body: jsonEncode(modal),
// //           headers: <String, String>{
// //             'Content-Type': 'application/json',
// //             'Accept': 'application/json',
// //             'Authorization':
// //                 "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //     log(body.body.toString());      });
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }
// // //placeOrde
// // //Get Apis Repository

// //   Future<http.Response> getHomePageDetails() async {
// //     if (Shared.pref.getString("uniqueToken") == null) {
// //       String url = BaseURL + "iosHome";
// //       try {
// //         var body = await http.get(Uri.parse(url), headers: <String, String>{
// //           'Content-Type': 'application/json',
// //           'Accept': 'application/json'
// //       log(body.body.toString());  });
// //         return body;
// //       } catch (e) {
// //         return null;
// //       }
// //     } else {
// //       String url = BaseURL + "home";
// //       try {
// //         var body = await http.get(Uri.parse(url), headers: <String, String>{
// //           'Content-Type': 'application/json',
// //           'Accept': 'application/json',
// //           'Authorization':
// //               "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //       log(body.body.toString());  });
// //         return body;
// //       } catch (e) {
// //         return null;
// //       }
// //     }
// //   }

// //   Future<http.Response> referAndEarn() async {
// //     String url = BaseURL + "referEarn";
// //     try {
// //       var body = await http.get(Uri.parse(url), headers: <String, String>{
// //         'Content-Type': 'application/json',
// //         'Accept': 'application/json',
// //         'Authorization':
// //             "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //     log(body.body.toString());  });
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }

// //   Future<http.Response> getMyOrders() async {
// //     String url = BaseURL + "placeOrde";
// //     try {
// //       var body = await http.get(Uri.parse(url), headers: <String, String>{
// //         'Content-Type': 'application/json',
// //         'Accept': 'application/json',
// //         'Authorization':
// //             "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //     log(body.body.toString());  });
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }

// // //https://chiranjeevani.com/api/placeOrde
// //   // Future<http.Response> getSingleProduct(var productId) async {
// //   //   String url = BaseURL + "product/$productId";
// //   //   try {
// //   //   log(body.body.toString());  var body = await http.get(Uri.parse(url));
// //   //     return body;
// //   //   } catch (e) {
// //   //     return null;
// //   //   }
// //   // }

// //   // Future<http.Response> getSingleCategory(var categoryID) async {
// //   //   String url = BaseURL + "catrgories/$categoryID";
// //   // log(body.body.toString());  var body = await http.get(Uri.parse(url));
// //   //   return body;
// //   // }

// //   // Future<http.Response> getCategories() async {
// //   //   String url = BaseURL + "catrgories";
// //   // log(body.body.toString());  var body = await http.get(Uri.parse(url));
// //   //   return body;
// //   // }

// //   Future<http.Response> getUser() async {
// //     String url = BaseURL + "user";
// //     try {
// //       var body = await http.get(Uri.parse(url), headers: <String, String>{
// //         'Content-Type': 'application/json',
// //         'Accept': 'application/json',
// //         'Authorization':
// //             "Bearer ${Shared.pref.getString("uniqueToken").toString()}"
// //     log(body.body.toString());  });
// //       return body;
// //     } catch (e) {
// //       return null;
// //     }
// //   }
// }
