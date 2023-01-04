import 'package:flutter/material.dart';
import 'package:ipfs_family_album/Constant/ImageCollage/src/extentions/expand_equally.dart';
import 'package:ipfs_family_album/Constant/ImageCollage/src/widgets/show_image.dart';

import '../models/image.dart';
import '../models/image_layout.dart';

class ImageCollage extends StatefulWidget {
  // Image Collage: Stateful Widget
  const ImageCollage({
    Key? key,
    required this.images,
    this.onClick,
    this.widthSize = 0,
    this.noImageText = "Unable to load",
    this.showMoreBackgroundColor = Colors.black,
    this.showMoreBackgroundOpacity = 0.5,
    this.noImageTextStyle = const TextStyle(
        color: Colors.black, fontWeight: FontWeight.w600, fontSize: 26),
    this.showMore = "",
    this.showMoreTextStyle = const TextStyle(
        color: Colors.white, fontWeight: FontWeight.w600, fontSize: 36),
    this.noImageBackgroundColor = Colors.white,
    this.margin = const EdgeInsets.all(0),
  })  : assert(showMoreBackgroundOpacity <= 1),
        super(key: key);

  // list of the images
  final List<Img> images;

  // onClick on the image it gives the clicked image & the list of the images
  final Function(Img, List<Img>)? onClick;

  // margins that apply for the container that holds the images
  final EdgeInsets margin;

  // by default will get width size
  final double widthSize;

  // show more string that will be shown when there is more than 3 images
  // default: +(how much)
  final String showMore;

  // background color of the last image which will be as a filter
  final Color showMoreBackgroundColor;

  // background opacity of the last iamge
  final double showMoreBackgroundOpacity;

  // show more textStyle
  final TextStyle showMoreTextStyle;

  // if no image found in the list, it will show this text
  final String noImageText;

  // no images textStyle
  final TextStyle noImageTextStyle;

  // no image background color
  final Color noImageBackgroundColor;

  @override
  State<ImageCollage> createState() => ImageCollageState();
}

late double size;

class ImageCollageState extends State<ImageCollage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.widthSize == 0) {
      size = MediaQuery.of(context).size.width -
          widget.margin.left -
          widget.margin.right;
    } else {
      size = widget.widthSize;
    }
    print("width :$size");

    return SizedBox(
      height: size,
      width: size,
      child: _buildLayout(context),
    );
  }

  Widget _buildLayout(context) {
    //int.parse(widget.images.length.toString())
    print("url:- ${widget.images.toList()}");
    switch (int.parse(widget.images.length.toString())) {
      case 0:
        print("widget.images.length ${widget.images.length.runtimeType}");
        return Container(
          color: widget.noImageBackgroundColor,
          width: widget.widthSize == 0
              ? MediaQuery.of(context).size.width -
                  widget.margin.left -
                  widget.margin.right
              : widget.widthSize,
          child: Center(
            child: Text(
              widget.noImageText,
              style: widget.noImageTextStyle,
            ),
          ),
        );
      case 1:
        return Container(
          margin: EdgeInsets.all(2),
          padding: EdgeInsets.all(0.15),
          decoration: BoxDecoration(
              color: Colors.black38,
              borderRadius: BorderRadius.all(Radius.circular(10))),
          child: ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            child: Stack(
              children: [
                ShowImage(
                  image: widget.images[0],
                  callBack: (image) => widget.onClick!(image, widget.images),
                  layout: ImageLayout.full,
                  margin: widget.margin,
                  noImageBackgroundColor: widget.noImageBackgroundColor,
                  noImageText: '',
                  width: widget.widthSize,
                ),
                Visibility(
                  visible: widget.images[0].isVideo == true ? true : false,
                  child: Center(
                    child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 0),
                        child: CircleAvatar(
                          backgroundColor: Colors.white54,
                          child: Icon(
                            Icons.play_arrow_sharp,
                            size: 30,
                            color: Colors.black,
                          ),
                        )),
                  ),
                ),
              ],
            ),
          ),
        );
      case 2:
        return Row(children: [
          Expanded(
            child: Container(
              margin: EdgeInsets.all(2),
              padding: EdgeInsets.all(0.15),
              decoration: BoxDecoration(
                  color: Colors.black38,
                  borderRadius: BorderRadius.all(Radius.circular(10))),
              child: ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                child: Stack(
                  children: [
                    ShowImage(
                      image: widget.images[0],
                      callBack: (image) =>
                          widget.onClick!(image, widget.images),
                      layout: ImageLayout.half,
                      margin: widget.margin,
                      noImageBackgroundColor: widget.noImageBackgroundColor,
                      noImageText: '',
                      width: widget.widthSize,
                    ),
                    Visibility(
                      visible: widget.images[0].isVideo == true ? true : false,
                      child: Center(
                        child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 0),
                            child: CircleAvatar(
                              backgroundColor: Colors.white54,
                              child: Icon(
                                Icons.play_arrow_sharp,
                                size: 30,
                                color: Colors.black,
                              ),
                            )),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.all(2),
              padding: EdgeInsets.all(0.15),
              decoration: BoxDecoration(
                  color: Colors.black38,
                  borderRadius: BorderRadius.all(Radius.circular(10))),
              child: ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                child: Stack(
                  children: [
                    ShowImage(
                      image: widget.images[1],
                      callBack: (image) =>
                          widget.onClick!(image, widget.images),
                      layout: ImageLayout.half,
                      margin: widget.margin,
                      noImageBackgroundColor: widget.noImageBackgroundColor,
                      noImageText: '',
                      width: widget.widthSize,
                    ),
                    Visibility(
                      visible: widget.images[1].isVideo == true ? true : false,
                      child: Center(
                        child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 0),
                            child: CircleAvatar(
                              backgroundColor: Colors.white54,
                              child: Icon(
                                Icons.play_arrow_sharp,
                                size: 30,
                                color: Colors.black,
                              ),
                            )),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ]);

      case 3:
        return Row(children: [
          Container(
            margin: EdgeInsets.all(2),
            padding: EdgeInsets.all(0.15),
            decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.all(Radius.circular(10))),
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  ShowImage(
                    image: widget.images[0],
                    callBack: (image) => widget.onClick!(image, widget.images),
                    layout: ImageLayout.half,
                    margin: widget.margin,
                    noImageBackgroundColor: widget.noImageBackgroundColor,
                    noImageText: '',
                    width: widget.widthSize,
                  ),
                  Visibility(
                    visible: widget.images[0].isVideo == true ? true : false,
                    child: Center(
                      child: CircleAvatar(
                        backgroundColor: Colors.white54,
                        child: Icon(
                          Icons.play_arrow_sharp,
                          size: 30,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        children: [
                          ShowImage(
                            image: widget.images[1],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[1].isVideo == true ? true : false,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 0),
                                child: CircleAvatar(
                                  backgroundColor: Colors.white54,
                                  child: Icon(
                                    Icons.play_arrow_sharp,
                                    size: 30,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(3),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        children: [
                          ShowImage(
                            image: widget.images[2],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[2].isVideo == true ? true : false,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 0),
                                child: CircleAvatar(
                                  backgroundColor: Colors.white54,
                                  child: Icon(
                                    Icons.play_arrow_sharp,
                                    size: 30,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ]);

      case 4:
        return Row(children: [
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        children: [
                          ShowImage(
                            image: widget.images[0],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[0].isVideo == true ? true : false,
                            child: Center(
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 0),
                                  child: CircleAvatar(
                                    backgroundColor: Colors.white54,
                                    child: Icon(
                                      Icons.play_arrow_sharp,
                                      size: 30,
                                      color: Colors.black,
                                    ),
                                  )),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        children: [
                          ShowImage(
                            image: widget.images[1],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[1].isVideo == true ? true : false,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 0),
                                child: CircleAvatar(
                                  backgroundColor: Colors.white54,
                                  child: Icon(
                                    Icons.play_arrow_sharp,
                                    size: 30,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        children: [
                          ShowImage(
                            image: widget.images[2],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[2].isVideo == true ? true : false,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 0),
                                child: CircleAvatar(
                                  backgroundColor: Colors.white54,
                                  child: Icon(
                                    Icons.play_arrow_sharp,
                                    size: 30,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(3),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        children: [
                          ShowImage(
                            image: widget.images[3],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[3].isVideo == true ? true : false,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 0),
                                child: CircleAvatar(
                                  backgroundColor: Colors.white54,
                                  child: Icon(
                                    Icons.play_arrow_sharp,
                                    size: 30,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ]);
      case 5:
        return Row(children: [
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          ShowImage(
                            image: widget.images[0],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[0].isVideo == true ? true : false,
                            child: Center(
                              child: CircleAvatar(
                                backgroundColor: Colors.white54,
                                child: Icon(
                                  Icons.play_arrow_sharp,
                                  size: 30,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        children: [
                          ShowImage(
                            image: widget.images[1],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[1].isVideo == true ? true : false,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 0),
                                child: CircleAvatar(
                                  backgroundColor: Colors.white54,
                                  child: Icon(
                                    Icons.play_arrow_sharp,
                                    size: 30,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        children: [
                          ShowImage(
                            image: widget.images[2],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[2].isVideo == true ? true : false,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 0),
                                child: CircleAvatar(
                                  backgroundColor: Colors.white54,
                                  child: Icon(
                                    Icons.play_arrow_sharp,
                                    size: 30,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        children: [
                          ShowImage(
                            image: widget.images[3],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[3].isVideo == true ? true : false,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 0),
                                child: CircleAvatar(
                                  backgroundColor: Colors.white54,
                                  child: Icon(
                                    Icons.play_arrow_sharp,
                                    size: 30,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        children: [
                          ShowImage(
                            image: widget.images[4],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[4].isVideo == true ? true : false,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 0),
                                child: CircleAvatar(
                                  backgroundColor: Colors.white54,
                                  child: Icon(
                                    Icons.play_arrow_sharp,
                                    size: 30,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ]);
      case 6:
        return Row(children: [
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        children: [
                          ShowImage(
                            image: widget.images[0],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[0].isVideo == true ? true : false,
                            child: Center(
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 0),
                                  child: CircleAvatar(
                                    backgroundColor: Colors.white54,
                                    child: Icon(
                                      Icons.play_arrow_sharp,
                                      size: 30,
                                      color: Colors.black,
                                    ),
                                  )),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        children: [
                          ShowImage(
                            image: widget.images[1],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[1].isVideo == true ? true : false,
                            child: Center(
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 0),
                                  child: CircleAvatar(
                                    backgroundColor: Colors.white54,
                                    child: Icon(
                                      Icons.play_arrow_sharp,
                                      size: 30,
                                      color: Colors.black,
                                    ),
                                  )),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        children: [
                          ShowImage(
                            image: widget.images[2],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[2].isVideo == true ? true : false,
                            child: Center(
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 0),
                                  child: CircleAvatar(
                                    backgroundColor: Colors.white54,
                                    child: Icon(
                                      Icons.play_arrow_sharp,
                                      size: 30,
                                      color: Colors.black,
                                    ),
                                  )),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        children: [
                          ShowImage(
                            image: widget.images[3],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[3].isVideo == true ? true : false,
                            child: Center(
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 0),
                                  child: CircleAvatar(
                                    backgroundColor: Colors.white54,
                                    child: Icon(
                                      Icons.play_arrow_sharp,
                                      size: 30,
                                      color: Colors.black,
                                    ),
                                  )),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        children: [
                          ShowImage(
                            image: widget.images[4],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[4].isVideo == true ? true : false,
                            child: Center(
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 0),
                                  child: CircleAvatar(
                                    backgroundColor: Colors.white54,
                                    child: Icon(
                                      Icons.play_arrow_sharp,
                                      size: 30,
                                      color: Colors.black,
                                    ),
                                  )),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ]);

      // case 6:
      //   return Row(children: [
      //     Expanded(
      //       child: Column(
      //         children: [
      //           Expanded(
      //             child: Container(
      //               margin: EdgeInsets.all(2),
      //               padding: EdgeInsets.all(0.15),
      //               decoration: BoxDecoration(
      //                   color: Colors.black38,
      //                   borderRadius: BorderRadius.all(Radius.circular(10))),
      //               child: ClipRRect(
      //                 borderRadius: BorderRadius.all(Radius.circular(10)),
      //                 child: Stack(
      //                   children: [
      //                     ShowImage(
      //                       image: widget.images[0],
      //                       callBack: (image) =>
      //                           widget.onClick!(image, widget.images),
      //                       layout: ImageLayout.half,
      //                       margin: widget.margin,
      //                       noImageBackgroundColor:
      //                           widget.noImageBackgroundColor,
      //                       noImageText: '',
      //                       width: widget.widthSize,
      //                     ),
      //                     Visibility(
      //                       visible:
      //                           widget.images[0].isVideo == true ? true : false,
      //                       child: Center(
      //                         child: Padding(
      //                             padding: const EdgeInsets.symmetric(
      //                                 horizontal: 15, vertical: 0),
      //                             child: Icon(
      //                               Icons.play_circle_outline_outlined,
      //                               size: 30,
      //                               color: Colors.black,
      //                             )),
      //                       ),
      //                     ),
      //                   ],
      //                 ),
      //               ),
      //             ),
      //           ),
      //           Expanded(
      //             child: Container(
      //               margin: EdgeInsets.all(2),
      //               padding: EdgeInsets.all(0.15),
      //               decoration: BoxDecoration(
      //                   color: Colors.black38,
      //                   borderRadius: BorderRadius.all(Radius.circular(10))),
      //               child: ClipRRect(
      //                 borderRadius: BorderRadius.all(Radius.circular(10)),
      //                 child: Stack(
      //                   children: [
      //                     ShowImage(
      //                       image: widget.images[1],
      //                       callBack: (image) =>
      //                           widget.onClick!(image, widget.images),
      //                       layout: ImageLayout.half,
      //                       margin: widget.margin,
      //                       noImageBackgroundColor:
      //                           widget.noImageBackgroundColor,
      //                       noImageText: '',
      //                       width: widget.widthSize,
      //                     ),
      //                     Visibility(
      //                       visible:
      //                           widget.images[1].isVideo == true ? true : false,
      //                       child: Center(
      //                         child: Padding(
      //                             padding: const EdgeInsets.symmetric(
      //                                 horizontal: 15, vertical: 0),
      //                             child: Icon(
      //                               Icons.play_circle_outline_outlined,
      //                               size: 30,
      //                               color: Colors.black,
      //                             )),
      //                       ),
      //                     ),
      //                   ],
      //                 ),
      //               ),
      //             ),
      //           ),
      //           Expanded(
      //             child: Container(
      //               margin: EdgeInsets.all(2),
      //               padding: EdgeInsets.all(0.15),
      //               decoration: BoxDecoration(
      //                   color: Colors.black38,
      //                   borderRadius: BorderRadius.all(Radius.circular(10))),
      //               child: ClipRRect(
      //                 borderRadius: BorderRadius.all(Radius.circular(10)),
      //                 child: Stack(
      //                   children: [
      //                     ShowImage(
      //                       image: widget.images[2],
      //                       callBack: (image) =>
      //                           widget.onClick!(image, widget.images),
      //                       layout: ImageLayout.half,
      //                       margin: widget.margin,
      //                       noImageBackgroundColor:
      //                           widget.noImageBackgroundColor,
      //                       noImageText: '',
      //                       width: widget.widthSize,
      //                     ),
      //                     Visibility(
      //                       visible:
      //                           widget.images[2].isVideo == true ? true : false,
      //                       child: Center(
      //                         child: Padding(
      //                             padding: const EdgeInsets.symmetric(
      //                                 horizontal: 15, vertical: 0),
      //                             child: Icon(
      //                               Icons.play_circle_outline_outlined,
      //                               size: 30,
      //                               color: Colors.black,
      //                             )),
      //                       ),
      //                     ),
      //                   ],
      //                 ),
      //               ),
      //             ),
      //           ),
      //         ],
      //       ),
      //     ),
      //     Expanded(
      //       child: Column(
      //         children: [
      //           Expanded(
      //             child: Container(
      //               margin: EdgeInsets.all(2),
      //               padding: EdgeInsets.all(0.15),
      //               decoration: BoxDecoration(
      //                   color: Colors.black38,
      //                   borderRadius: BorderRadius.all(Radius.circular(10))),
      //               child: ClipRRect(
      //                 borderRadius: BorderRadius.all(Radius.circular(10)),
      //                 child: Stack(
      //                   children: [
      //                     ShowImage(
      //                       image: widget.images[3],
      //                       callBack: (image) =>
      //                           widget.onClick!(image, widget.images),
      //                       layout: ImageLayout.half,
      //                       margin: widget.margin,
      //                       noImageBackgroundColor:
      //                           widget.noImageBackgroundColor,
      //                       noImageText: '',
      //                       width: widget.widthSize,
      //                     ),
      //                     Visibility(
      //                       visible:
      //                           widget.images[3].isVideo == true ? true : false,
      //                       child: Center(
      //                         child: Padding(
      //                             padding: const EdgeInsets.symmetric(
      //                                 horizontal: 15, vertical: 0),
      //                             child: Icon(
      //                               Icons.play_circle_outline_outlined,
      //                               size: 30,
      //                               color: Colors.black,
      //                             )),
      //                       ),
      //                     ),
      //                   ],
      //                 ),
      //               ),
      //             ),
      //           ),
      //           Expanded(
      //             child: Container(
      //               margin: EdgeInsets.all(2),
      //               padding: EdgeInsets.all(0.15),
      //               decoration: BoxDecoration(
      //                   color: Colors.black38,
      //                   borderRadius: BorderRadius.all(Radius.circular(10))),
      //               child: ClipRRect(
      //                 borderRadius: BorderRadius.all(Radius.circular(10)),
      //                 child: Stack(
      //                   children: [
      //                     ShowImage(
      //                       image: widget.images[4],
      //                       callBack: (image) =>
      //                           widget.onClick!(image, widget.images),
      //                       layout: ImageLayout.half,
      //                       margin: widget.margin,
      //                       noImageBackgroundColor:
      //                           widget.noImageBackgroundColor,
      //                       noImageText: '',
      //                       width: widget.widthSize,
      //                     ),
      //                     Visibility(
      //                       visible:
      //                           widget.images[4].isVideo == true ? true : false,
      //                       child: Center(
      //                         child: Padding(
      //                             padding: const EdgeInsets.symmetric(
      //                                 horizontal: 15, vertical: 0),
      //                             child: Icon(
      //                               Icons.play_circle_outline_outlined,
      //                               size: 30,
      //                               color: Colors.black,
      //                             )),
      //                       ),
      //                     ),
      //                   ],
      //                 ),
      //               ),
      //             ),
      //           ),
      //           Expanded(
      //             child: Container(
      //               margin: EdgeInsets.all(2),
      //               padding: EdgeInsets.all(0.15),
      //               decoration: BoxDecoration(
      //                   color: Colors.black38,
      //                   borderRadius: BorderRadius.all(Radius.circular(10))),
      //               child: ClipRRect(
      //                 borderRadius: BorderRadius.all(Radius.circular(10)),
      //                 child: Stack(
      //                   children: [
      //                     ShowImage(
      //                       image: widget.images[5],
      //                       callBack: (image) =>
      //                           widget.onClick!(image, widget.images),
      //                       layout: ImageLayout.half,
      //                       margin: widget.margin,
      //                       noImageBackgroundColor:
      //                           widget.noImageBackgroundColor,
      //                       noImageText: '',
      //                       width: widget.widthSize,
      //                     ),
      //                     Visibility(
      //                       visible:
      //                           widget.images[5].isVideo == true ? true : false,
      //                       child: Center(
      //                         child: Padding(
      //                             padding: const EdgeInsets.symmetric(
      //                                 horizontal: 15, vertical: 0),
      //                             child: Icon(
      //                               Icons.play_circle_outline_outlined,
      //                               size: 30,
      //                               color: Colors.black,
      //                             )),
      //                       ),
      //                     ),
      //                   ],
      //                 ),
      //               ),
      //             ),
      //           ),
      //         ],
      //       ),
      //     ),
      //   ]);

      case 7:
        return Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(0.15),
                    decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Stack(
                        children: [
                          ShowImage(
                            image: widget.images[0],
                            callBack: (image) =>
                                widget.onClick!(image, widget.images),
                            layout: ImageLayout.half,
                            margin: widget.margin,
                            noImageBackgroundColor:
                                widget.noImageBackgroundColor,
                            noImageText: '',
                            width: widget.widthSize,
                          ),
                          Visibility(
                            visible:
                                widget.images[0].isVideo == true ? true : false,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 0),
                                child: CircleAvatar(
                                  backgroundColor: Colors.white54,
                                  child: Icon(
                                    Icons.play_arrow_sharp,
                                    size: 30,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.all(2),
                          padding: EdgeInsets.all(0.15),
                          decoration: BoxDecoration(
                              color: Colors.black38,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10))),
                          child: ClipRRect(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            child: Stack(
                              children: [
                                ShowImage(
                                  image: widget.images[1],
                                  callBack: (image) =>
                                      widget.onClick!(image, widget.images),
                                  layout: ImageLayout.half,
                                  margin: widget.margin,
                                  noImageBackgroundColor:
                                      widget.noImageBackgroundColor,
                                  noImageText: '',
                                  width: widget.widthSize,
                                ),
                                Visibility(
                                  visible: widget.images[1].isVideo == true
                                      ? true
                                      : false,
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15, vertical: 0),
                                      child: CircleAvatar(
                                        backgroundColor: Colors.white54,
                                        child: Icon(
                                          Icons.play_arrow_sharp,
                                          size: 30,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 2,
                      ),
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.all(2),
                          padding: EdgeInsets.all(0.15),
                          decoration: BoxDecoration(
                              color: Colors.black38,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10))),
                          child: ClipRRect(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            child: Stack(
                              children: [
                                ShowImage(
                                  image: widget.images[2],
                                  callBack: (image) =>
                                      widget.onClick!(image, widget.images),
                                  layout: ImageLayout.half,
                                  margin: widget.margin,
                                  noImageBackgroundColor:
                                      widget.noImageBackgroundColor,
                                  noImageText: '',
                                  width: widget.widthSize,
                                ),
                                Visibility(
                                  visible: widget.images[2].isVideo == true
                                      ? true
                                      : false,
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15, vertical: 0),
                                      child: CircleAvatar(
                                        backgroundColor: Colors.white54,
                                        child: Icon(
                                          Icons.play_arrow_sharp,
                                          size: 30,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.all(2),
                          padding: EdgeInsets.all(0.15),
                          decoration: BoxDecoration(
                              color: Colors.black38,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10))),
                          child: ClipRRect(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            child: Stack(
                              children: [
                                ShowImage(
                                  image: widget.images[3],
                                  callBack: (image) =>
                                      widget.onClick!(image, widget.images),
                                  layout: ImageLayout.half,
                                  margin: widget.margin,
                                  noImageBackgroundColor:
                                      widget.noImageBackgroundColor,
                                  noImageText: '',
                                  width: widget.widthSize,
                                ),
                                Visibility(
                                  visible: widget.images[3].isVideo == true
                                      ? true
                                      : false,
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15, vertical: 0),
                                      child: CircleAvatar(
                                        backgroundColor: Colors.white54,
                                        child: Icon(
                                          Icons.play_arrow_sharp,
                                          size: 30,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.all(2),
                          padding: EdgeInsets.all(0.15),
                          decoration: BoxDecoration(
                              color: Colors.black38,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10))),
                          child: ClipRRect(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            child: Stack(
                              children: [
                                ShowImage(
                                  image: widget.images[4],
                                  callBack: (image) =>
                                      widget.onClick!(image, widget.images),
                                  layout: ImageLayout.half,
                                  margin: widget.margin,
                                  noImageBackgroundColor:
                                      widget.noImageBackgroundColor,
                                  noImageText: '',
                                  width: widget.widthSize,
                                ),
                                Visibility(
                                  visible: widget.images[4].isVideo == true
                                      ? true
                                      : false,
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15, vertical: 0),
                                      child: CircleAvatar(
                                        backgroundColor: Colors.white54,
                                        child: Icon(
                                          Icons.play_arrow_sharp,
                                          size: 30,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ].expandEqually().toList(),
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.all(2),
                      padding: EdgeInsets.all(0.15),
                      decoration: BoxDecoration(
                          color: Colors.black38,
                          borderRadius: BorderRadius.all(Radius.circular(10))),
                      child: ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            ShowImage(
                              image: widget.images[5],
                              callBack: (image) =>
                                  widget.onClick!(image, widget.images),
                              layout: ImageLayout.half,
                              margin: widget.margin,
                              noImageBackgroundColor:
                                  widget.noImageBackgroundColor,
                              noImageText: '',
                              width: widget.widthSize,
                            ),
                            Visibility(
                              visible: widget.images[5].isVideo == true
                                  ? true
                                  : false,
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 0),
                                  child: CircleAvatar(
                                    backgroundColor: Colors.white54,
                                    child: Icon(
                                      Icons.play_arrow_sharp,
                                      size: 30,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.all(2),
                      padding: EdgeInsets.all(0.15),
                      decoration: BoxDecoration(
                          color: Colors.black38,
                          borderRadius: BorderRadius.all(Radius.circular(10))),
                      child: ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            ShowImage(
                              image: widget.images[6],
                              callBack: (image) =>
                                  widget.onClick!(image, widget.images),
                              layout: ImageLayout.half,
                              margin: widget.margin,
                              noImageBackgroundColor:
                                  widget.noImageBackgroundColor,
                              noImageText: '',
                              width: widget.widthSize,
                            ), //widget.images[6].isVideo
                            Visibility(
                              visible: widget.images[6].isVideo == true
                                  ? true
                                  : false,
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 0),
                                  child: CircleAvatar(
                                    backgroundColor: Colors.white54,
                                    child: Icon(
                                      Icons.play_arrow_sharp,
                                      size: 30,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Visibility(
                              visible:
                                  int.parse(widget.showMore.toString()) > 7,
                              child: Positioned(
                                  right: 10,
                                  bottom: 0,
                                  child: Card(
                                    color: Colors.black12,
                                    child: Center(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 0),
                                        child: Text(
                                          // widget.images[6].isVideo.toString(),
                                          widget.showMore.toString(),
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 20),
                                        ),
                                      ),
                                    ),
                                  )),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      default:
        return Text('');
    }
  }
}
