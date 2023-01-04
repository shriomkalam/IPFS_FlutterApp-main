import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'FeedBack.dart';
import 'HelpandFeedback.dart';
import 'Ticket(1) (1).dart';
import 'discussion.dart';

class HelpDesk1 extends StatefulWidget {
  const HelpDesk1({super.key});

  @override
  State<HelpDesk1> createState() => _HelpDesk1State();
}

class _HelpDesk1State extends State<HelpDesk1> {
  @override
  Widget build(BuildContext context) {
    var ScreenSize = MediaQuery.of(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        // toolbarHeight: 65,
        backgroundColor: Colors.white,
        elevation: 1.5,
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            SystemNavigator.pop();
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: Color(0xff6790D3),
          ),
          iconSize: 20.0,
        ),
        centerTitle: true,

        title: Text(
          'Help Desk',
          style: TextStyle(
            fontSize: 20,
            color: Color(0xff6790D3),
          ),
        ),
      ),
      body: Container(
        height: ScreenSize.size.height,
        width: ScreenSize.size.width,
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          // physics: NeverScrollableScrollPhysics(),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    //  color: Colors.green,
                    width: ScreenSize.size.width,
                    child: ListTile(
                      enableFeedback: true,
                      enabled: true,
                      dense: true,
                      tileColor: Colors.white,
                      leading: Text(
                        "FAQ",
                        style: TextStyle(
                          fontSize: 19.0,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                          fontFamily: 'Montserrat Alternates',
                        ),
                      ),
                      onTap: (() {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => HelpandFeedback(title: ""),
                              maintainState: true),
                        );
                      }),
                      trailing: IconButton(
                        onPressed: null,
                        icon: Icon(
                          Icons.arrow_forward,
                          color: Colors.black,
                          // color: Color(0xff6790D3),
                        ),
                        iconSize: 20.0,
                      ),
                    ),
                  ),
                ],
              ),
              //         Divider(
              //   height: 1,
              //   thickness: 0.1,
              //   indent: 0,
              //   endIndent: 0,
              //   color: Colors.black,
              // ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    //  color: Colors.green,
                    width: ScreenSize.size.width,
                    child: ListTile(
                      enableFeedback: true,
                      enabled: true,
                      dense: true,
                      tileColor: Colors.white,
                      leading: Text(
                        "Discussion",
                        style: TextStyle(
                          fontSize: 19.0,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                          fontFamily: 'Montserrat Alternates',
                        ),
                      ),
                      onTap: (() {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ChatAppBar(),
                              maintainState: true),
                        );
                      }),
                      trailing: IconButton(
                        onPressed: null,
                        icon: Icon(
                          Icons.arrow_forward,
                          color: Colors.black,
                          // color: Color(0xff6790D3),
                        ),
                        iconSize: 20.0,
                      ),
                    ),
                  ),
                ],
              ),
              //            Divider(
              //   height: 1,
              //   thickness: 0.8,
              //   indent: 0,
              //   endIndent: 0,
              //   color: Colors.black,
              // ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    //  color: Colors.green,
                    width: ScreenSize.size.width,
                    child: ListTile(
                      enableFeedback: true,
                      enabled: true,
                      dense: true,
                      tileColor: Colors.white,
                      leading: Text(
                        "Ticket",
                        style: TextStyle(
                          fontSize: 19.0,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                          fontFamily: 'Montserrat Alternates',
                        ),
                      ),
                      onTap: (() {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Ticket(),
                              maintainState: true),
                        );
                      }),
                      trailing: IconButton(
                        onPressed: null,
                        icon: Icon(
                          Icons.arrow_forward,
                          color: Colors.black,
                          // color: Color(0xff6790D3),
                        ),
                        iconSize: 20.0,
                      ),
                    ),
                  ),
                ],
              ),
              //              Divider(
              //   height: 1,
              //   thickness: 0.8,
              //   indent: 0,
              //   endIndent: 0,
              //   color: Colors.black,
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
