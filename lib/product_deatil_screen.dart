import 'package:flutter/material.dart';
import 'package:task8/cart_screen.dart';
import 'dart:math';

class ProductDetailScreen extends StatefulWidget {
  final String imageUrl;
  final String title;
  final String price;
  final double rating;
  final String description;
  final List<String> categories;
  final List<String> tags;

  const ProductDetailScreen({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.price,
    required this.rating,
    required this.description,
    required this.categories,
    required this.tags,
  }) : super(key: key);

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  bool isFavorited = false;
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
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: const BackButton(color: Colors.deepPurple),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          const Icon(Icons.shopping_bag_outlined, color: Colors.deepPurple),
          const SizedBox(width: 16),
          IconButton(
            icon: Icon(
              isFavorited ? Icons.favorite : Icons.favorite_border,
              color: isFavorited ? Colors.red : Colors.deepPurple,
            ),
            onPressed: () {
              setState(() {
                isFavorited = !isFavorited;
              });
            },
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Image with mobile-like zoom and drag
            SizedBox(
              height: 300,
              child: ClipRect(
                child: InteractiveViewer(
                  panEnabled: true,
                  scaleEnabled: true,
                  minScale: 1.0,
                  maxScale: 5.0,
                  child: Transform.rotate(
                    angle: _rotation,
                    child: Image.network(widget.imageUrl),
                  ),
                ),
              ),
            ),

            // ✅ Rotation buttons
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: _rotateLeft,
                  icon: const Icon(Icons.rotate_left, color: Colors.deepPurple),
                ),
                IconButton(
                  onPressed: _rotateRight,
                  icon: const Icon(Icons.rotate_right, color: Colors.deepPurple),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ✅ Title and Price
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(widget.title,
                    style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black)),
                Text(widget.price,
                    style: const TextStyle(
                        fontSize: 20, color: Colors.pinkAccent)),
              ],
            ),

            // ✅ Rating
            const SizedBox(height: 8),
            Row(
              children: List.generate(
                5,
                (index) => Icon(
                  index < widget.rating.round()
                      ? Icons.star
                      : Icons.star_border,
                  color: Colors.orange,
                  size: 20,
                ),
              ),
            ),

            // ✅ Description
            const SizedBox(height: 16),
            Text(widget.description,
                style: const TextStyle(fontSize: 16, color: Colors.black87)),

            // ✅ Categories & Tags
            const SizedBox(height: 16),
            Text('Categories: ${widget.categories.join(", ")}',
                style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 4),
            Text('Tags: ${widget.tags.join(", ")}',
                style: const TextStyle(color: Colors.black54)),

            // ✅ Add to Cart button
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Add To Cart',
                    style: TextStyle(fontSize: 16, color: Colors.white)),
              ),
            )
          ],
        ),
      ),
    );
  }
}
