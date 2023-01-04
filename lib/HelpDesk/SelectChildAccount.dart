import 'dart:io';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';

import 'ContactModel.dart';
import 'FeedBack.dart';

class SelectedChildPage extends StatefulWidget {
  const SelectedChildPage({Key? key}) : super(key: key);

  @override
  State<SelectedChildPage> createState() => _SelectedChildPageState();
}

class _SelectedChildPageState extends State<SelectedChildPage> {
  List<ContactModel> contacts = [
    ContactModel("Child Name :1", "Birth Day Time", false),
    ContactModel("Child Name :2", "Birth Day Time", false),
    ContactModel("Child Name :3", "Birth Day Time", false),
    ContactModel("Child Name :4", "Birth Day Time", false),
  ];

  List<ContactModel> selectedContacts = [];

  int _selectedIndex = 0;

  late String selectedRadio;

  String? check;

  setSelectedRadio(index) {
    setState(() {
      _selectedIndex = index;
    });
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

  void showToast() {
    Fluttertoast.showToast(
        msg: 'Type Our Feedback',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.white,
        textColor: Colors.blue);
  }

  @override
  Widget build(BuildContext context) {
    print(_selectedIndex);

    print(check);
    // print(contacts.indexOf(contacts));
    var ScreenSize = MediaQuery.of(context);
    print(contacts);

    return SafeArea(
      child: Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 1,
            automaticallyImplyLeading: false,
            leading: IconButton(
              onPressed: () {
                // _SuccessMessage2(context);
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back_ios),
              color: Color(0xff6790D3),
            ),
            title: Row(
              children: [
                Text(
                  "Selected child's account",
                  style: TextStyle(
                    fontSize: 17.0,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff6790D3),
                    fontFamily: 'Montserrat Alternates',
                  ),
                ),
              ],
            ),
            // titleSpacing: -11,
            centerTitle: true,
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                      // color: Colors.green,
                      width: ScreenSize.size.width * 0.22,
                      child: IconButton(
                        icon: Text(
                          "Confirm",
                          style: TextStyle(
                            fontSize: 13.0,
                            fontWeight: FontWeight.w600,
                            color: Color(0xff6790D3),
                            fontFamily: 'Montserrat Alternates',
                          ),
                        ),
                        onPressed: () {
                          // _SuccessMessage2(context);
                          // showToast();
                          Navigator.pop(
                            context,
                            MaterialPageRoute(
                                builder: (context) => FeedBack(),
                                maintainState: true),
                          );
                        },
                      )),
                ],
              ),
            ],
          ),
          body: ListView.builder(
            itemCount: contacts.length,
            itemBuilder: (BuildContext context, int index) {
              return ContactItem(contacts[index].name,
                  contacts[index].barthdate, contacts[index].isSelected, index);
            },
          )),
    );
  }

  int value = 0;
  Widget ContactItem(
      String name, String phoneNumber, bool isSelected, int index) {
    var radio = Radio(
      value: index,
      groupValue: _selectedIndex,
      // activeColor: _selectedIndex == index ? Colors.blue : Colors.blue,
      onChanged: (selectedIndex) async {
        setSelectedRadio(index);
      },
    );
    return ListTile(
      leading: CircleAvatar(
        child: Image.asset("assets/images/woman 11.png"),
      ),
      title: Text(name),
      subtitle: Text(phoneNumber),
      trailing: Container(
        child: radio,
      ),
      // trailing: isSelected
      //     ? Icon(
      //         Icons.stop_circle_outlined,
      //         color: Colors.blue[700],
      //       )
      //     : Icon(
      //         Icons.circle_outlined,
      //         color: Colors.black,
      //       ),

      onTap: (() {
        setState(() {
          // index.toString();
          check = name;
          var value = contacts[index].isSelected;
          contacts[index].isSelected = setSelectedRadio(index) ?? true;
          if (contacts[index].isSelected == true) {
            selectedContacts.add(ContactModel(name, phoneNumber, true));
          } else if (contacts[index].isSelected == false) {
            selectedContacts
                .removeWhere((element) => element.name == contacts[index].name);
          }
        });
      }),
    );
  }
}

class HomePage123 extends StatefulWidget {
  late final String title;
  @override
  State<HomePage123> createState() => _HomePage123State();
}

class _HomePage123State extends State<HomePage123> {
  // File? image;

  // Future pickImage(ImageSource source) async {
  //   try {
  //     final image = await ImagePicker().pickImage(source: ImageSource.gallery);

  //     if (image == null) return;

  //     final imageTemporary = File(image.path);
  //     setState(() => this.image = imageTemporary);
  //   } on PlatformException catch (e) {
  //     print("failed to pick image: $e");
  //   }
  // }

  // List _images = [];
  // File? _image;

  // Future getImage() async {
  //   final image = await ImagePicker().pickImage(source: ImageSource.camera);

  //   setState(() {
  //     _image = image as File?;
  //   });
  // }

  final ImagePicker _picker = ImagePicker();
  List<XFile>? _imageFileList = [];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SafeArea(
            child: Column(
          children: [
            OutlinedButton(
                onPressed: () {
                  selectedImages();
                },
                child: Text("Selected Images")),
            SizedBox(
              height: 5,
            ),
            Expanded(
                child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                  itemCount: _imageFileList!.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3),
                  itemBuilder: (BuildContext context, int index) {
                    return Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: Image.file(
                        File(_imageFileList![index].path),
                        fit: BoxFit.cover,
                      ),
                    );
                  }),
            ))
          ],
        )),

        // body: Center(
        //     child: _image == null
        //         ? Text("Image is not loaded")
        //         : Image.file(_image!)),
        // floatingActionButton: FloatingActionButton(
        //     onPressed: getImage,
        //     tooltip: 'Increment',
        //     child: Icon(Icons.camera_alt))

        // children: [
        //   Spacer(),
        //   image != null
        //       ? Image.file(
        //           image!,
        //           width: 160,
        //           height: 160,
        //           fit: BoxFit.cover,
        //         )
        //       : FlutterLogo(size: 160),
        //   const SizedBox(height: 24),
        //   Text(
        //     'Image Picker',
        //   ),
        //   const SizedBox(
        //     height: 48,
        //   ),
        //   GestureDetector(
        //     child: Text("Hello"),
        //     onTap: (() => pickImage(ImageSource.gallery)),
        //   )
        // ],
      ),
    );
  }

  Future<void> selectedImages() async {
    final List<XFile>? selectedImages = await _picker.pickMultiImage();
    if (selectedImages!.isNotEmpty) {
      _imageFileList!.addAll(selectedImages);
    }

    print("image List Length : " + _imageFileList!.length.toString());
    setState(() {});
  }
//   Tile({required int index}) {}
}
