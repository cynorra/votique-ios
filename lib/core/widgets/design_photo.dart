import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Shows a design's base64 photo, decoding each one only once.
class DesignPhoto extends StatelessWidget {
  final String image;
  final BoxFit fit;
  final double? width;
  final double? height;

  const DesignPhoto(this.image,
      {super.key, this.fit = BoxFit.cover, this.width, this.height});

  static final _cache = <String, Uint8List>{};

  static Uint8List? bytesOf(String image) {
    if (image.isEmpty) return null;
    final cached = _cache[image];
    if (cached != null) return cached;
    try {
      if (_cache.length >= 40) _cache.remove(_cache.keys.first);
      return _cache[image] = base64Decode(image);
    } on FormatException {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bytes = bytesOf(image);
    final fallback = Container(
      width: width,
      height: height,
      color: const Color(0xFF131722),
      child: const Center(
        child: Icon(Icons.checkroom_rounded, color: AppColors.textMuted, size: 48),
      ),
    );
    if (bytes == null) return fallback;
    return Image.memory(bytes,
        fit: fit,
        width: width,
        height: height,
        gaplessPlayback: true,
        errorBuilder: (_, _, _) => fallback);
  }
}
