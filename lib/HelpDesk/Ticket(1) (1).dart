import 'package:flutter/material.dart';

import 'FeedBack.dart';
import 'HelpDesk.dart';
import 'HelpandFeedback.dart';
import 'Ticketopen(1) (1).dart';

class Ticket extends StatefulWidget {
  const Ticket({super.key});

  @override
  State<Ticket> createState() => _TicketState();
}

class _TicketState extends State<Ticket> {
  @override
  Widget build(BuildContext context) {
    var ScreenSize = MediaQuery.of(context);
    return Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0.9,
          automaticallyImplyLeading: false,
          leading: IconButton(
            onPressed: () {
           Navigator.pop(
                context,
                MaterialPageRoute(
                    builder: (context) => HelpDesk1(
                        
                        ),
                    maintainState: true),
              );
            },
            icon: Icon(Icons.arrow_back_ios),
            color: Color(0xff6790D3),
          ),
          title: Text(
            "Ticket",
            style: TextStyle(
              fontSize: 20.0,
              fontWeight: FontWeight.w600,
              color: Color(0xff6790D3),
              fontFamily: 'Montserrat Alternates',
            ),
          ),
          centerTitle: true,
          // titleSpacing: -11,
        ),
        body: SafeArea(
          child: Column(
            children: <Widget>[
              Expanded(
                  child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    children: <Widget>[
                      Container(
                        alignment: Alignment.topLeft,
                        child: Container(
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width,
                          ),
                          padding: EdgeInsets.all(10),
                          margin: EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  spreadRadius: 1,
                                  blurRadius: 1)
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: ScreenSize.size.width * 0.70,
                                        child: Text(
                                          'Despite the fact that piranhas are relatively harmless.Despite the fact that piranhas are relatively harmless.',
                                          style: TextStyle(
                                            fontSize: 14.0,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xff818181),
                                            fontFamily: 'Montserrat Alternates',
                                          ),
                                          textAlign: TextAlign.justify,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: ScreenSize.size.height * 0.011,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: ScreenSize.size.width * 0.70,
                                        child: Row(
                                          children: [
                                            Text(
                                              "Date:",
                                              style: TextStyle(
                                                fontSize: 15.0,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xff818181),
                                                fontFamily:
                                                    'Montserrat Alternates',
                                              ),
                                            ),
                                            Text(
                                              "17october2022",
                                              style: TextStyle(
                                                fontSize: 14.0,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xff818181),
                                                fontFamily:
                                                    'Montserrat Alternates',
                                              ),
                                            ),
                                            SizedBox(
                                              width:
                                                  ScreenSize.size.width * 0.06,
                                            ),
                                            Text(
                                              "01:01PM ",
                                              style: TextStyle(
                                                fontSize: 14.0,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xff818181),
                                                fontFamily:
                                                    'Montserrat Alternates',
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Container(
                                    width: ScreenSize.size.width * 0.14,
                                    child: TextButton(
                                        child: Text(
                                          "open",
                                        ),
                                        onPressed: () async {
                                           Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => TicketOne(
                        
                        ),
                    maintainState: true),
              );
                                        }),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                      Container(
                        alignment: Alignment.topLeft,
                        child: Container(
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width,
                          ),
                          padding: EdgeInsets.all(10),
                          margin: EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  spreadRadius: 1,
                                  blurRadius: 1)
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: ScreenSize.size.width * 0.70,
                                        child: Text(
                                          'Despite the fact that piranhas are relatively harmless.Despite the fact that piranhas are relatively harmless.',
                                          style: TextStyle(
                                            fontSize: 14.0,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xff818181),
                                            fontFamily: 'Montserrat Alternates',
                                          ),
                                          textAlign: TextAlign.justify,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: ScreenSize.size.height * 0.011,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: ScreenSize.size.width * 0.70,
                                        child: Row(
                                          children: [
                                            Text(
                                              "Date:",
                                              style: TextStyle(
                                                fontSize: 15.0,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xff818181),
                                                fontFamily:
                                                    'Montserrat Alternates',
                                              ),
                                            ),
                                            Text(
                                              "17october2022",
                                              style: TextStyle(
                                                fontSize: 14.0,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xff818181),
                                                fontFamily:
                                                    'Montserrat Alternates',
                                              ),
                                            ),
                                            SizedBox(
                                              width:
                                                  ScreenSize.size.width * 0.06,
                                            ),
                                            Text(
                                              "01:01PM ",
                                              style: TextStyle(
                                                fontSize: 14.0,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xff818181),
                                                fontFamily:
                                                    'Montserrat Alternates',
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Container(
                                    width: ScreenSize.size.width * 0.14,
                                    child: TextButton(
                                        child: Text(
                                          "close",
                                        ),
                                        onPressed: () async {
                                          Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => TicketOne(
                        
                        ),
                    maintainState: true),
              );
                                        }),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                      Container(
                        alignment: Alignment.topLeft,
                        child: Container(
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width,
                          ),
                          padding: EdgeInsets.all(10),
                          margin: EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  spreadRadius: 1,
                                  blurRadius: 1)
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: ScreenSize.size.width * 0.70,
                                        child: Text(
                                          'Despite the fact that piranhas are relatively harmless.Despite the fact that piranhas are relatively harmless.',
                                          style: TextStyle(
                                            fontSize: 14.0,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xff818181),
                                            fontFamily: 'Montserrat Alternates',
                                          ),
                                          textAlign: TextAlign.justify,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: ScreenSize.size.height * 0.011,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: ScreenSize.size.width * 0.70,
                                        child: Row(
                                          children: [
                                            Text(
                                              "Date:",
                                              style: TextStyle(
                                                fontSize: 15.0,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xff818181),
                                                fontFamily:
                                                    'Montserrat Alternates',
                                              ),
                                            ),
                                            Text(
                                              "17october2022",
                                              style: TextStyle(
                                                fontSize: 14.0,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xff818181),
                                                fontFamily:
                                                    'Montserrat Alternates',
                                              ),
                                            ),
                                            SizedBox(
                                              width:
                                                  ScreenSize.size.width * 0.06,
                                            ),
                                            Text(
                                              "01:01PM ",
                                              style: TextStyle(
                                                fontSize: 14.0,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xff818181),
                                                fontFamily:
                                                    'Montserrat Alternates',
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Container(
                                    width: ScreenSize.size.width * 0.14,
                                    child: TextButton(
                                        child: Text(
                                          "open",
                                        ),
                                        onPressed: () async {
                                          Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => TicketOne(
                        
                        ),
                    maintainState: true),
              );
                                        }),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                      Container(
                        alignment: Alignment.topLeft,
                        child: Container(
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width,
                          ),
                          padding: EdgeInsets.all(10),
                          margin: EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  spreadRadius: 1,
                                  blurRadius: 1)
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: ScreenSize.size.width * 0.70,
                                        child: Text(
                                          'Despite the fact that piranhas are relatively harmless.Despite the fact that piranhas are relatively harmless.',
                                          style: TextStyle(
                                            fontSize: 14.0,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xff818181),
                                            fontFamily: 'Montserrat Alternates',
                                          ),
                                          textAlign: TextAlign.justify,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: ScreenSize.size.height * 0.011,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: ScreenSize.size.width * 0.70,
                                        child: Row(
                                          children: [
                                            Text(
                                              "Date:",
                                              style: TextStyle(
                                                fontSize: 15.0,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xff818181),
                                                fontFamily:
                                                    'Montserrat Alternates',
                                              ),
                                            ),
                                            Text(
                                              "17october2022",
                                              style: TextStyle(
                                                fontSize: 14.0,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xff818181),
                                                fontFamily:
                                                    'Montserrat Alternates',
                                              ),
                                            ),
                                            SizedBox(
                                              width:
                                                  ScreenSize.size.width * 0.06,
                                            ),
                                            Text(
                                              "01:01PM ",
                                              style: TextStyle(
                                                fontSize: 14.0,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xff818181),
                                                fontFamily:
                                                    'Montserrat Alternates',
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Container(
                                    width: ScreenSize.size.width * 0.14,
                                    child: TextButton(
                                        child: Text(
                                          "close",
                                        ),
                                        onPressed: () async {
                                          Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => TicketOne(
                        
                        ),
                    maintainState: true),
              );
                                        }),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )),
              Stack(children: <Widget>[
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: ScreenSize.size.height * 0.07,
                    width: ScreenSize.size.width * 0.55,
                    // color: Colors.amber,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Column(
                        children: [
                          ButtonTheme(
                            minWidth: 500.0,
                            height: 110,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  primary: Colors.blue,
                                  side:
                                      BorderSide(color: Colors.white, width: 1),
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(20.0))),
                              onPressed: (() {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => FeedBack()));
                                //  Navigator.pushAndRemoveUntil(
                                //   context,
                                //   MaterialPageRoute(
                                //       builder: (context) =>
                                //           FeedBack()),
                                //   (Route<dynamic> route) => false,
                                // );
                                // Navigator.push(
                                // context,
                                // MaterialPageRoute(
                                // builder: (context) => FeedBack(),
                                // maintainState: false),
                                // );
                              }),

                              //
                              child: const Text(
                                ' Generate Ticket ',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'Montserrat Alternates',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                )
              ])
            ],
          ),
        ));
  }
}
