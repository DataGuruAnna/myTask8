import 'package:flutter/material.dart';
import 'dart:math';

class ImageZoomRotateScreen extends StatefulWidget {
  final String imageUrl;

  const ImageZoomRotateScreen({Key? key, required this.imageUrl})
      : super(key: key);

  @override
  State<ImageZoomRotateScreen> createState() => _ImageZoomRotateScreenState();
}

class _ImageZoomRotateScreenState extends State<ImageZoomRotateScreen> {
  double _rotation = 0.0;

  void _rotateLeft() {
    setState(() {
      _rotation -= pi / 2;
    });
  }

  void _rotateRight() {
    setState(() {
      _rotation += pi / 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: BackButton(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.rotate_left, color: Colors.white),
            onPressed: _rotateLeft,
          ),
          IconButton(
            icon: const Icon(Icons.rotate_right, color: Colors.white),
            onPressed: _rotateRight,
          ),
        ],
      ),
      body: Center(
        child: InteractiveViewer(
          panEnabled: true,
          minScale: 0.5,
          maxScale: 5.0,
          child: Transform.rotate(
            angle: _rotation,
            child: Hero(
              tag: widget.imageUrl,
              child: Image.network(widget.imageUrl),
            ),
          ),
        ),
      ),
    );
  }
}
