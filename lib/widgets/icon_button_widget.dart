import 'package:flutter/material.dart';

class ImageIconWidget extends StatelessWidget {
  final String img;
  final double? height;
  final double? width;

  const ImageIconWidget({
    super.key,
    required this.img,
    this.height = 24,
    this.width = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(img, height: height, width: width);
  }
}
