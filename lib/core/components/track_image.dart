import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class TrackImage extends StatelessWidget {
  final String image;
  final BoxFit fit;
  final double? height;
  final double? width;

  const TrackImage({
    super.key,
    required this.image,
    this.fit = BoxFit.cover,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    if (image.startsWith('http')) {
      return CachedNetworkImage(
        imageUrl: image,
        fit: fit,
        height: height,
        width: width,
        placeholder: (_, __) => _placeholder(),
        errorWidget: (_, __, ___) => _placeholder(),
      );
    } else if (image.isEmpty) {
      return _placeholder();
    }
    return Image.asset(image, fit: fit, height: height, width: width);
  }

  Widget _placeholder() => Container(
    height: height,
    width: width,
    color: Colors.grey.shade300,
    child: const Icon(Icons.music_note, color: Colors.grey),
  );
}
