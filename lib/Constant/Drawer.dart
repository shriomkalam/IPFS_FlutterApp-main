// import 'package:credit_sensei/Auth/ResponseModals/SignUp/Login/LoginResponse.dart';
// import 'package:credit_sensei/Constant/DrawerDetail.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import 'NavigationDrawer.dart';

// Widget drawer(LoginResponse loginResponse) {
//   return Container(
//     decoration: const BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.only(
//           topRight: Radius.circular(60),
//         )),
//     width: Get.width * 0.6,
//     child: Column(
//       children: [
//         Container(
//             // height: 100,
//             //color: Colors.red,

//             margin: const EdgeInsets.only(top: 40),
//             child: Column(
//               children: [
//                 Row(
//                   children: [
//                     Image(
//                       height: 40,
//                       width: 150,
//                       image: AssetImage("assets/Images/creditSenseiLogo.png"),
//                     ),
//                   ],
//                 ),
//                 Divider(
//                   thickness: 1.5,
//                 )
//               ],
//             )),

//         /*
//             Home
// Credit Item
// Dispute Letters
// My History
// Change Language
// Notification
// Sign Out
//              */
//         Expanded(
//             child: ListView.separated(
//                 padding: const EdgeInsets.all(0),
//                 itemBuilder: (cnt, index) {
//                   return ListTile(
//                     isThreeLine: false,
//                     dense: false,
//                     visualDensity: VisualDensity.comfortable,
//                     contentPadding:
//                         const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
//                     horizontalTitleGap: 15,
//                     minLeadingWidth: 20,
//                     enabled: true,
//                     onTap: () {
//                       NextScreen(drawerDetails[index].title!, loginResponse);
//                     },
//                     title: Text(
//                       drawerDetails[index].title!,
//                       style: const TextStyle(
//                         fontSize: 16,
//                         letterSpacing: 1,
//                         color: Colors.black,
//                       ),
//                     ),
//                     minVerticalPadding: 0,
//                     leading: Image(
//                       color: Colors.black,
//                       height: 30,
//                       width: 20,
//                       image: AssetImage(drawerDetails[index].imagePath!),
//                     ),
//                     trailing:
//                         Icon(Icons.arrow_forward, color: Colors.grey.shade300),
//                   );
//                 },
//                 separatorBuilder: (cnt, index) {
//                   return Divider(
//                     color: Colors.grey.shade200,
//                     height: 0.5,
//                     thickness: 0.9,
//                   );
//                 },
//                 itemCount: drawerDetails.length))
//       ],
//     ),
//   );
// }
