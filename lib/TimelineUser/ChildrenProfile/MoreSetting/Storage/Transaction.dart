import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ipfs_family_album/StateManagement/MyController.dart';

//
class TransactionHistory extends StatelessWidget {
  TransactionHistory({Key? key}) : super(key: key);
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  MyController controller = Get.put(MyController());
  @override
  Widget build(BuildContext context) {
    Widget body() {
      return (controller.childPlanTransactionDetail.value
                  .childPlanTransactionDetail?.history.length ==
              0)
          ? Container(
              alignment: Alignment.center,
              child: Text("Transaction Not Found",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF6790D3),
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  )),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(0),
              itemBuilder: (cnt, index) {
                return ListTile(
                    onTap: (() {
                      if (controller
                              .childPlanTransactionDetail
                              .value
                              .childPlanTransactionDetail
                              ?.history[index]
                              .paymentId !=
                          null) {
                        Get.bottomSheet(
                            backgroundColor: Colors.white,
                            BottomSheet(
                                onClosing: () {},
                                constraints: BoxConstraints(
                                  maxHeight: 150,
                                ),
                                builder: (cnt) {
                                  return ListView(
                                    children: [
                                      ListTile(
                                          minVerticalPadding: 10,
                                          visualDensity:
                                              VisualDensity.comfortable,
                                          minLeadingWidth: 10,
                                          horizontalTitleGap: 10,
                                          title: Text(
                                            "PaymentId",
                                            style: TextStyle(
                                              color: Color(0xFF6790D3),
                                              fontFamily: "Montserrat",
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          trailing: Obx(() {
                                            return Text(
                                              "${controller.childPlanTransactionDetail.value.childPlanTransactionDetail?.history[index].paymentId}",
                                              style: const TextStyle(
                                                color: Color(0xFF6790D3),
                                                fontFamily: "Montserrat",
                                                fontWeight: FontWeight.w600,
                                              ),
                                            );
                                          })),
                                      ListTile(
                                          minVerticalPadding: 10,
                                          visualDensity:
                                              VisualDensity.comfortable,
                                          minLeadingWidth: 10,
                                          horizontalTitleGap: 10,
                                          title: Text(
                                            "PaymentBy",
                                            style: TextStyle(
                                              color: Color(0xFF6790D3),
                                              fontFamily: "Montserrat",
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          trailing: Obx(() {
                                            return Text(
                                              "${controller.childPlanTransactionDetail.value.childPlanTransactionDetail?.history[index].paymentBy}",
                                              style: const TextStyle(
                                                color: Color(0xFF6790D3),
                                                fontFamily: "Montserrat",
                                                fontWeight: FontWeight.w600,
                                              ),
                                            );
                                          })),
                                      ListTile(
                                          minVerticalPadding: 10,
                                          visualDensity:
                                              VisualDensity.comfortable,
                                          minLeadingWidth: 10,
                                          horizontalTitleGap: 10,
                                          title: Text(
                                            "ExpireDate",
                                            style: TextStyle(
                                              color: Color(0xFF6790D3),
                                              fontFamily: "Montserrat",
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          trailing: Obx(() {
                                            return Text(
                                              "${controller.childPlanTransactionDetail.value.childPlanTransactionDetail?.history[index].expireDate.toString().substring(0, 10)}",
                                              style: const TextStyle(
                                                color: Color(0xFF6790D3),
                                                fontFamily: "Montserrat",
                                                fontWeight: FontWeight.w600,
                                              ),
                                            );
                                          })),
                                    ],
                                  );
                                }));
                      }
                    }),
                    minVerticalPadding: 10,
                    visualDensity: VisualDensity.comfortable,
                    minLeadingWidth: 10,
                    horizontalTitleGap: 10,
                    title: Obx(() {
                      return Text(
                        controller
                                    .childPlanTransactionDetail
                                    .value
                                    .childPlanTransactionDetail
                                    ?.history[index]
                                    .planType
                                    .toString() ==
                                "month"
                            ? "Monthly Premium ${controller.childPlanTransactionDetail.value.childPlanTransactionDetail?.history[index].planStatus.capitalizeFirst.toString() == "Failed" ? "" : "(${controller.childPlanTransactionDetail.value.childPlanTransactionDetail?.history[index].planStatus.capitalizeFirst.toString()})"}"
                            : controller
                                        .childPlanTransactionDetail
                                        .value
                                        .childPlanTransactionDetail
                                        ?.history[index]
                                        .planType
                                        .toString() ==
                                    "annual"
                                ? "Quarterly Premium"
                                : "Yearly Premium",
                        maxLines: 1,
                        style: const TextStyle(
                          // color: Color(0xFF818181),
                          color: Color(0xFF6790D3),
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    }),
                    leading: Obx(() {
                      return controller
                                  .childPlanTransactionDetail
                                  .value
                                  .childPlanTransactionDetail
                                  ?.history[index]
                                  .planStatus
                                  .capitalizeFirst
                                  .toString() ==
                              "Failed"
                          ? Icon(
                              Icons.remove_circle,
                              color: Colors.red,
                            )
                          : Icon(
                              Icons.add_circle_outlined,
                              color: Colors.green,
                            );
                    }),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Obx(() {
                        //   return Text(
                        //     "${controller.childPlanTransactionDetail.value.childPlanTransactionDetail?.history[index].date.toString().substring(0, 10).split("-").last}/${controller.childPlanTransactionDetail.value.childPlanTransactionDetail?.history[index].date.toString().substring(0, 10).split("-")[1]} | ${controller.childPlanTransactionDetail.value.childPlanTransactionDetail?.history[index].time}",
                        //     style: const TextStyle(
                        //       color: Color(0xFF818181),
                        //       fontFamily: "Montserrat",
                        //       fontWeight: FontWeight.w600,
                        //     ),
                        //   );
                        // }),
                        Obx(() {
                          return Text(
                            "${controller.childPlanTransactionDetail.value.childPlanTransactionDetail?.history[index].paymentId == null ? 'Failed' : 'Success'}",
                            style: TextStyle(
                              color: (controller
                                          .childPlanTransactionDetail
                                          .value
                                          .childPlanTransactionDetail
                                          ?.history[index]
                                          .paymentId ==
                                      null)
                                  ? Colors.red
                                  : Colors.green,
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                            ),
                          );
                        }),
                        Obx(() {
                          return Text(
                            "\$ ${controller.childPlanTransactionDetail.value.childPlanTransactionDetail?.history[index].amount}",
                            style: const TextStyle(
                              color: Color(0xFF6790D3),
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.w600,
                            ),
                          );
                        })
                      ],
                    ),
                    subtitle: Text(
                      "Littlest Family Album Pvt Ltd",
                      style: TextStyle(
                        color: Color(0xFF818181),
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.w600,
                      ),
                    ));
              },
              separatorBuilder: (cnt, index) {
                return const Divider(
                  color: Color(0xFFDCDCDC),
                  height: 0.5, //1507009
                  thickness: 0.5,
                );
              },
              itemCount: controller.childPlanTransactionDetail.value
                      .childPlanTransactionDetail?.history.length ??
                  0);
    }

    return Scaffold(
        key: _key,
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          toolbarHeight: 40,
          elevation: 0,
          bottomOpacity: 0,
          automaticallyImplyLeading: true,
          centerTitle: true,
          iconTheme: const IconThemeData(color: Color(0xFF6790D3)),
          title: const Text("Transactions",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF6790D3),
                fontFamily: "Montserrat",
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              )),
        ),
        resizeToAvoidBottomInset: false,
        body: body());
  }
}
