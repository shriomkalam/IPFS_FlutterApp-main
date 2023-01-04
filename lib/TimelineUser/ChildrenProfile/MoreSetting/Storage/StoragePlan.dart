import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sim_country_code/flutter_sim_country_code.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/Api_Repository/ApiRepository.dart';
import 'package:ipfs_family_album/UserProfile/ProfileMenu/Menu.dart';
import 'package:network_to_file_image/network_to_file_image.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

import '../../../../Constant/ConstantDetail.dart';
import '../../../../Constant/LoaderClass.dart';
import '../../../../StateManagement/MyController.dart';
import 'TransactionResponse/ChildTransaction.dart';

class USerChildStoragePlans extends StatefulWidget {
  @override
  State<USerChildStoragePlans> createState() => _USerChildStoragePlansState();
}

class _USerChildStoragePlansState extends State<USerChildStoragePlans> {
  Razorpay? _razorpay;
  var amountPay, planType;
  bool isMuteNotification = false;
  OverlayEntry? loader;
  MyController controller = Get.put(MyController());

  void purchasePlan(var body, var loader) {
    ApiRepository().planPurchase(body).then((value) {
      if (value != null) {
        Loader.hideLoader(loader);
        var jsonData = jsonDecode(value);
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            Get.defaultDialog(
                barrierDismissible: false,
                title: "Transaction",
                titleStyle: TextStyle(
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
                content: Text(
                  "${jsonData['message'].toString()}",
                  style: TextStyle(
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                  ),
                ));
            Future.delayed(Duration(seconds: 3))
                .then((value) => Get.offAllNamed("/UserTimeline"));
          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  void getTransactions() {
    controller.updatechildPlanTransactionDetail(null);
    ApiRepository()
        .getChildPlanTransaction(controller.userchildProfileDetail.value
            .childProfileDetail?.childProfile.childsId)
        .then((value) {
      if (value != null) {
        var jsonData = jsonDecode(value);
        log(value.toString());
        if (jsonData['message'].toString() == "Unauthenticated.") {
          Get.offAllNamed("/Login");
        } else {
          if (jsonData['status'] == 200 && jsonData['success'] == true) {
            ChildPlanTransaction childPlanTransaction =
                ChildPlanTransaction.fromJson(jsonData);
            controller.updatechildPlanTransactionDetail(
                childPlanTransaction.childPlanTransaction);
            Get.toNamed("/TransactionHistory");
            // print(userchildrens.data.toList());
            // controller.updateuserChildrens(userchildrens.data);

          } else {
            Constant.showSnackbar(msg: jsonData['message']);
          }
        }
      } else {
        Constant.showSnackbar(msg: "No Internet connection");
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _razorpay = Razorpay();
    // print("Inside CheckOUTData");
    // print(checkOutDetails.length);
    //print(cartDataAll[0]);
    _razorpay?.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay?.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay?.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    // Do something when payment succeeds

    print(response.signature);

    log(response.toString());
    print("Success");
    Overlay.of(context)!.insert(loader!);
    Map responseDetail = {
      "child_id":
          "${controller.userchildProfileDetail.value.childProfileDetail?.childProfile.childsId}",
      "planStatus": "active",
      "planType": (planType.toString() == "Month")
          ? "month"
          : (planType.toString() == "Quarterly")
              ? "annual"
              : "year", //Month Quarterly Yearly :  'month', 'annual', 'year' //annual = 6 Quaterly
      "paymentId": "${response.paymentId}",
      "amount": "$amountPay"
    };
    purchasePlan(responseDetail, loader);

    // _razorpay?.clear();
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    print("error ${response.message.toString()}");

    print(
        "error ${jsonDecode(response.message.toString())['error']['description']}");
    Overlay.of(context)!.insert(loader!);
    Map responseDetail = {
      "child_id":
          "${controller.userchildProfileDetail.value.childProfileDetail?.childProfile.childsId}",
      "planStatus": "failed",
      "planType": (planType.toString() == "Month")
          ? "month"
          : (planType.toString() == "Quarterly")
              ? "annual"
              : "year", //Month Quarterly Yearly :  'month', 'annual', 'year' //annual = 6 Quaterly
      "paymentId": "",
      "amount": "$amountPay"
    };
    purchasePlan(responseDetail, loader);

    //_razorpay?.clear();
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    // Do something when an external wallet was selected
    log(response.walletName.toString());
    print("wallet user");
    //_razorpay?.clear();
  }

  void openCheckout(var totalAmount) {
    var options = {
      'key': 'rzp_test_7FT7GTew2Abs0V', //rzp_live_vaY4hRxpuvoRnv
      'amount': double.parse(totalAmount.toString()) * 100,
      'name': "Littlest Family Album",
      //   "${Shared.pref.getString("userFirstName").toString()} ${Shared.pref.getString("userLastName").toString()}",
      'description': 'Littlest Precious Family Album',
      'prefill': {
        'contact': "853 -889785",
        'email': "littlestFamilyAlbum@gmail.com"
      },
      "currency": "USD",
      "notify": {"sms": true, "email": true},
      "reminder_enable": true,
      "save": 1,
      'external': {"netbanking": "1", "card": "1", "upi": "1", "wallet": "1"}
    };

    try {
      _razorpay?.open(options);
      print("trying $options");
    } catch (e) {
      print("Erorr");
      print(e.toString());
    }
  }

  NetworkToFileImage getImages(var url) {
    print(url);
    // if (url.toString().endsWith("mp4")) {
    //   return getVideo(url.toString());
    // } else
    //   // log(url.toString());
    return NetworkToFileImage(
      url: "${url}",
      file: fileFromDocsDir("${url.toString()}"),
      debug: true,
    );
  }

  @override
  void dispose() {
    super.dispose();

    _razorpay?.clear();
  }

  Widget purchasedPremiumPlan(var plans, var type, var amount) {
    return OutlinedButton(
        style: ButtonStyle(
            shape: MaterialStateProperty.all(RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(
                  color: Color(0xFF33568F),
                )))),
        onPressed: () {
          amountPay = amount.toString();
          planType = type.toString();
          openCheckout(amount.toString());
        },
        child: Text(plans,
            style: TextStyle(
              color: Color(0xFF33568F),
              fontFamily: "Montserrat",
              fontWeight: FontWeight.w600,
              //  letterSpacing: 1,
            )));
  }

  Widget purchasePremiumPlan(var plans, var type) {
    return OutlinedButton(
        style: ButtonStyle(
            visualDensity: VisualDensity.comfortable,
            shape: MaterialStateProperty.all(RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(
                  color: Color(0xFF33568F),
                )))),
        onPressed: () {
          //openCheckout(amount.toString());
        },
        child: FittedBox(
          child: Text(plans,
              style: TextStyle(
                color: Color(0xFF33568F),
                fontFamily: "Montserrat",
                fontWeight: FontWeight.w600,
                //  letterSpacing: 1,
              )),
        ));
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    loader = Loader.overlayEntry(context);

    Widget body() {
      return SingleChildScrollView(
        child: Column(
          children: [
            Card(
                elevation: 2,
                shadowColor: Color(0xFFA95C00),
                //   color: Colors.blue,
                margin: EdgeInsets.symmetric(horizontal: 10),
                child: Obx(() {
                  return ListTile(
                    minVerticalPadding: 0,
                    visualDensity: VisualDensity.comfortable,
                    minLeadingWidth: 10,
                    horizontalTitleGap: 20,
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 5, horizontal: 16),
                    leading: Stack(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.transparent,
                          foregroundImage: getImages(controller
                              .userchildProfileDetail
                              .value
                              .childProfileDetail
                              ?.childProfile
                              .icon),
                        ),
                        Positioned(
                          bottom: 0.5,
                          left: 21,
                          child: Visibility(
                            visible: controller
                                    .userchildProfileDetail
                                    .value
                                    .childProfileDetail
                                    ?.childProfile
                                    .isPremium !=
                                'free',
                            child: Image(
                              image: AssetImage("assets/images/premium.png"),
                              height: 15,
                            ),
                          ),
                        )
                      ],
                    ),
                    title: Text(
                      controller.userchildProfileDetail.value.childProfileDetail
                              ?.childProfile.name.capitalizeFirst
                              .toString()
                              .toString() ??
                          "",
                      style: const TextStyle(
                        color: Color(0xFFA95C00),
                        fontFamily: "Montserrat",
                        letterSpacing: 0.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ), //
                    trailing: Visibility(
                        visible: controller.userchildProfileDetail.value
                                .childProfileDetail?.childProfile.isExpire ==
                            'expire',
                        child: Text(
                          "Plan Expired",
                          maxLines: 1,
                          style: const TextStyle(
                            color: Colors.red,
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.w600,
                          ),
                        )),
                    subtitle: Container(
                      //                      color: Colors.red,
                      height: height * 0.05,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          LinearPercentIndicator(
                            alignment: MainAxisAlignment.start,
                            barRadius: Radius.circular(20),
                            //isRTL: true,
                            addAutomaticKeepAlive: true,
                            padding: EdgeInsets.all(0),
                            lineHeight: 5.0,
                            percent: 0.2,
                            linearStrokeCap: LinearStrokeCap.roundAll,
                            backgroundColor: Colors.grey.shade200,
                            progressColor: Color(0xFFFFA02F),
                          ),
                          Text(
                            "free Storage : used 2%",
                            style: const TextStyle(
                              color: Color(0xFF818181),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                })),
            SizedBox(
              height: 5,
            ),
            // Padding(
            //   padding: EdgeInsets.symmetric(horizontal: 10),
            //   child: ListTile(
            //     visualDensity: VisualDensity.comfortable,
            //     minLeadingWidth: 10,
            //     horizontalTitleGap: 20,
            //     isThreeLine: false,
            //     minVerticalPadding: 0,
            //     tileColor: Color(0xAAFFD6A5),
            //     title: Text(
            //       "Free Version",
            //       textAlign: TextAlign.center,
            //       maxLines: 1,
            //       style: const TextStyle(
            //         color: Color(0xFFA45900),
            //         fontFamily: "Montserrat",
            //         letterSpacing: 0.5,
            //         fontWeight: FontWeight.w600,
            //       ),
            //     ),
            //   ),
            // ),
            Container(
              // color: Colors.blue,
              margin: EdgeInsets.symmetric(horizontal: 10),
              height: height * 0.7,
              width: width * 0.95,

              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: Color(0xAAFFD6A5))),
                      child: Column(
                        children: [
                          ListTile(
                            visualDensity: VisualDensity.comfortable,
                            minLeadingWidth: 10,
                            horizontalTitleGap: 20,
                            minVerticalPadding: 0,
                            tileColor: Color(0xAAFFD6A5),
                            title: Text(
                              "Free Version",
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              style: const TextStyle(
                                color: Color(0xFFA45900),
                                fontFamily: "Montserrat",
                                letterSpacing: 0.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListView.separated(
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (cnt, index) {
                                  return ListTile(
                                    visualDensity: VisualDensity.comfortable,
                                    minLeadingWidth: 0,
                                    horizontalTitleGap: 20,
                                    contentPadding: EdgeInsets.symmetric(
                                        horizontal: 5, vertical: 0),
                                    minVerticalPadding: 0,
                                    dense: true,
                                    leading: Image(
                                        height: 30,
                                        width: 15,
                                        image: AssetImage(
                                            childProfileFreePlan[index]
                                                .imagePath!)),
                                    subtitle: Text(
                                      "${childProfileFreePlan[index].subtitle.toString()}",
                                    ),
                                    title: Text(
                                      "${childProfileFreePlan[index].title.toString()}",
                                      style: const TextStyle(
                                          color: Color(0xFF33568F),
                                          fontFamily: "Montserrat",
                                          letterSpacing: 0.5,
                                          fontSize: 12),
                                    ),
                                  );
                                },
                                separatorBuilder: (cnt, index) {
                                  return const Divider(
                                    color: Color(0xFFDCDCDC),
                                    height: 0.1,
                                    thickness: 0.2,
                                  );
                                },
                                itemCount: childProfileFreePlan.length),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: Color(0xAAFFD6A5))),
                      child: Column(
                        children: [
                          ListTile(
                            visualDensity: VisualDensity.comfortable,
                            minLeadingWidth: 10,
                            horizontalTitleGap: 20,
                            minVerticalPadding: 0,
                            tileColor: Color(0xAAFFD6A5),
                            title: Text(
                              "Premium Version",
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              style: const TextStyle(
                                color: Color(0xFFA45900),
                                fontFamily: "Montserrat",
                                letterSpacing: 0.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListView.separated(
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (cnt, index) {
                                  return ListTile(
                                    visualDensity: VisualDensity.comfortable,
                                    minLeadingWidth: 0,
                                    horizontalTitleGap: 20,
                                    contentPadding: EdgeInsets.symmetric(
                                        horizontal: 5, vertical: 0),
                                    minVerticalPadding: 0,
                                    dense: true,
                                    leading: Image(
                                        height: 30,
                                        width: 15,
                                        image: AssetImage(
                                            childProfilePremiumPlan[index]
                                                .imagePath!)),
                                    subtitle: Text(
                                      "${childProfilePremiumPlan[index].subtitle.toString()}",
                                    ),
                                    title: Text(
                                      "${childProfilePremiumPlan[index].title.toString()}",
                                      style: const TextStyle(
                                          color: Color(0xFF33568F),
                                          fontFamily: "Montserrat",
                                          letterSpacing: 0.5,
                                          fontSize: 12),
                                    ),
                                  );
                                },
                                separatorBuilder: (cnt, index) {
                                  return const Divider(
                                    color: Color(0xFFDCDCDC),
                                    height: 0.1,
                                    thickness: 0.2,
                                  );
                                },
                                itemCount: childProfilePremiumPlan.length),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Column(
                  //   children: [
                  //     ListTile(
                  //       visualDensity: VisualDensity.comfortable,
                  //       minLeadingWidth: 10,
                  //       horizontalTitleGap: 20,
                  //       isThreeLine: false,
                  //       minVerticalPadding: 0,
                  //       tileColor: Color(0xAAFFD6A5),
                  //       title: Text(
                  //         "Free Version",
                  //         textAlign: TextAlign.center,
                  //         maxLines: 1,
                  //         style: const TextStyle(
                  //           color: Color(0xFFA45900),
                  //           fontFamily: "Montserrat",
                  //           letterSpacing: 0.5,
                  //           fontWeight: FontWeight.w600,
                  //         ),
                  //       ),
                  //     ),

                  //   ],
                  // ),
                ],
              ),
            ),
            ListTile(
              visualDensity: VisualDensity.comfortable,
              minLeadingWidth: 0,
              horizontalTitleGap: 20,
              minVerticalPadding: 0,
              title: Text(
                "Plan description",
                textAlign: TextAlign.left,
                maxLines: 1,
                style: const TextStyle(
                  color: Color(0xFFA45900),
                  fontFamily: "Montserrat",
                  letterSpacing: 0.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ListTile(
              visualDensity: VisualDensity.comfortable,
              minLeadingWidth: 10,
              minVerticalPadding: 0,
              horizontalTitleGap: 20,
              leading: Image(
                  height: 30,
                  width: 20,
                  image: AssetImage("assets/images/planvector.png")),
              title: Text(
                "Free Account Registration as Child Admin for less than 1 year All functionality will available",
                style: const TextStyle(
                    color: Color(0xFF818181),
                    fontFamily: "Montserrat",
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.w600,
                    fontSize: 12),
              ),
            ),
            ListTile(
              visualDensity: VisualDensity.comfortable,
              minLeadingWidth: 10,
              minVerticalPadding: 0,
              horizontalTitleGap: 20,
              leading: Image(
                  height: 30,
                  width: 20,
                  image: AssetImage("assets/images/planvector.png")),
              title: Text(
                "Premium Account registered as Child Admin for 1 year All functionality will available .Paid membership costs '\$1.9' per month/ '\$9.99' semi-annual '\$19.99' per year, the fee is per family, and the same parent is only charged once, which can be paid by the father or mother.",
                style: const TextStyle(
                    color: Color(0xFF818181),
                    fontFamily: "Montserrat",
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.w600,
                    fontSize: 12),
              ),
            ),
            ListTile(
              visualDensity: VisualDensity.comfortable,
              minLeadingWidth: 10,
              minVerticalPadding: 0,
              horizontalTitleGap: 20,
              leading: Image(
                  height: 30,
                  width: 20,
                  image: AssetImage("assets/images/planvector.png")),
              title: Text(
                "Free Plan After 1 year expired and you will have to purchase Premium plan to enjoy all functionality",
                style: const TextStyle(
                    color: Color(0xFF818181),
                    fontFamily: "Montserrat",
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.w600,
                    fontSize: 12),
              ),
            ),
            ListTile(
              visualDensity: VisualDensity.comfortable,
              minLeadingWidth: 10,
              minVerticalPadding: 0,
              horizontalTitleGap: 20,
              leading: Image(
                  height: 30,
                  width: 20,
                  image: AssetImage("assets/images/planvector.png")),
              title: Text(
                "Invited users Account registration less than 1 year All functionality available :- Free",
                style: const TextStyle(
                    color: Color(0xFF818181),
                    fontFamily: "Montserrat",
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.w600,
                    fontSize: 12),
              ),
            ),
            ListTile(
              visualDensity: VisualDensity.comfortable,
              minLeadingWidth: 10,
              minVerticalPadding: 0,
              horizontalTitleGap: 20,
              leading: Image(
                  height: 30,
                  width: 20,
                  image: AssetImage("assets/images/planvector.png")),
              title: Text(
                "Invited users plan After 1 year expired and user will have to purchase Premium plan to enjoy all functionality",
                style: const TextStyle(
                    color: Color(0xFF818181),
                    fontFamily: "Montserrat",
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.w600,
                    fontSize: 12),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                purchasedPremiumPlan("\$1.9/Month", "Month", "1.9"),
                purchasedPremiumPlan("\$9.99/Quater", "Quarterly", "9.99"),
                purchasedPremiumPlan("\$19.98/Yearly", "Yearly", "19.98"),
              ],
            ), //Month Quarterly Yearly
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //   children: [
            //     purchasePremiumPlan("Trial Version", "Trial"),
            //     purchasePremiumPlan("Free Version", "Free"),
            //     purchasePremiumPlan("Premium Version", "Premium"),
            //   ],
            // ),
            SizedBox(
              height: 5,
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        toolbarHeight: 40,
        bottomOpacity: 0,
        iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
        automaticallyImplyLeading: true,
        centerTitle: true,
        actions: [
          TextButton(
            child: const Text(
              "Transaction",
              style: TextStyle(
                  color: Color(0xFF6790D3),
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                  fontSize: 14),
            ),
            onPressed: () {
              getTransactions();
//
            },
          )
        ],
        title: const Text("Storage",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF6790D3),
              fontFamily: "Montserrat",
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            )),
      ),
      resizeToAvoidBottomInset: false,
      body: body(),
    );
  }
}
