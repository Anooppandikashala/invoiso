import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';

/// Image stored as base64 text. Decoded only when [data] changes — decoding
/// in build made a new image in memory on every rebuild (Issues.md #157).
class Base64Image extends StatefulWidget {
  final String data;
  final double? width;
  final double? height;
  final BoxFit? fit;
  const Base64Image(this.data, {super.key, this.width, this.height, this.fit});

  @override
  State<Base64Image> createState() => _Base64ImageState();
}

class _Base64ImageState extends State<Base64Image> {
  late Uint8List _bytes = base64Decode(widget.data);

  @override
  void didUpdateWidget(Base64Image old) {
    super.didUpdateWidget(old);
    if (old.data != widget.data) _bytes = base64Decode(widget.data);
  }

  @override
  Widget build(BuildContext context) => Image.memory(
        _bytes,
        width: widget.width,
        height: widget.height,
        fit: widget.fit,
        gaplessPlayback: true,
        cacheHeight:
            ((widget.height ?? 240) * MediaQuery.devicePixelRatioOf(context)).round(),
      );
}
