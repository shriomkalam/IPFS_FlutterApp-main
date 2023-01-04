import 'package:flutter/material.dart';

import 'FeedBack.dart';
import 'HelpandFeedback.dart';

// import '../Rahul/Faq.dart';
// import 'FeedBack/FeedBackPage1.dart';

class ChatAppBar extends StatefulWidget {
  const ChatAppBar({Key? key}) : super(key: key);

  @override
  State<ChatAppBar> createState() => _ChatAppBarState();
}

class _ChatAppBarState extends State<ChatAppBar> {
  @override
  Widget build(BuildContext context) {
    var ScreenSize = MediaQuery.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        elevation: 1,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios,
          ),
          color: Color(0xff6790D3),
        ),
        title: Text(
          "Discussion",
          style: TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.w600,
            color: Color(0xff6790D3),
            fontFamily: 'Montserrat Alternates',
          ),
        ),
        centerTitle: true,
        // titleSpacing: -11,
        // actions: [
        //   IconButton(
        //     icon: const Text(
        //       "Help",
        //       style: TextStyle(
        //         fontSize: 13.0,
        //         fontWeight: FontWeight.w600,
        //         color: Color(0xff6790D3),
        //         fontFamily: 'Montserrat Alternates',
        //       ),
        //     ),
        //     tooltip: 'Show Snackbar',
        //     onPressed: () {
        //       Navigator.pushAndRemoveUntil(
        //         context,
        //         MaterialPageRoute(
        //             builder: (context) => HelpandFeedback(
        //                   title: "",
        //                 )),
        //         (Route<dynamic> route) => false,
        //       );
        //     },
        //   ),
        // ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Expanded(
                child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Container(
                //  color: Colors.amber,
                height: ScreenSize.size.height * 0.20,
                child: Column(
                  // crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      // crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        //        Container(

                        // //  height: ScreenSize.size.height * 0.10,
                        //       width: ScreenSize.size.width * 0.55,
                        // //  color: Colors.amber,
                        //       child: SingleChildScrollView(
                        //         scrollDirection: Axis.vertical,
                        //         child: Column(
                        //           children: [
                        //             ButtonTheme(
                        //               minWidth: 500.0,
                        //               height: 100.0,
                        //               child: ElevatedButton(
                        //                 style: ElevatedButton.styleFrom(
                        //                     primary: Colors.blue,
                        //                     side:
                        //                         BorderSide(color: Colors.white, width: 1),
                        //                     shape: RoundedRectangleBorder(
                        //                         borderRadius:
                        //                             BorderRadius.circular(20.0))),
                        //                 onPressed: (() {
                        //                   // Navigator.pop(
                        //                   //   context,
                        //                   //   MaterialPageRoute(
                        //                   //       builder: (context) => FeedBack(),
                        //                   //       maintainState: true),
                        //                   // );
                        //                 }),

                        //                 //
                        //                 child: const Text(
                        //                   ' Add Discussion ',
                        //                   style: TextStyle(
                        //                     color: Colors.white,
                        //                     fontFamily: 'Montserrat Alternates',
                        //                     fontWeight: FontWeight.w600,
                        //                     fontSize: 14,
                        //                   ),
                        //                 ),
                        //               ),
                        //             )
                        //           ],
                        //         ),
                        //       ),
                        //     ),
                      ],
                    )
                    //         Container(

                    // //  height: ScreenSize.size.height * 0.10,
                    //       width: ScreenSize.size.width * 0.55,
                    //  color: Colors.amber,
                    //       child: SingleChildScrollView(
                    //         scrollDirection: Axis.vertical,
                    //         child: Column(
                    //           children: [
                    //             ButtonTheme(
                    //               minWidth: 500.0,
                    //               height: 100.0,
                    //               child: ElevatedButton(
                    //                 style: ElevatedButton.styleFrom(
                    //                     primary: Colors.blue,
                    //                     side:
                    //                         BorderSide(color: Colors.white, width: 1),
                    //                     shape: RoundedRectangleBorder(
                    //                         borderRadius:
                    //                             BorderRadius.circular(20.0))),
                    //                 onPressed: (() {
                    //                   Navigator.pop(
                    //                     context,
                    //                     MaterialPageRoute(
                    //                         builder: (context) => FeedBack(),
                    //                         maintainState: true),
                    //                   );
                    //                 }),

                    //                 //
                    //                 child: const Text(
                    //                   '        Feedback        ',
                    //                   style: TextStyle(
                    //                     color: Colors.white,
                    //                     fontFamily: 'Montserrat Alternates',
                    //                     fontWeight: FontWeight.w600,
                    //                     fontSize: 14,
                    //                   ),
                    //                 ),
                    //               ),
                    //             )
                    //           ],
                    //         ),
                    //       ),
                    //     ),

                    // Container(
                    //   alignment: Alignment.topLeft,
                    //   child: Container(
                    //     constraints: BoxConstraints(
                    //       maxWidth: MediaQuery.of(context).size.width * 0.80,
                    //     ),
                    //     padding: EdgeInsets.all(10),
                    //     margin: EdgeInsets.symmetric(vertical: 10),
                    //     decoration: BoxDecoration(
                    //       color: Colors.white,
                    //       borderRadius: BorderRadius.circular(15),
                    //       boxShadow: [
                    //         BoxShadow(
                    //             color: Colors.grey.withOpacity(0.2),
                    //             spreadRadius: 1,
                    //             blurRadius: 1)
                    //       ],
                    //     ),
                    //     child: Column(
                    //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //       children: [
                    //         Row(
                    //           children: [
                    //             Container(
                    //               width: ScreenSize.size.width * 0.70,
                    //               child: Text(
                    //                 'Despite the fact that piranhas are relatively harmless.Despite the fact that piranhas are relatively harmless.',
                    //                 style: TextStyle(
                    //                   fontSize: 14.0,
                    //                   fontWeight: FontWeight.w600,
                    //                   color: Color(0xff818181),
                    //                   fontFamily: 'Montserrat Alternates',
                    //                 ),
                    //                 textAlign: TextAlign.justify,
                    //               ),
                    //             ),
                    //           ],
                    //         ),
                    //         Row(
                    //           mainAxisAlignment: MainAxisAlignment.end,
                    //           children: [
                    //             Text(
                    //               "22Aug2022",
                    //               style: TextStyle(
                    //                 fontSize: 14.0,
                    //                 fontWeight: FontWeight.w600,
                    //                 color: Color(0xff818181),
                    //                 fontFamily: 'Montserrat Alternates',
                    //               ),
                    //             )
                    //           ],
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                    // Column(children: <Widget>[
                    //   Container(
                    //     alignment: Alignment.topRight,
                    //     child: Container(
                    //       constraints: BoxConstraints(
                    //         maxWidth:
                    //             MediaQuery.of(context).size.width * 0.80,
                    //       ),
                    //       padding: EdgeInsets.all(10),
                    //       margin: EdgeInsets.symmetric(vertical: 10),
                    //       decoration: BoxDecoration(
                    //         color: Colors.white,
                    //         borderRadius: BorderRadius.circular(15),
                    //         boxShadow: [
                    //           BoxShadow(
                    //               color: Colors.grey.withOpacity(0.2),
                    //               spreadRadius: 1,
                    //               blurRadius: 1)
                    //         ],
                    //       ),
                    //       child: Column(
                    //         mainAxisAlignment: MainAxisAlignment.spaceAround,
                    //         children: [
                    //           Row(
                    //             children: [
                    //               Container(
                    //                 width: ScreenSize.size.width * 0.70,
                    //                 child: Text(
                    //                   'Despite the fact that piranhas are relatively harmless.Despite the fact that piranhas are relatively harmless.',
                    //                   style: TextStyle(
                    //                     fontSize: 14.0,
                    //                     fontWeight: FontWeight.w600,
                    //                     color: Color(0xff818181),
                    //                     fontFamily: 'Montserrat Alternates',
                    //                   ),
                    //                   textAlign: TextAlign.justify,
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //           Row(
                    //             mainAxisAlignment: MainAxisAlignment.end,
                    //             children: [
                    //               Text(
                    //                 "22Aug2022",
                    //                 style: TextStyle(
                    //                   fontSize: 14.0,
                    //                   fontWeight: FontWeight.w600,
                    //                   color: Color(0xff818181),
                    //                   fontFamily: 'Montserrat Alternates',
                    //                 ),
                    //               )
                    //             ],
                    //           ),
                    //         ],
                    //       ),
                    //     ),
                    //   ),
                    // ]),
                    // Column(children: <Widget>[
                    //   Container(
                    //     alignment: Alignment.topLeft,
                    //     child: Container(
                    //       constraints: BoxConstraints(
                    //         maxWidth:
                    //             MediaQuery.of(context).size.width * 0.80,
                    //       ),
                    //       padding: EdgeInsets.all(10),
                    //       margin: EdgeInsets.symmetric(vertical: 10),
                    //       decoration: BoxDecoration(
                    //         color: Colors.white,
                    //         borderRadius: BorderRadius.circular(15),
                    //         boxShadow: [
                    //           BoxShadow(
                    //               color: Colors.grey.withOpacity(0.2),
                    //               spreadRadius: 1,
                    //               blurRadius: 1)
                    //         ],
                    //       ),
                    //       child: Column(
                    //         mainAxisAlignment: MainAxisAlignment.spaceAround,
                    //         children: [
                    //           Row(
                    //             children: [
                    //               Container(
                    //                 width: ScreenSize.size.width * 0.70,
                    //                 child: Text(
                    //                   'Despite the fact that piranhas are relatively harmless.Despite the fact that piranhas are relatively harmless.',
                    //                   style: TextStyle(
                    //                     fontSize: 14.0,
                    //                     fontWeight: FontWeight.w600,
                    //                     color: Color(0xff818181),
                    //                     fontFamily: 'Montserrat Alternates',
                    //                   ),
                    //                   textAlign: TextAlign.justify,
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //           Row(
                    //             mainAxisAlignment: MainAxisAlignment.end,
                    //             children: [
                    //               Text(
                    //                 "22Aug2022",
                    //                 style: TextStyle(
                    //                   fontSize: 14.0,
                    //                   fontWeight: FontWeight.w600,
                    //                   color: Color(0xff818181),
                    //                   fontFamily: 'Montserrat Alternates',
                    //                 ),
                    //               )
                    //             ],
                    //           ),
                    //         ],
                    //       ),
                    //     ),
                    //   ),
                    // ]),
                  ],
                ),
              ),
            )),
            Stack(children: <Widget>[
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                    padding: EdgeInsets.only(left: 10, bottom: 10, top: 10),
                    height: 60,
                    width: double.infinity,
                    color: Colors.white,
                    child: Row(
                      children: <Widget>[
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              color: Colors.lightBlue,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 15,
                        ),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                                hintText: "Enter Your Problem...",
                                hintStyle: TextStyle(color: Colors.black54),
                                border: InputBorder.none),
                          ),
                        ),
                        SizedBox(
                          width: 15,
                        ),
                        FloatingActionButton(
                          onPressed: () {},
                          child: Icon(
                            Icons.send,
                            color: Colors.white,
                            size: 18,
                          ),
                          backgroundColor: Colors.blue,
                          elevation: 0,
                        ),
                      ],
                    )),
                // child: Container(
                //   // height: ScreenSize.size.height * 0.10,
                //   width: ScreenSize.size.width * 0.55,
                //   // color: Colors.amber,
                //   child: SingleChildScrollView(
                //     scrollDirection: Axis.vertical,
                //     child: Column(
                //       children: [
                //         ButtonTheme(
                //           minWidth: 500.0,
                //           height: 100.0,
                //           child: ElevatedButton(
                //             style: ElevatedButton.styleFrom(
                //                 primary: Colors.green,
                //                 side:
                //                     BorderSide(color: Colors.white, width: 1),
                //                 shape: RoundedRectangleBorder(
                //                     borderRadius:
                //                         BorderRadius.circular(20.0))),
                //             onPressed: (() {
                //               Navigator.pop(
                //                 context,
                //                 MaterialPageRoute(
                //                     builder: (context) => FeedBack(),
                //                     maintainState: true),
                //               );
                //             }),

                //             //
                //             child: const Text(
                //               '        Feedback        ',
                //               style: TextStyle(
                //                 color: Colors.white,
                //                 fontFamily: 'Montserrat Alternates',
                //                 fontWeight: FontWeight.w600,
                //                 fontSize: 14,
                //               ),
                //             ),
                //           ),
                //         )
                //       ],
                //     ),
                //   ),
                // ),
              )
            ])
          ],
        ),
      ),
    );
  }
}
