import 'package:flutter/material.dart';

Widget recipeImage(
  String image, {
  double? width,
  double? height,
  BoxFit fit = BoxFit.cover,
}) {
  if (image.startsWith("http")) {
    return Image.network(
      image,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
    );
  }

  return Image.asset(image, width: width, height: height, fit: fit);
}
