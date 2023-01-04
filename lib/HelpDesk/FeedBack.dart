import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';

import 'GetTicketModel.dart';
import 'HelpandFeedback.dart';
import 'SelectChildAccount.dart';

class FeedBack extends StatefulWidget {
  const FeedBack({Key? key}) : super(key: key);

  @override
  State<FeedBack> createState() => _FeedBackState();
}

class _FeedBackState extends State<FeedBack> {
  late GetTicket? _GetTicket;
  TextEditingController problem = TextEditingController();
  TextEditingController jobController = TextEditingController();
  // final ImagePicker _picker = ImagePicker();
  // List<XFile>? _imageFileList = [];
  String check = 'Notification Form';
  File? selectedImage1;
  File? selectedImage2;
  File? selectedImage3;
  String base64Image = "";

  // Future<GetTicket?> submitData(
  //   problem,
  //   selectedImage1,
  //   selectedImage2,
  //   selectedImage3,
  // ) async {
  //   var image;
  //   var response = await post(
  //       Uri.https(

  //       ),
  //       body: {
  //         "problem": problem,
  //         // "child_id": id,
  //         "first_image": File(image.path1),

  //         "second_image": selectedImage2,
  //         "third_image": selectedImage3,
  //       });

  //   var data = jsonDecode(response.body);
  //   print(response.body);
  //   if (response.statusCode == 200) {
  //     print("sucess");
  //   } else {
  //     print('failed');
  //   }
  // }

// Future<dynamic> get(String url) async {
//     //Pass headers below
//     return http.post(url, headers: {"Authorization": "Some token"}).then(
//         (http.Response response) {
//       final int statusCode = response.statusCode;
//       LogUtils.d("====response ${response.body.toString()}");

//       if (statusCode < 200 || statusCode >= 400 || json == null) {
//         throw new ApiException(jsonDecode(response.body)["message"]);
//       }
//       return _decoder.convert(response.body);
//     });
//   }
  File? image;
  final _picker = ImagePicker();
  bool showSpinner = false;
  Future getImage() async {
    final PickedFile =
        await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (PickedFile != null) {
      image = File(PickedFile.path);
      setState(() {});
    } else {
      print('no image selected');
    }
  }

  // Future<void> uploadImage() async {
  //   setState(() {
  //     showSpinner = true;
  //   });
  //   var steam = new http.ByteStream(image!.openRead());
  //   steam.cast();
  //   var length = await image!.length();
  //   var uri = Uri.parse(
  //       'https://infograinsdevelopment.com/Littlest-Precious/api/send-message-ticket');
  //   var request = new http.MultipartRequest('Post', uri);
  //   request.fields['title'] = 'Static title';
  // }

  Future<void> chooseImage(type) async {
    var image;
    if (type == "camera") {
      image = await ImagePicker().pickImage(
        source: ImageSource.camera,
      );
    } else {
      image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
      );
    }
    if (image != null) {
      setState(() {
        selectedImage1 = File(image.path);

        base64Image = base64Encode(selectedImage1!.readAsBytesSync());
      });
    }
    // submitForm() async {
    //   var http;
    //   final response = await http.post(
    //     submitData,
    //     headers: {
    //       HttpHeaders.authorizationHeader:
    //           'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiYTViYjkxNmIwZDJhZDBhZWMyNGUxZjU0Y2NhNDdjOGRjMzIxNjVmZGY3ZTE3N2Q4YmRhM2MwN2QwOTg2ZDM2NDE0MmE2MjgwMGZkMzAxNTQiLCJpYXQiOjE2NjU3Mzg0MTguNDA0OTIxMDU0ODQwMDg3ODkwNjI1LCJuYmYiOjE2NjU3Mzg0MTguNDA0OTI3MDE1MzA0NTY1NDI5Njg3NSwiZXhwIjoxNjk3Mjc0NDE4LjMxMDkzMDAxMzY1NjYxNjIxMDkzNzUsInN1YiI6IjEwNCIsInNjb3BlcyI6W119.IV0sVqAGlDFHJjSCisCa3TbcbYeF_WRd3B_zcORoclSwdOE-1WNHuvCywNLGAE37tDgDLiGF6yOOmkasTLxZcb0aKX3majgmyHZyjEfLoeiZFcVzBLlDcrZnVthfDpz2t3bfJ_hnu_TREiAGnQUjJnVznm9a4tlO1apcsuFRptWB6inQDOxf29oHOQ8K1hfAoANIgkWQkLzVaGKWB1iDDvN0pM7XqSGQ_pP0jMU8BkasPgHrAU34ZvJPzrIFSwE4GbigiOi7IaLk4OzCkw7gOOjMNfz5md4OrcgQdM8VJ5NSWGff17R-tKK0UxlQe9-LG-0-zLVejLSKev9bMIOCU0Z3vEu_47TiMfmgOOavZ4r433IH1F5AAnY8DVFhx_VZ_ayPoXbfCV2-27I3Nf1LA1x4DTeF4ZRlbFKG5XGTGSZ--BCZL7kfdYoS3NgjZnOv4i2yCIHbIel_xKYlvQ5w_6E5_crLaxmq2yfa2jRQ17CZIZuebhm5ajwjuRA3ITh0pZuqohgL-9hc4_uooa-iVtfTuU6GFZovYYUTKxJ-Pl-5t42NfU8gzna_q-XzzqjYumMa6lCLvP_OzvWThRozi8Fq4dIR8L3u4p0iibUwuH7yTgD7xjq28yfKgPx1Y3ssrbgWoJmh-mYQkEz8ezZW5BNUJsYqsxmDv59jLvc1Sw'
    //     },
    //     body: {
    //       // 'user_id': userId
    //       'photo': selectedImage1 != null
    //           ? 'data:image/png;base64,' +
    //               base64Encode(selectedImage1.readAsBytesSync())
    //           : '',
    //     },
    //   );

    //   final responseJson = json.decode(response.body);

    //   print(responseJson);
    // }
  }

  Future<void> chooseImage1(type) async {
    var image;
    if (type == "camera") {
      image = await ImagePicker().pickImage(
        source: ImageSource.camera,
      );
    } else {
      image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
      );
    }
    if (image != null) {
      setState(() {
        selectedImage2 = File(image.path);

        base64Image = base64Encode(selectedImage2!.readAsBytesSync());
      });
    }
  }

  Future<void> chooseImage2(type) async {
    var image;
    if (type == "camera") {
      image = await ImagePicker().pickImage(
        source: ImageSource.camera,
      );
    } else {
      image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
      );
    }
    if (image != null) {
      print("Selected");
      setState(() {
        selectedImage3 = File(image.path);

        //  print(base64Image);
        //        print(File(image.path));
        base64Image = base64Encode(selectedImage3!.readAsBytesSync());
      });
    } else {
      print("Image not sel");
    }
  }

  var getValue;
  var standardPassword = TextEditingController();
  bool isHiddenPassword = true;
  bool passwordObscured = true;
  bool passwordObscured1 = true;
  late String _name, _email, _Feedback, _phone, _password = "12345";
  TextEditingController input = TextEditingController();
  TextEditingController _current = TextEditingController();
  TextEditingController _password1 = TextEditingController();
  TextEditingController _confirmpassword = TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  validator() {
    if (_formkey.currentState != null && _formkey.currentState!.validate()) {
      // Navigator.push(context, MaterialPageRoute(builder: ((context) {
      //   return ChatAppBar();
      // })));
      // Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //       builder: (context) => FeedbackHistory(), maintainState: true),
      // );
      print("validate");
      // _SuccessMessage7(context);
    } else {
      print("not validate");
      if (!_formkey.currentState!.validate()) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          duration: const Duration(seconds: 2),
          content: const Text(
            'Your Child Feedback Is Requried',
            style: TextStyle(
              fontSize: 17.0,
              fontWeight: FontWeight.w300,
              color: Color(0xff6790D3),
              fontFamily: 'Montserrat Alternates',
            ),
            textAlign: TextAlign.center,
          ),
          backgroundColor: Color(0xffFFFFFF),
          behavior: SnackBarBehavior.fixed,
          // elevation: 15,
        ));
      }
    }
  }

  final myController = TextEditingController();
  @override
  void dispose() {
    // Clean up the controller when the widget is disposed.
    myController.dispose();
    super.dispose();
  }

  void showToast1() {
    int toastDurationInMilliSeconds;
    Fluttertoast.showToast(
        msg: 'Please Choose your',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 60,
        backgroundColor: Colors.red,
        textColor: Colors.yellow);
  }

  void showToast() {
    int toastDurationInMilliSeconds;
    Fluttertoast.showToast(
        msg: 'This is toast notification',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 60,
        backgroundColor: Colors.red,
        textColor: Colors.yellow);
  }

  void showToast12() {
    Fluttertoast.showToast(
        msg: 'Selected Images',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.yellow);
  }

  @override
  Widget build(BuildContext context) {
    var ScreenSize = MediaQuery.of(context);
    return SafeArea(
      child: Scaffold(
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
                    builder: (context) => HelpandFeedback(
                          title: '',
                        ),
                    maintainState: true),
              );
            },
            icon: Icon(Icons.arrow_back_ios),
            color: Color(0xff6790D3),
          ),
          title: Text(
            "Add Ticket",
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
                        leading: Container(
                          // color: Colors.amber,
                          width: ScreenSize.size.width * 0.60,
                          child: Text(
                            "Please choose babies",
                            style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                              fontFamily: 'Montserrat Alternates',
                            ),
                          ),
                        ),
                        onTap: (() {
                          // showToast();
                          // _SuccessMessage6(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => SelectedChildPage(),
                                maintainState: false),
                          );
                        }),
                        trailing: Container(
                          width: ScreenSize.size.width * 0.42,
                          // color: Colors.green,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: ScreenSize.size.width * 0.01,
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        // color: Colors.green,
                                        // width: ScreenSize.size.width * 0.12,
                                        child: CircleAvatar(
                                          child: Image.asset(
                                              "assets/images/woman 11.png"),
                                        ),
                                      ),
                                      //   SizedBox(
                                      //  width: ScreenSize.size.width*0.001,
                                      //   ),
                                      Container(
                                        //  color: Colors.red,
                                        width: ScreenSize.size.width * 0.22,
                                        child: const Text(
                                          "Notification Form",
                                          style: TextStyle(
                                            fontSize: 8.0,
                                            fontWeight: FontWeight.w300,
                                            color: Colors.black,
                                            fontFamily: 'Montserrat Alternates',
                                          ),
                                          // textAlign: TextAlign.justify,
                                          textAlign: TextAlign.end,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              // SizedBox(width: 2),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    // color: Colors.amber,
                                    width: ScreenSize.size.width * 0.07,
                                    child: GestureDetector(
                                      child: IconButton(
                                        onPressed: () {
                                          _SuccessMessage(context);
                                          Navigator.push(context,
                                              MaterialPageRoute(
                                                  builder: ((context) {
                                            return SelectedChildPage();
                                          })));
                                        },
                                        icon: Icon(
                                          Icons.arrow_forward_ios,
                                          color: Colors.grey,
                                        ),
                                        iconSize: 20,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  color: Color.fromARGB(255, 241, 240, 234),
                  height: ScreenSize.size.height * 0.009,
                ),
                Container(
                  height: ScreenSize.size.height * 0.05,
                  color: Colors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    // crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        //   color: Colors.amber,
                        height: ScreenSize.size.height * 0.05,
                        width: ScreenSize.size.width * 0.96,
                        child: Row(
                          children: [
                            Text(
                              "Hello, Please type your feedback",
                              style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                                fontFamily: 'Montserrat Alternates',
                              ),
                              textAlign: TextAlign.start,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: ScreenSize.size.height * 0.006,
                ),
                Container(
                  // color: Colors.grey[300],
                  width: ScreenSize.size.width * 0.95,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8.0),
                          topRight: Radius.circular(8.0),
                          bottomLeft: Radius.circular(8.0),
                          bottomRight: Radius.circular(8.0)),
                      // color: Color.fromARGB(255, 247, 237, 231),
                      color: Colors.grey[300]),
                  // height:  ScreenSize.size.height*0.20,
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Form(
                      key: _formkey,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: problem,
                            onChanged: ((value) {
                              setState(() {
                                _Feedback = value;
                                print(_Feedback);
                              });
                            }),
                            // controller: _confirmpassword,
                            validator: (String? value) {
                              if (value == null || value.trim().length == 0) {
                                return "";
                              }
                              return null;
                            },
                            // minLines: 5,
                            maxLines: 5,

                            decoration: InputDecoration(
                              hintText: "We'd love to hear your feedback :)",
                              hintStyle: TextStyle(
                                fontSize: 15.0,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff818181),
                                fontFamily: 'Montserrat Alternates',
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  height: ScreenSize.size.height * 0.05,
                  color: Colors.white,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        // color: Colors.amber,
                        height: ScreenSize.size.height * 0.05,
                        width: ScreenSize.size.width * 0.96,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              "Upload Screenshots",
                              style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                                fontFamily: 'Montserrat Alternates',
                              ),
                              textAlign: TextAlign.start,
                            ),
                            Text(
                              "(optional)",
                              style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff818181),
                                fontFamily: 'Montserrat Alternates',
                              ),
                              textAlign: TextAlign.start,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: ScreenSize.size.height * 0.006,
                ),
                Container(
                  color: Colors.white,
                  width: ScreenSize.size.width * 0.98,
                  // height:  ScreenSize.size.height*0.20,
                  child: GestureDetector(
                    onTap: () {
                      //  Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (context) =>HomePage123(),
                      //     ));
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        GestureDetector(
                          onTap: () {
                            chooseImage("Gallery");
                          },
                          child: Container(
                            height: ScreenSize.size.height * 0.18,
                            width: ScreenSize.size.width * 0.28,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(8.0),
                                    topRight: Radius.circular(8.0),
                                    bottomLeft: Radius.circular(8.0),
                                    bottomRight: Radius.circular(8.0)),
                                // color: Color.fromARGB(255, 247, 237, 231),
                                color: Colors.grey[300]),
                            child: selectedImage1 != null
                                ? Image.file(
                                    selectedImage1!,
                                    fit: BoxFit.cover,
                                    height: 100,
                                    width: 100,
                                  )
                                : Container(
                                    child: IconButton(
                                        onPressed: () {
                                          chooseImage("Gallery");
                                        },
                                        icon: Icon(Icons.add_photo_alternate),
                                        iconSize: 40,
                                        color: Colors.white),
                                  ),
                          ),
                        ),
                        // Container(
                        //     height: ScreenSize.size.height * 0.18,
                        //     width: ScreenSize.size.width * 0.28,
                        //     decoration: BoxDecoration(
                        //       borderRadius: BorderRadius.circular(20),
                        //       color: Color.fromARGB(255, 247, 237, 231),
                        //     ),
                        //     child: Column(
                        //       mainAxisAlignment: MainAxisAlignment.center,
                        //       children: [
                        //         IconButton(
                        //             onPressed: () {},
                        //             icon: Icon(Icons.add_photo_alternate),
                        //             iconSize: 40,
                        //             color: Colors.white)
                        //       ],
                        //     )),
                        GestureDetector(
                          onTap: () {
                            chooseImage1("Gallery");
                          },
                          child: Container(
                            height: ScreenSize.size.height * 0.18,
                            width: ScreenSize.size.width * 0.28,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(8.0),
                                    topRight: Radius.circular(8.0),
                                    bottomLeft: Radius.circular(8.0),
                                    bottomRight: Radius.circular(8.0)),

                                // color: Color.fromARGB(255, 247, 237, 231),
                                color: Colors.grey[300]),
                            child: selectedImage2 != null
                                ? Image.file(
                                    selectedImage2!,
                                    fit: BoxFit.cover,
                                    // height: 100,
                                    // width: 100,
                                  )
                                : Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(8.0),
                                            topRight: Radius.circular(8.0),
                                            bottomLeft: Radius.circular(8.0),
                                            bottomRight: Radius.circular(8.0)),
                                        // color: Color.fromARGB(255, 247, 237, 231),
                                        color: Colors.grey[300]),
                                    child: IconButton(
                                        onPressed: () {
                                          chooseImage1("Gallery");
                                        },
                                        icon: Icon(Icons.add_photo_alternate),
                                        iconSize: 40,
                                        color: Colors.white),
                                  ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            chooseImage2("Gallery");
                          },
                          child: Container(
                            height: ScreenSize.size.height * 0.18,
                            width: ScreenSize.size.width * 0.28,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(8.0),
                                    topRight: Radius.circular(8.0),
                                    bottomLeft: Radius.circular(8.0),
                                    bottomRight: Radius.circular(8.0)),
                                // color: Color.fromARGB(255, 247, 237, 231),
                                color: Colors.grey[300]),
                            child: selectedImage3 != null
                                ? Image.file(
                                    selectedImage3!,
                                    fit: BoxFit.cover,
                                    height: 100,
                                    width: 100,
                                  )
                                : Container(
                                    child: IconButton(
                                        onPressed: () {
                                          chooseImage2("Gallery");
                                        },
                                        icon: Icon(Icons.add_photo_alternate),
                                        iconSize: 40,
                                        color: Colors.white),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: ScreenSize.size.height * 0.03,
                ),
                Container(
                  //  color: Colors.amber,
                  height: ScreenSize.size.height * 0.19,
                  width: ScreenSize.size.width * 0.93,
                  child: Text(
                    "Latent because the topics are hidden. We have a bunch of texts and we want the algorithm to put them into clusters that will make sense to us. For example, if our text data come from news content.",
                    style: TextStyle(
                      fontSize: 13.0,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                      fontFamily: 'Montserrat Alternates',
                    ),
                    textAlign: TextAlign.justify,
                    maxLines: 6,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  // color: Colors.amber,
                  width: ScreenSize.size.width * 0.53,
                  child: Column(
                    children: <Widget>[
                      GestureDetector(
                        onTap: () async {
                          // String name = problem.text;
                          // var first_image = selectedImage1;
                          // var second_image = selectedImage2;
                          // var third_image = selectedImage3;
                          // GetTicket? data = await submitData(
                          //   problem,
                          //   first_image,
                          //   second_image,
                          //   third_image,
                          // );
                          // setState(() {
                          //   _GetTicket = data;
                          // });
                          // _SuccessMessage(context);
                          //  showToast();
                          validator();
                        },
                        child: Container(
                          alignment: Alignment.center,
                          //  height: ScreenSize.size.height * 0.10,
                          width: ScreenSize.size.width * 0.55,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: Colors.green,
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Send ',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'Montserrat Alternates',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 20),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Container(
                //   child: IconButton(
                //       onPressed: () {
                //         chooseImage("Gallery");
                //       },
                //       icon: Icon(Icons.home)),
                // )
              ],
            ),
          ),
        ),
      ),
    );
  }

  _SuccessMessage2(BuildContext context) {
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      duration: const Duration(seconds: 2),
      content: Container(
        child: Text(
          "Please Write Feedback Your Child",
          textAlign: TextAlign.center,
        ),
        padding: const EdgeInsets.all(8),
        height: 40,
        decoration: const BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.all(Radius.circular(10))),
      ),
      backgroundColor: Colors.transparent,
      behavior: SnackBarBehavior.floating,
      elevation: 0,
    ));
  }

  _SuccessMessage6(BuildContext context) {
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      duration: const Duration(seconds: 2),
      content: Container(
        child: Text(
          "Please Select Your Child Account...",
          textAlign: TextAlign.center,
        ),
        padding: const EdgeInsets.all(8),
        height: 40,
        decoration: const BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.all(Radius.circular(10))),
      ),
      backgroundColor: Colors.transparent,
      behavior: SnackBarBehavior.floating,
      elevation: 0,
    ));
  }

  _SuccessMessage7(BuildContext context) {
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      duration: const Duration(seconds: 2),
      content: Container(
        child: Text(
          "Your Child Feedback History...",
          textAlign: TextAlign.center,
        ),
        padding: const EdgeInsets.all(8),
        height: 40,
        decoration: const BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.all(Radius.circular(10))),
      ),
      backgroundColor: Colors.transparent,
      behavior: SnackBarBehavior.floating,
      elevation: 0,
    ));
  }

  _SuccessMessage8(BuildContext context) {
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      duration: const Duration(seconds: 2),
      content: Container(
        child: Text(
          "Please Select Your Child Image...",
          textAlign: TextAlign.center,
        ),
        padding: const EdgeInsets.all(8),
        height: 40,
        decoration: const BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.all(Radius.circular(10))),
      ),
      backgroundColor: Colors.transparent,
      behavior: SnackBarBehavior.floating,
      elevation: 0,
    ));
  }

  _SuccessMessage(BuildContext context) {
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      duration: const Duration(seconds: 3),
      content: const Text(
        'Your Child Feedback Is Requried',
        style: TextStyle(
          fontSize: 17.0,
          fontWeight: FontWeight.w300,
          color: Color(0xff6790D3),
          fontFamily: 'Montserrat Alternates',
        ),
        textAlign: TextAlign.center,
      ),

      // content: Container(
      //   child: Text(
      //     "Please type Your Feedback...",
      //     textAlign: TextAlign.center,
      //   ),
      //   padding: const EdgeInsets.all(8),
      //   height:40,
      //   decoration: const BoxDecoration(
      //       color: Colors.blue,
      //       borderRadius: BorderRadius.all(Radius.circular(10))),
      // ),
      backgroundColor: Color(0xffFFFFFF),
      behavior: SnackBarBehavior.floating,
      elevation: 0,
    ));
  }
}

//  Container(     height: ScreenSize.size.height * 0.18,
//                             width: ScreenSize.size.width * 0.28,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.only(topLeft: Radius.circular(8.0),topRight: Radius.circular(8.0),bottomLeft: Radius.circular(8.0),bottomRight: Radius.circular(8.0)),
//                               color: Color.fromARGB(255, 247, 237, 231),
//                             ),
//                   child:     IconButton(
//                                         onPressed: () {
//                                           selectedImages();
//                                         },
//                                         icon: Icon(Icons.add_photo_alternate),
//                                         iconSize: 40,
//                                         color: Colors.white,
//                                         //  color: Color.fromARGB(255, 197, 243, 241),
//                                       ))
