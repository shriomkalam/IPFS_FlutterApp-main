import 'package:chip_list/chip_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/Constant/ConstantDetail.dart';

class Favorites extends StatefulWidget {
  const Favorites({Key? key}) : super(key: key);

  @override
  State<Favorites> createState() => _FavoritesState();
}

class _FavoritesState extends State<Favorites> {
  
  TextEditingController addTag = TextEditingController();
int _currentIndex = 0;
  List<String> options = [
    'add +',
    'family trip',
    'walking for the first time',
    'Birthday',
  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    Widget body() {
      return Column(
        children: [
          // Container(
          //   height: height * 0.15,
          //   //  color: Colors.red,
          // ),
          Expanded(
              child: ListView.builder(
                  itemCount: 5,
                  itemBuilder: ((context, index) {
                    return Container(
                     
                      // color: Colors.blue,
                      child: Column(
                        children: [
                          Container(
                            width: width,
                            //  color: Colors.red,
                            alignment: Alignment.centerLeft,
                            child: const ListTile(
                              minLeadingWidth: 5,
                              horizontalTitleGap: 5,
                              leading: VerticalDivider(
                                // width: 5,
                                endIndent: 5,
                                indent: 5,
                                thickness: 5,
                                color: Color(0xFFFFA02F),
                              ),
                              title: Text("walking for the first time",
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                      fontFamily: "Montserrat",
                                      fontWeight: FontWeight.w400,
                                      letterSpacing: 1,
                                      fontSize: 16)),
                            ),
                          ),
                          SizedBox(
                            // color: Colors.blue,
                            height: height * 0.36,
                            child: GridView.builder(
                                scrollDirection: Axis.horizontal,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                        mainAxisSpacing: 5,
                                        crossAxisSpacing: 5,
                                        crossAxisCount: 2),
                                itemBuilder: (cnt, index) {
                                  return Container(
                                    color: Colors.yellow,
                                    child: Image.network(
                                      "https://images.news18.com/ibnlive/uploads/2021/11/baby-boy-16372988583x2.jpg?impolicy=website&width=510&height=356",
                                      fit: BoxFit.cover,
                                    ),
                                  );
                                }),
                          )
                        ],
                      ),
                    );
                  }))),
        ],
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
              onPressed: () {
                addTag.clear();
                Get.bottomSheet(BottomSheet(
                    backgroundColor: Colors.white,
                    enableDrag: false,
                    onClosing: () {},
                    builder: (context) {
                      return SizedBox(
                        // color: Colors.red,
                        height: height * 0.3,
                        child: Column(
                          children: [
                            Card(
                              margin: EdgeInsets.zero,
                              elevation: 0.2,
                              child: SizedBox(
                                width: width,
                                height: height * 0.05,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      margin:
                                          const EdgeInsets.symmetric(horizontal: 2),
                                      //color: Colors.green,
                                      alignment: Alignment.centerRight,
                                      child: const Icon(
                                        Icons.filter_alt_rounded,
                                        color: Color(0xFF6790D3),
                                      ),
                                    ),
                                    Container(
                                      margin:
                                          const EdgeInsets.symmetric(horizontal: 2),
                                      //color: Colors.blueAccent,
                                      alignment: Alignment.centerLeft,
                                      child: const Text("filter by tag",
                                          style: TextStyle(
                                              color: Color(0xFF6790D3),
                                              fontFamily: "Montserrat",
                                              fontWeight: FontWeight.w600,
                                              fontSize: 16)),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              child: SizedBox(
                                //color: Colors.yellow,
                                width: width,
                                child: SingleChildScrollView(
                                  physics: const ScrollPhysics(),
                                  child: SizedBox(
                                      width: width,
                                      //color: Colors.amber,
                                      child: ChipList(
                                        axis: Axis.horizontal,

                                        shouldWrap: true,
                                        listOfChipNames: options,
                                        activeBgColorList: const [Colors.green],
                                        inactiveBgColorList: [
                                          Colors.grey.shade50
                                        ],
                                        // activeTextColorList: [],
                                        // inactiveTextColorList: [],
                                        // activeBorderColorList: [],
                                        inactiveBorderColorList: [
                                          Colors.grey.shade200
                                        ],
                                        listOfChipIndicesCurrentlySeclected: [
                                          _currentIndex
                                        ],
                                        extraOnToggle: (val) {
                                          if (val == 0) {
                                            print(_currentIndex.toString());
                                            print(options.length.toString());
                                            setState(() {
                                              _currentIndex = val;
                                            });

                                            Get.back();
                                            Get.defaultDialog(
                                                title: "Add tag",
                                                titleStyle: const TextStyle(
                                                  color: Color(0xFF6790D3),
                                                  fontFamily: "Montserrat",
                                                  fontWeight: FontWeight.w600,
                                                  letterSpacing: 1,
                                                ),
                                                content: TextField(
                                                    autofocus: false,
                                                    keyboardType:
                                                        TextInputType.text,
                                                    inputFormatters: [
                                                      FilteringTextInputFormatter
                                                          .allow(RegExp(
                                                              "[a-zA-z ]")),
                                                      FilteringTextInputFormatter
                                                          .deny(RegExp("[_]"))
                                                    ],
                                                    maxLength: 20,
                                                    // obscureText: isPassword,
                                                    controller: addTag,
                                                    decoration: const InputDecoration(
                                                        counter: Offstage(),
                                                        border:
                                                            InputBorder.none,
                                                        fillColor:
                                                            Color(0xfff3f3f4),
                                                        filled: true)),
                                                actions: [
                                                  SizedBox(
                                                    width: width,
                                                    //color: Colors.red,
                                                    child: Row(
                                                      children: [
                                                        Expanded(
                                                          child: TextButton(
                                                              onPressed: () {
                                                                Get.back();
                                                              },
                                                              child: const Text(
                                                                "Cancel",
                                                                style: TextStyle(
                                                                    color: Color(
                                                                        0xFF818181)),
                                                              )),
                                                        ),
                                                        Expanded(
                                                          child: TextButton(
                                                              onPressed: () {
                                                                if (addTag.text
                                                                    .isEmpty) {
                                                                  Constant.showSnackbar(
                                                                      msg:
                                                                          "Please Enter Valid Tag");
                                                                } else {
                                                                  options.add(addTag
                                                                      .text
                                                                      .toString());
                                                                  Get.back();
                                                                }
                                                              },
                                                              child: const Text(
                                                                "Add",
                                                                style: TextStyle(
                                                                    color: Color(
                                                                        0xFF818181)),
                                                              )),
                                                        )
                                                      ],
                                                    ),
                                                  )
                                                ]);
                                          } else {
                                            setState(() {
                                              _currentIndex = val;
                                            });

                                            Get.back();
                                          }
                                        },
                                    
                                    
                                    
                                      )
                                      
                                      
                                      ),
                                ),
                              ),
                            ),
                            // Container(
                            //   color: Colors.red,
                            //   child: ElevatedButton(
                            //       onPressed: () {}, child: Text("data")),
                            // )
                          ],
                        ),
                      );
                    }));
              },
              alignment: Alignment.centerLeft,
              visualDensity: VisualDensity.comfortable,
              icon: const Icon(
                Icons.filter_alt_rounded,
                color: Color(0xFF818181),
              ),
              //icon: Image(image: AssetImage("assets/images/Fav.png")),
            ),
          ],
          iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
          title: const Text("Favorites",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF6790D3),
                fontFamily: "Montserrat",
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              )),
        ),
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body: body());
  }
}
// To parse this JSON data, do
//
//     final signUp = signUpFromJson(jsonString);
