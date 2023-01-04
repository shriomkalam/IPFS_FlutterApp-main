import 'package:chip_list/chip_list.dart';
import 'package:comment_box/comment/comment.dart';
import 'package:drag_select_grid_view/drag_select_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:like_button/like_button.dart';
import 'package:share_plus/share_plus.dart';

import 'SelectableItem.dart';

class UsersAlbumImages extends StatefulWidget {
  const UsersAlbumImages({Key? key}) : super(key: key);

  @override
  State<UsersAlbumImages> createState() => _UsersAlbumImagesState();
}

class _UsersAlbumImagesState extends State<UsersAlbumImages> {
  final controller = DragSelectGridViewController();
  final formKey = GlobalKey<FormState>();
  final TextEditingController commentController = TextEditingController();

  List filedata = [
    {
      'name': 'Adeleye Ayodeji',
      'pic': 'https://picsum.photos/300/30',
      'message': 'I love to code'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
    {
      'name': 'Adeleye Ayodeji',
      'pic': 'https://picsum.photos/300/30',
      'message': 'I love to code'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
    {
      'name': 'Adeleye Ayodeji',
      'pic': 'https://picsum.photos/300/30',
      'message': 'I love to code'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
    {
      'name': 'Biggi Man',
      'pic': 'https://picsum.photos/300/30',
      'message': 'Very cool'
    },
  ];
  List<String> options = [
    'family trip',
    'walking for the first time',
    'Birthday'
  ];
  @override
  void initState() {
    super.initState();
    controller.addListener(scheduleRebuild);
  }

  @override
  void dispose() {
    controller.removeListener(scheduleRebuild);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // print("my controller ${controller.value.selectedIndexes.isEmpty}");
    // if (controller.value.selectedIndexes.isNotEmpty) {
    //   print("hey ${Get.isBottomSheetOpen} ");
    //   if (Get.isBottomSheetOpen == true) {
    //     print("heyfgsdf ${Get.isBottomSheetOpen} ");
    //   } else {
    //     print("br ${Get.isBottomSheetOpen} ");
    //     Future.delayed(Duration(milliseconds: 100)).then((value) {
    //       print(value.toString());
    //     });
    //   }
    // }
    Widget commentChild(data) {
      return ListView(
        children: [
          for (var i = 0; i < data.length; i++)
            Padding(
              padding: const EdgeInsets.fromLTRB(2.0, 8.0, 2.0, 0.0),
              child: ListTile(
                trailing: const Text("1 hour ago",
                    // textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF818181),
                      fontFamily: "Montserrat",
                      fontWeight: FontWeight.w400,
                      letterSpacing: 1,
                    )),
                leading: GestureDetector(
                  onTap: () async {
                    // Display the image in large form.
                    print("Comment Clicked");
                  },
                  child: Container(
                    height: 50.0,
                    width: 50.0,
                    decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.all(Radius.circular(50))),
                    child: CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 50,
                        backgroundImage: NetworkImage(data[i]['pic'] + "$i")),
                  ),
                ),
                title: Text(
                  data[i]['name'],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(data[i]['message']),
              ),
            )
        ],
      );
    }

    Widget body() {
      return DragSelectGridView(
          itemCount: 5,
          gridController: controller,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 1, crossAxisSpacing: 1, crossAxisCount: 3),
          itemBuilder: (context, index, selected) {
            // if (controller.value.selectedIndexes.isNotEmpty) {
            //   for (var i = 0; i < 1; i++) {
            //     print("value of get is ${Get.isBottomSheetOpen}");
            //   }

            //   // if (Get.isBottomSheetOpen == false) {
            //   //   Get.bottomSheet(BottomSheet(
            //   //       onClosing: () {},
            //   //       builder: (cnt) {
            //   //         return Container(
            //   //           color: Colors.orange,
            //   //         );
            //   //       }));
            //   //  }
            // }
            return SelectableItem(
              index: index,
              color: Colors.white,
              selected: selected,
            );
          });
      // itemBuilder: (cnt, index) {
      //   return GestureDetector(
      //     child: Image.network(
      //       "https://i.pinimg.com/550x/7e/ea/31/7eea31e289d88f4e320684fb433d340d.jpg",
      //       fit: BoxFit.cover,
      //     ),
      //     onTap: () {},
      //   );
      // });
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
          title: Column(
            children: const [
              Text("1Y-2M-22Ds old",
                  style: TextStyle(
                      color: Colors.black,
                      fontFamily: "Montserrat",
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1,
                      fontSize: 14)),
              Text("1Y-2M-22Ds old",
                  style: TextStyle(
                      color: Color(0xFF818181),
                      fontFamily: "Montserrat",
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1,
                      fontSize: 12)),
            ],
          ),
        ),
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body: body(),
        bottomSheet: controller.value.selectedIndexes.toList().isNotEmpty
            ? 
            BottomSheet(
                onClosing: () {},
                builder: (cnt) {
                  return Container(
                    decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                              blurRadius: 5,
                              color: Colors.grey.shade300,
                              blurStyle: BlurStyle.outer,
                              spreadRadius: 0)
                        ],
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20))),
                    height: height * 0.07,
                    width: width,
                    child: Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: height * 0.05,
                            //color: Colors.blue,
                            child: const LikeButton(),
                          ),
                        ),
                        Expanded(
                          child: SizedBox(
                              height: height * 0.05,
                              //color: Colors.yellow,
                              child: IconButton(
                                  onPressed: () {
                                    Get.back();
                                    Get.bottomSheet(BottomSheet(
                                        backgroundColor: Colors.transparent,
                                        onClosing: () {},
                                        builder: (cnt) {
                                          return Container(
                                            //color: Colors.red,
                                            height: height * 0.6,
                                            width: width,
                                            decoration: BoxDecoration(
                                                color: Colors.white,
                                                boxShadow: [
                                                  BoxShadow(
                                                      blurRadius: 2,
                                                      color:
                                                          Colors.grey.shade300,
                                                      blurStyle:
                                                          BlurStyle.outer,
                                                      spreadRadius: 0)
                                                ],
                                                borderRadius: const BorderRadius.only(
                                                    topLeft:
                                                        Radius.circular(20),
                                                    topRight:
                                                        Radius.circular(20))),
                                            child: CommentBox(
                                              userImage:
                                                  "https://lh3.googleusercontent.com/a-/AOh14GjRHcaendrf6gU5fPIVd8GIl1OgblrMMvGUoCBj4g=s400",
                                              labelText: 'Write a comment...',
                                              withBorder: false,
                                              errorText:
                                                  'Comment cannot be blank',
                                              sendButtonMethod: () {
                                                if (formKey.currentState!
                                                    .validate()) {
                                                  print(commentController.text);
                                                  setState(() {
                                                    var value = {
                                                      'name': 'Aman',
                                                      'pic':
                                                          'https://lh3.googleusercontent.com/a-/AOh14GjRHcaendrf6gU5fPIVd8GIl1OgblrMMvGUoCBj4g=s400',
                                                      'message':
                                                          commentController.text
                                                    };
                                                    filedata.insert(0, value);
                                                  });
                                                  commentController.clear();
                                                  FocusScope.of(context)
                                                      .unfocus();
                                                } else {
                                                  print("Not validated");
                                                }
                                              },
                                              formKey: formKey,
                                              commentController:
                                                  commentController,
                                              // backgroundColor: Colors.black,
                                              textColor: const Color(0xFF33568F),
                                              sendWidget: const Icon(Icons.send,
                                                  size: 30,
                                                  color: Color(0xFF8AB6FF)),
                                              child: commentChild(filedata),
                                            ),
                                          );
                                        }));
                                    //Get.toNamed("/AllUserAlbum");
                                  },
                                  icon: Image(
                                    image:
                                        const AssetImage("assets/images/Comment.png"),
                                    alignment: Alignment.center,
                                    height: height * 0.03,
                                  ),
                                  padding: const EdgeInsets.all(0))),
                        ),
                        Expanded(
                          child: SizedBox(
                              height: height * 0.05,
                              //color: Colors.deepPurple,
                              child: IconButton(
                                  onPressed: () {
                                    Share.share(
                                        "https://pediatriccenterofroundrock.com/wp-content/uploads/2014/08/baby.jpg");
                                  },
                                  icon: Image(
                                    image:
                                        const AssetImage("assets/images/Share.png"),
                                    alignment: Alignment.center,
                                    height: height * 0.03,
                                  ),
                                  padding: const EdgeInsets.all(0))),
                        ),
                        Expanded(
                          child: Container(
                              height: height * 0.05,
                              //color: Colors.amber,
                              alignment: Alignment.center,
                              child: IconButton(
                                  onPressed: () {
                                    Get.defaultDialog(
                                        barrierDismissible: false,
                                        title: "",
                                        contentPadding: const EdgeInsets.all(0),
                                        content: SizedBox(
                                          //color: Colors.red,
                                          height: height * 0.2,
                                          width: width,
                                          child: SingleChildScrollView(
                                            physics: const ScrollPhysics(),
                                            child: SizedBox(
                                                width: width,
                                                //color: Colors.amber,
                                                child: ChipList(
                                                  extraOnToggle: (v) {
                                                    Get.back();
                                                  },
                                                  axis: Axis.horizontal,

                                                  shouldWrap: true,
                                                  listOfChipNames: options,
                                                  activeBgColorList: const [
                                                    Colors.green
                                                  ],
                                                  inactiveBgColorList: [
                                                    Colors.grey.shade50
                                                  ],
                                                  // activeTextColorList: [],
                                                  // inactiveTextColorList: [],
                                                  // activeBorderColorList: [],
                                                  inactiveBorderColorList: [
                                                    Colors.grey.shade200
                                                  ],
                                                  listOfChipIndicesCurrentlySeclected: const [
                                                    0
                                                  ],
                                                )),
                                          ),
                                        ));
                                  },
                                  icon: Image(
                                    image: const AssetImage(
                                        "assets/images/favInActive.png"),
                                    alignment: Alignment.center,
                                    height: height * 0.03,
                                  ),
                                  padding: const EdgeInsets.all(0))),
                        ),
                      ],
                    ),
                  );
                })
            : const Text(""));
  }

  void scheduleRebuild() => setState(() {});
}
