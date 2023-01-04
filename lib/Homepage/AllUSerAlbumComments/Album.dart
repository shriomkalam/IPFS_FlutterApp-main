import 'dart:convert';
import 'dart:developer';

import 'package:comment_box/comment/comment.dart';
import 'package:comment_tree/data/comment.dart';
import 'package:comment_tree/widgets/comment_tree_widget.dart';
import 'package:comment_tree/widgets/tree_theme_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

import '../../Api_Repository/ApiRepository.dart';
import '../../StateManagement/MyController.dart';
import '../../TimelineUser/UserAlbumComments/UserAlbumComments.dart';

class AllUserAlbum extends StatefulWidget {
  const AllUserAlbum({Key? key}) : super(key: key);

  @override
  State<AllUserAlbum> createState() => _AllUserAlbumState();
}

class _AllUserAlbumState extends State<AllUserAlbum> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController commentController = TextEditingController();

  MyController controller = Get.put(MyController());
  FocusNode focusNode = FocusNode();
  void albumComment(albumId, comment) {
    ApiRepository().addAlbumComments({
      "albums_id": albumId.toString(),
      "comment": comment.toString()
    }).then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        log(value.toString());

        // } else
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            ApiRepository().getUserChildAlbumsComments(albumId).then((value) {
              if (value != null) {
                var jsonData = jsonDecode(value);
                if (jsonData['message'].toString() == "Unauthenticated.") {
                  Get.offAllNamed("/Login");
                } else {
                  if (jsonData['status'] == 200 &&
                      jsonData['success'] == true) {
                    log(jsonData['data'].toString());
                    UserAlbumComments userAlbumComments =
                        UserAlbumComments.fromJson(jsonData);
                    controller
                        .updatealbumComments(userAlbumComments.albumComments);
                    //controller.updatealbumID(0);
                  } else {
                    // Constant.showSnackbar(msg: jsonData['message']);

                    // Shared.get().then((sharedPreference) {
                    //   sharedPreference.setBool("login", false);
                    // });

                  }
                }
              } else {
                // Constant.showSnackbar(msg: "No Internet connection");
              }
            });
            // getUSerTimelineAlbums(Shared.pref?.getString("childId"));
            //getUSerTimelineAlbums(userchildrens.data[0].childsId);
          } else {
            //Constant.showSnackbar(msg: jsonData['message']);
            // Shared.get().then((sharedPreference) {
            //   sharedPreference.setBool("login", false);
            // });
          }
        }
      } else {
        //Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void albumCommentReply(albumId, comment, commentID) {
    ApiRepository().addAlbumCommentsReply({
      "albums_id": albumId.toString(),
      "comment": comment.toString(),
      "comment_id": commentID.toString()
    }).then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        log(value.toString());

        // } else
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            controller.updatecommentID(0);
            ApiRepository().getUserChildAlbumsComments(albumId).then((value) {
              if (value != null) {
                var jsonData = jsonDecode(value);
                if (jsonData['message'].toString() == "Unauthenticated.") {
                  Get.offAllNamed("/Login");
                } else {
                  if (jsonData['status'] == 200 &&
                      jsonData['success'] == true) {
                    log(jsonData['data'].toString());
                    UserAlbumComments userAlbumComments =
                        UserAlbumComments.fromJson(jsonData);
                    controller
                        .updatealbumComments(userAlbumComments.albumComments);
                    //controller.updatealbumID(0);
                  } else {
                    // Constant.showSnackbar(msg: jsonData['message']);

                    // Shared.get().then((sharedPreference) {
                    //   sharedPreference.setBool("login", false);
                    // });

                  }
                }
              } else {
                // Constant.showSnackbar(msg: "No Internet connection");
              }
            });
            // getUSerTimelineAlbums(Shared.pref?.getString("childId"));
            //getUSerTimelineAlbums(userchildrens.data[0].childsId);
          } else {
            //Constant.showSnackbar(msg: jsonData['message']);
            // Shared.get().then((sharedPreference) {
            //   sharedPreference.setBool("login", false);
            // });
          }
        }
      } else {
        //Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    Widget body() {
      return Container(
        height: height * 0.78,
        width: width,
        // color: Colors.yellow,
        child: Container(
          child: Obx(() {
            return ListView.builder(
                shrinkWrap: true,
                itemCount:
                    controller.albumComments.value.albumComments?.length ?? 0,
                itemBuilder: (cnt, index) {
                  return CommentTreeWidget<Comment, Comment>(
                    Comment(
                        avatar: 'null',
                        userName:
                            '${controller.albumComments.value.albumComments?[index].userName}',
                        content:
                            '${controller.albumComments.value.albumComments?[index].comment}',
                        time:
                            '${controller.albumComments.value.albumComments?[index].date}',
                        commentId: controller
                            .albumComments.value.albumComments?[index].id
                            .toString()),
                    controller.albumComments.value.albumComments?[index]
                            .chlildComments
                            ?.map(
                              (reply) => Comment(
                                  avatar: 'null',
                                  userName: '${reply.userName}',
                                  content: '${reply.comment}',
                                  time: '${reply.date}',
                                  commentId: '${reply.userId}'),
                            )
                            .toList() ??
                        [],
                    treeThemeData: TreeThemeData(
                        lineColor: Color(0xFF6790D3), lineWidth: 3),
                    avatarRoot: (context, data) => PreferredSize(
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: Colors.transparent,
                        backgroundImage: AssetImage('assets/images/child.png'),
                      ),
                      preferredSize: Size.fromRadius(18),
                    ),
                    avatarChild: (context, data) => PreferredSize(
                      child: CircleAvatar(
                        radius: 12,
                        backgroundColor: Colors.transparent,
                        backgroundImage: AssetImage('assets/images/child.png'),
                      ),
                      preferredSize: Size.fromRadius(12),
                    ),
                    contentChild: (context, data) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 8, horizontal: 8),
                            decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(12)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${data.userName}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .caption
                                          ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black,
                                          ),
                                    ),
                                    Text(
                                      '${data.time}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .caption
                                          ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 4,
                                ),
                                Text(
                                  '${data.content}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .caption
                                      ?.copyWith(
                                          fontWeight: FontWeight.w300,
                                          color: Colors.black,
                                          fontSize: 16),
                                ),
                              ],
                            ),
                          ),
                          // SizedBox(
                          //   height: 4,
                          // ),
                          // DefaultTextStyle(
                          //   style: Theme.of(context)
                          //       .textTheme
                          //       .caption!
                          //       .copyWith(
                          //           color: Colors.grey[700],
                          //           fontWeight: FontWeight.bold),
                          //   child: Padding(
                          //     padding: EdgeInsets.only(top: 4),
                          //     child: Row(
                          //       children: [
                          //         SizedBox(
                          //           width: 14,
                          //         ),
                          //         Text('Reply'),
                          //       ],
                          //     ),
                          //   ),
                          // )
                        ],
                      );
                    },
                    contentRoot: (context, data) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 8, horizontal: 8),
                            decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(12)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${data.userName}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .caption
                                          ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black),
                                    ),
                                    Text(
                                      '${data.time}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .caption
                                          ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 4,
                                ),
                                Text(
                                  '${data.content}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .caption!
                                      .copyWith(
                                          fontWeight: FontWeight.w300,
                                          color: Colors.black,
                                          fontSize: 16),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 4,
                          ),
                          DefaultTextStyle(
                            style: Theme.of(context)
                                .textTheme
                                .caption!
                                .copyWith(
                                    color: Colors.grey[700],
                                    fontWeight: FontWeight.bold),
                            child: Padding(
                              padding: EdgeInsets.only(top: 4),
                              child: Row(
                                children: [
                                  // SizedBox(
                                  //   width: 8,
                                  // ),
                                  // // Text('Like'),
                                  SizedBox(
                                    width: 14,
                                  ),
                                  TextButton(
                                    child: Text('Reply'),
                                    onPressed: () {
                                      print(
                                          "reply ${data.userName} ${data.content} ${data.commentId}");
                                      controller.updatecommentID(
                                          data.commentId.toString());
                                      FocusScope.of(context)
                                          .requestFocus(focusNode);
                                    },
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      );
                    },
                  );
                });
          }),
          padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            splashRadius: 22,
            constraints: const BoxConstraints(maxWidth: 40),
            onPressed: () {},
            alignment: Alignment.centerLeft,
            visualDensity: VisualDensity.comfortable,
            icon: const Image(image: AssetImage("assets/images/Menu.png")),
          ),
        ],
        iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
        title: const Text("Comments",
            style: TextStyle(
                color: Color(0xFF6790D3),
                fontFamily: "Montserrat",
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
                fontSize: 16)),
      ),
      //resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: body(),
      bottomSheet: BottomSheet(
          shape: StadiumBorder(),
          onClosing: () {},
          enableDrag: false,
          builder: ((context) {
            return Container(
              height: height * 0.1,
              decoration: BoxDecoration(
                  //  color: Colors.red,
                  border: Border.all(color: Colors.grey.shade100),
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10))),
              child: ListTile(
                shape: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade100),
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10))),
                visualDensity: VisualDensity.comfortable,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                horizontalTitleGap: 20,
                tileColor: Colors.grey[100],
                leading: Container(
                  height: 40.0,
                  width: 40.0,
                  decoration: new BoxDecoration(
                      //  color: Colors.blue,
                      borderRadius: new BorderRadius.all(Radius.circular(50))),
                  child: CircleAvatar(
                      backgroundColor: Colors.transparent,
                      radius: 50,
                      backgroundImage: AssetImage('assets/images/child.png')),
                ),
                title: Form(
                  key: formKey,
                  child: TextFormField(
                    focusNode: focusNode,
                    autofocus: false,
                    // maxLines: 4,
                    minLines: 1,

                    // focusNode: FocusScopeNode(),
                    // cursorColor: textColor,
                    style: TextStyle(color: Colors.black, fontSize: 14),
                    controller: commentController,
                    decoration: InputDecoration(
                      isCollapsed: false,
                      // enabledBorder: UnderlineInputBorder(
                      //   borderSide: BorderSide(color: Colors.black),
                      // ),
                      // focusedBorder: UnderlineInputBorder(
                      //   borderSide: BorderSide(color: Colors.black),
                      // ),
                      // border: UnderlineInputBorder(
                      //   borderSide: BorderSide(color: Colors.black),
                      // ),
                      // // labelText: "labelText",

                      hintText: "Write comment",
                      // focusColor: Colors.red,
                      // fillColor: Colors.green,
                      labelStyle: TextStyle(color: Colors.blue),
                    ),
                    validator: (value) =>
                        value!.isEmpty ? "Please write comment" : null,
                  ),
                ),
                trailing: GestureDetector(
                    onTap: () {
                      if (formKey.currentState!.validate()) {
                        print(commentController.text.toString());
                        print(
                            "id ${controller.albumIDs.value.albumID.toString()} commentID ${controller.commentID.value.commentID == 0}");
                        // setState(() {
                        //   var value = {
                        //     'name': 'New User',
                        //     'pic':
                        //         'https://lh3.googleusercontent.com/a-/AOh14GjRHcaendrf6gU5fPIVd8GIl1OgblrMMvGUoCBj4g=s400',
                        //     'message': commentController.text
                        //   };
                        //   //filedata.insert(0, value);
                        // });
                        if (controller.commentID.value.commentID == 0) {
                          albumComment(
                              controller.albumIDs.value.albumID.toString(),
                              commentController.text.toString());
                          commentController.clear();
                          FocusScope.of(context).unfocus();
                        } else {
                          albumCommentReply(
                              controller.albumIDs.value.albumID.toString(),
                              commentController.text.toString(),
                              controller.commentID.value.commentID);
                          commentController.clear();
                          FocusScope.of(context).unfocus();
                        }
                      } else {
                        print("Not validated");
                      }
                      // FocusScope.of(context).unfocus();
                    },
                    child:
                        Icon(Icons.send, size: 30, color: Color(0xFF8AB6FF))),
              ),
            );
          })),
    );
  }
}
