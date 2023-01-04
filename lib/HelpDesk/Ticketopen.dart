// import 'package:flutter/material.dart';

// class TicketOne extends StatelessWidget {
//   const TicketOne({super.key});

//   @override
//   Widget build(BuildContext context) {
//     var ScreenSize = MediaQuery.of(context);
//     return Scaffold(
//         resizeToAvoidBottomInset: false,
//         appBar: AppBar(
//           backgroundColor: Colors.white,
//           elevation: 0.9,
//           automaticallyImplyLeading: false,
//           leading: IconButton(
//             onPressed: () {
//               // Navigator.pop(
//               //   context,
//               //   MaterialPageRoute(
//               //       builder: (context) => HelpandFeedback(
//               //             title: '',
//               //           ),
//               //       maintainState: true),
//               // );
//             },
//             icon: Icon(Icons.arrow_back_ios),
//             color: Color(0xff6790D3),
//           ),
//           title: Text(
//             "Ticket Info",
//             style: TextStyle(
//               fontSize: 20.0,
//               fontWeight: FontWeight.w600,
//               color: Color(0xff6790D3),
//               fontFamily: 'Montserrat Alternates',
//             ),
//           ),
//           centerTitle: true,
//           // titleSpacing: -11,
//         ),
//         body: SafeArea(
//           child: Column(
//             children: <Widget>[
//               Expanded(
//                   child: SingleChildScrollView(
//                 scrollDirection: Axis.vertical,
//                 child: Padding(
//                   padding: const EdgeInsets.all(10.0),
//                   child: Column(
//                     children: <Widget>[
//                       Container(
//                         alignment: Alignment.topLeft,
//                         child: Container(
//                           constraints: BoxConstraints(
//                             maxWidth: MediaQuery.of(context).size.width,
//                           ),
//                           padding: EdgeInsets.all(10),
//                           margin: EdgeInsets.symmetric(vertical: 10),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(15),
//                             boxShadow: [
//                               BoxShadow(
//                                   color: Colors.grey.withOpacity(0.2),
//                                   spreadRadius: 1,
//                                   blurRadius: 1)
//                             ],
//                           ),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Column(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Row(
//                                     children: [
//                                       Container(
//                                         width: ScreenSize.size.width * 0.70,
//                                         child: Text(
//                                           'Despite the fact that piranhas are relatively harmless.Despite the fact that piranhas are relatively harmless.',
//                                           style: TextStyle(
//                                             fontSize: 14.0,
//                                             fontWeight: FontWeight.w600,
//                                             color: Color(0xff818181),
//                                             fontFamily: 'Montserrat Alternates',
//                                           ),
//                                           textAlign: TextAlign.justify,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   SizedBox(
//                                     height: ScreenSize.size.height * 0.011,
//                                   ),
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.start,
//                                     children: [
//                                       Container(
//                                         width: ScreenSize.size.width * 0.70,
//                                         child: Row(
//                                           children: [
//                                             Text(
//                                               "Date:",
//                                               style: TextStyle(
//                                                 fontSize: 15.0,
//                                                 fontWeight: FontWeight.w600,
//                                                 color: Color(0xff818181),
//                                                 fontFamily:
//                                                     'Montserrat Alternates',
//                                               ),
//                                             ),
//                                             Text(
//                                               "17october2022",
//                                               style: TextStyle(
//                                                 fontSize: 14.0,
//                                                 fontWeight: FontWeight.w600,
//                                                 color: Color(0xff818181),
//                                                 fontFamily:
//                                                     'Montserrat Alternates',
//                                               ),
//                                             ),
//                                             SizedBox(
//                                               width:
//                                                   ScreenSize.size.width * 0.06,
//                                             ),
//                                             Text(
//                                               "01:01PM ",
//                                               style: TextStyle(
//                                                 fontSize: 14.0,
//                                                 fontWeight: FontWeight.w600,
//                                                 color: Color(0xff818181),
//                                                 fontFamily:
//                                                     'Montserrat Alternates',
//                                               ),
//                                             )
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                               Column(
//                                 children: [
//                                   Container(
//                                       width: ScreenSize.size.width * 0.10,
//                                       child: Text("close"))
//                                 ],
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                       Column(children: <Widget>[
//                         Container(
//                           alignment: Alignment.topRight,
//                           child: Container(
//                             constraints: BoxConstraints(
//                               maxWidth:
//                                   MediaQuery.of(context).size.width * 0.80,
//                             ),
//                             padding: EdgeInsets.all(10),
//                             margin: EdgeInsets.symmetric(vertical: 10),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(15),
//                               boxShadow: [
//                                 BoxShadow(
//                                     color: Colors.grey.withOpacity(0.2),
//                                     spreadRadius: 1,
//                                     blurRadius: 1)
//                               ],
//                             ),
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.spaceAround,
//                               children: [
//                                 Row(
//                                   children: [
//                                     Container(
//                                       width: ScreenSize.size.width * 0.70,
//                                       child: Text(
//                                         'Despite the fact that piranhas are relatively harmless.Despite the fact that piranhas are relatively harmless.',
//                                         style: TextStyle(
//                                           fontSize: 14.0,
//                                           fontWeight: FontWeight.w600,
//                                           color: Color(0xff818181),
//                                           fontFamily: 'Montserrat Alternates',
//                                         ),
//                                         textAlign: TextAlign.justify,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 SizedBox(
//                                   height: ScreenSize.size.height * 0.011,
//                                 ),
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   children: [
//                                     Container(
//                                       width: ScreenSize.size.width * 0.70,
//                                       child: Row(
//                                         children: [
//                                           Text(
//                                             "Date:",
//                                             style: TextStyle(
//                                               fontSize: 15.0,
//                                               fontWeight: FontWeight.w600,
//                                               color: Color(0xff818181),
//                                               fontFamily:
//                                                   'Montserrat Alternates',
//                                             ),
//                                           ),
//                                           Text(
//                                             "18october2022",
//                                             style: TextStyle(
//                                               fontSize: 14.0,
//                                               fontWeight: FontWeight.w600,
//                                               color: Color(0xff818181),
//                                               fontFamily:
//                                                   'Montserrat Alternates',
//                                             ),
//                                           ),
//                                           SizedBox(
//                                             width: ScreenSize.size.width * 0.06,
//                                           ),
//                                           Text(
//                                             "11:21 AM ",
//                                             style: TextStyle(
//                                               fontSize: 14.0,
//                                               fontWeight: FontWeight.w600,
//                                               color: Color(0xff818181),
//                                               fontFamily:
//                                                   'Montserrat Alternates',
//                                             ),
//                                           )
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ]),
//                       Column(children: <Widget>[
//                         Container(
//                           alignment: Alignment.topLeft,
//                           child: Container(
//                             constraints: BoxConstraints(
//                               maxWidth:
//                                   MediaQuery.of(context).size.width * 0.80,
//                             ),
//                             padding: EdgeInsets.all(10),
//                             margin: EdgeInsets.symmetric(vertical: 10),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(15),
//                               boxShadow: [
//                                 BoxShadow(
//                                     color: Colors.grey.withOpacity(0.2),
//                                     spreadRadius: 1,
//                                     blurRadius: 1)
//                               ],
//                             ),
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.spaceAround,
//                               children: [
//                                 Row(
//                                   children: [
//                                     Container(
//                                       width: ScreenSize.size.width * 0.70,
//                                       child: Text(
//                                         'Despite the fact that piranhas are relatively harmless.Despite the fact that piranhas are relatively harmless.',
//                                         style: TextStyle(
//                                           fontSize: 14.0,
//                                           fontWeight: FontWeight.w600,
//                                           color: Color(0xff818181),
//                                           fontFamily: 'Montserrat Alternates',
//                                         ),
//                                         textAlign: TextAlign.justify,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 SizedBox(
//                                   height: ScreenSize.size.height * 0.011,
//                                 ),
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   children: [
//                                     Container(
//                                       width: ScreenSize.size.width * 0.70,
//                                       child: Row(
//                                         children: [
//                                           Text(
//                                             "Date:",
//                                             style: TextStyle(
//                                               fontSize: 15.0,
//                                               fontWeight: FontWeight.w600,
//                                               color: Color(0xff818181),
//                                               fontFamily:
//                                                   'Montserrat Alternates',
//                                             ),
//                                           ),
//                                           Text(
//                                             "21october2022",
//                                             style: TextStyle(
//                                               fontSize: 14.0,
//                                               fontWeight: FontWeight.w600,
//                                               color: Color(0xff818181),
//                                               fontFamily:
//                                                   'Montserrat Alternates',
//                                             ),
//                                           ),
//                                           SizedBox(
//                                             width: ScreenSize.size.width * 0.06,
//                                           ),
//                                           Text(
//                                             "01:28PM ",
//                                             style: TextStyle(
//                                               fontSize: 14.0,
//                                               fontWeight: FontWeight.w600,
//                                               color: Color(0xff818181),
//                                               fontFamily:
//                                                   'Montserrat Alternates',
//                                             ),
//                                           )
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ]),
//                     ],
//                   ),
//                 ),
//               )),
//               Stack(children: <Widget>[
//                 Align(
//                   alignment: Alignment.bottomCenter,
//                   child: Container(
//                       padding: EdgeInsets.only(left: 10, bottom: 10, top: 10),
//                       height: 60,
//                       width: double.infinity,
//                       color: Colors.white,
//                       child: Row(
//                         children: <Widget>[
//                           GestureDetector(
//                             onTap: () {},
//                             child: Container(
//                               height: 30,
//                               width: 30,
//                               decoration: BoxDecoration(
//                                 color: Colors.lightBlue,
//                                 borderRadius: BorderRadius.circular(30),
//                               ),
//                               child: Icon(
//                                 Icons.add,
//                                 color: Colors.white,
//                                 size: 20,
//                               ),
//                             ),
//                           ),
//                           SizedBox(
//                             width: 15,
//                           ),
//                           Expanded(
//                             child: TextField(
//                               decoration: InputDecoration(
//                                   hintText: "Enter Your Problem...",
//                                   hintStyle: TextStyle(color: Colors.black54),
//                                   border: InputBorder.none),
//                             ),
//                           ),
//                           SizedBox(
//                             width: 15,
//                           ),
//                           FloatingActionButton(
//                             onPressed: () {},
//                             child: Icon(
//                               Icons.send,
//                               color: Colors.white,
//                               size: 18,
//                             ),
//                             backgroundColor: Colors.blue,
//                             elevation: 0,
//                           ),
//                         ],
//                       )),
//                 )
//               ])
//             ],
//           ),
//         ));
//   }
// }
