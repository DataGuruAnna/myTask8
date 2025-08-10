import 'package:flutter/material.dart';
import 'package:task8/custom_drawer.dart';

class ReviewsScreen extends StatefulWidget {
  const ReviewsScreen({super.key});

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> {
  final List<Map<String, dynamic>> reviews = [
    {
      "name": "Ayaan Khan",
      "rating": 5,
      "comment": "Amazing AR experience! Helped me find the perfect sofa."
    },
    {
      "name": "Zara Malik",
      "rating": 4,
      "comment": "Great app, but would love more furniture options."
    },
  ];

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _commentController = TextEditingController();
  double _userRating = 3.0;

  void _submitReview() {
    if (_nameController.text.isNotEmpty && _commentController.text.isNotEmpty) {
      setState(() {
        reviews.add({
          "name": _nameController.text,
          "rating": _userRating,
          "comment": _commentController.text,
        });
        _nameController.clear();
        _commentController.clear();
        _userRating = 3.0;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Review submitted")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
         drawer: const CustomDrawer(),
      appBar: AppBar(
        title: const Text("Customer Reviews"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            const Text(
              "Submit your review",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Your Name'),
            ),
            TextField(
              controller: _commentController,
              decoration: const InputDecoration(labelText: 'Your Comment'),
              maxLines: 3,
            ),

            const SizedBox(height: 10),
            Row(
              children: [
                const Text("Rating: "),
                Expanded(
                  child: Slider(
                    value: _userRating,
                    min: 1,
                    max: 5,
                    divisions: 4,
                    label: _userRating.toStringAsFixed(1),
                    onChanged: (value) {
                      setState(() {
                        _userRating = value;
                      });
                    },
                  ),
                ),
              ],
            ),

            ElevatedButton(
              onPressed: _submitReview,
              style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 0, 0, 0)),
              child: const Text("Submit Review",),
              
            ),

            const Divider(height: 30),

            const Text(
              "What customers are saying:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            ...reviews.map((review) {
              return Card(
                child: ListTile(
                  leading: Icon(Icons.person, color: Colors.deepPurple),
                  title: Text(review['name']),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: List.generate(
                          review['rating'],
                          (index) => const Icon(Icons.star, color: Colors.amber, size: 16),
                        ),
                      ),
                      Text(review['comment']),
                    ],
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
