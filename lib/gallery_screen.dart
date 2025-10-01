import 'package:flutter/material.dart';
import 'product_deatil_screen.dart';
import 'custom_drawer.dart';

class GalleryScreen extends StatelessWidget {
  final String category;

  const GalleryScreen({Key? key, required this.category}) : super(key: key);

  List<Map<String, String>> generateImages(String category) {
    final cleaned = category.toLowerCase().replaceAll(" ", "");

    final folderMap = {
      'diningtable': 'dining',
      'chair': 'chair',
    };

    final prefixMap = {
      'bed': 'bed',
      'chair': 'chair',
      'table': 'table',
      'sofa': 'sofa',
      'decoration': 'decoration',
      'diningtable': 'dining',
    };

    final folder = folderMap[cleaned] ?? cleaned;
    final filePrefix = prefixMap[cleaned] ?? folder;

    // ✅ Define prices for each category
    final pricesByCategory = {
      'chair': [
        '\$120.00',
        '\$130.00',
        '\$140.00',
        '\$150.00',
        '\$160.00',
        '\$170.00',
        '\$180.00',
        '\$190.00',
        '\$200.00',
        '\$210.00',
      ],
      'sofa': [
        '\$220.00',
        '\$230.00',
        '\$240.00',
        '\$250.00',
        '\$260.00',
      ],
      'bed': [
        '\$300.00',
        '\$310.00',
        '\$320.00',
      ],
      'table': [
        '\$90.00',
        '\$95.00',
        '\$100.00',
      ],
      'decoration': [
        '\$30.00',
        '\$35.00',
        '\$40.00',
      ],
      'diningtable': [
        '\$400.00',
        '\$410.00',
        '\$420.00',
      ],
    };

    final prices = pricesByCategory[cleaned] ?? [];

    return List.generate(40, (index) {
      return {
        'image': 'assets/images/$folder/$filePrefix${index + 1}.jpg',
        'model': 'assets/model/$folder/$filePrefix${index + 1}.glb',
        'price': index < prices.length ? prices[index] : '\$0.00',
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = generateImages(category);

    return Scaffold(
      drawer: const CustomDrawer(),
      appBar: AppBar(
        title: Text('$category Gallery'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final item = items[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailScreen(
                      model: item['model']!,
                      imageUrl: item['image']!,
                      title: category,
                      price: item['price']!,
                      rating: 5.0,
                      description:
                          'This stylish $category is perfect for your space.',
                      categories: [category],
                      tags: ['#${category.toLowerCase()}', '#furniture'],
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 4),
                  ],
                ),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        item['image']!,
                        height: double.infinity,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
                            Icons.broken_image,
                            size: 50,
                            color: Colors.grey),
                      ),
                    ),
                    Positioned(
                      bottom: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          item['price']!,
                          style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const Positioned(
                      top: 8,
                      right: 8,
                      child: Icon(Icons.favorite_border, color: Colors.red),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
