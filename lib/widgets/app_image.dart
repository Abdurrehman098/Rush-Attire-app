
import 'package:flutter/material.dart';

class AppImage extends StatelessWidget {
  final String imageUrl;
  final BoxFit fit;

  const AppImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
  });

  Widget _errorWidget() {
    return Container(
      color: Colors.grey.shade200,
      child: const Center(
        child: Icon(
          Icons.image_not_supported_outlined,
          size: 35,
          color: Colors.grey,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (imageUrl.trim().isEmpty) {
      return _errorWidget();
    }

    if (imageUrl.startsWith('http://') ||
        imageUrl.startsWith('https://')) {
      return Image.network(
        imageUrl,
        fit: fit,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          debugPrint('Network Image Error: $error');
          return _errorWidget();
        },
      );
    }

    return Image.asset(
      imageUrl,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) {
        debugPrint('Asset Image Error: $error');
        debugPrint('Asset Path: $imageUrl');
        return _errorWidget();
      },
    );
  }
}
