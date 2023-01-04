import 'image_source.dart';

class Img {
  // image object : contains the image path/URL & the source
  const Img({
    required this.image,
    this.source = ImageSource.network,
    this.isVideo,
  });
  // the link or the path of the image
  final String image;
  final bool? isVideo;
  // source could be either network, assets, memory
  final ImageSource source;
}
