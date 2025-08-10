import 'package:flutter/material.dart';
import 'custom_drawer.dart';
import 'gallery_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late TabController _tabController;

  // ✅ Easily change colors here
  Color appBarTextColor = const Color.fromARGB(255, 126, 116, 116);
  Color descriptionTextColor = const Color.fromARGB(255, 165, 143, 143);
  Color tabButtonColor = const Color.fromARGB(255, 145, 44, 240); // ✅ Tab button (indicator) color

  final List<Map<String, Object>> categories = [
    {
      'name': 'Chair',
      'images': [
        {'path': 'assets/images/chair/chair1.jpg', 'desc': 'Modern Chair'},
        {'path': 'assets/images/chair/chair2.jpg', 'desc': 'Classic Chair'},
        {'path': 'assets/images/chair/chair3.jpg', 'desc': 'Stylish Chair'},
        {'path': 'assets/images/chair/chair4.jpg', 'desc': 'Wooden Chair'},
      ],
    },
    {
      'name': 'Table',
      'images': [
        {'path': 'assets/images/table/table1.jpg', 'desc': 'Dining Table'},
        {'path': 'assets/images/table/table2.jpg', 'desc': 'Office Table'},
        {'path': 'assets/images/table/table3.jpg', 'desc': 'Glass Table'},
        {'path': 'assets/images/table/table4.jpg', 'desc': 'Wooden Table'},
      ],
    },
    {
      'name': 'Sofa',
      'images': [
        {'path': 'assets/images/sofa/sofa1.jpg', 'desc': 'Luxury Sofa'},
        {'path': 'assets/images/sofa/sofa2.jpg', 'desc': '3-Seater Sofa'},
        {'path': 'assets/images/sofa/sofa3.jpg', 'desc': 'Minimalist Sofa'},
        {'path': 'assets/images/sofa/sofa4.jpg', 'desc': 'Leather Sofa'},
      ],
    },
    {
      'name': 'Bed',
      'images': [
        {'path': 'assets/images/bed/bed1.jpg', 'desc': 'King Size Bed'},
        {'path': 'assets/images/bed/bed2.jpg', 'desc': 'Queen Size Bed'},
        {'path': 'assets/images/bed/bed3.jpg', 'desc': 'Modern Bed'},
        {'path': 'assets/images/bed/bed4.jpg', 'desc': 'Wooden Bed'},
      ],
    },
    {
      'name': 'Decoration',
      'images': [
        {'path': 'assets/images/decoration/decoration1.jpg', 'desc': 'Wall Art'},
        {'path': 'assets/images/decoration/decoration2.jpg', 'desc': 'Vases'},
        {'path': 'assets/images/decoration/decoration3.jpg', 'desc': 'Figurines'},
        {'path': 'assets/images/decoration/decoration4.jpg', 'desc': 'Plants'},
      ],
    },
    {
      'name': 'Dining Table',
      'images': [
        {'path': 'assets/images/dining/dining1.jpg', 'desc': '6-Seater Dining'},
        {'path': 'assets/images/dining/dining2.jpg', 'desc': 'Marble Dining'},
        {'path': 'assets/images/dining/dining3.jpg', 'desc': 'Wooden Dining'},
        {'path': 'assets/images/dining/dining4.jpg', 'desc': 'Round Dining'},
      ],
    },
  ];

  int selectedIndex = 0;
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: categories.length, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {
          selectedIndex = _tabController.index;
          searchQuery = '';
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      backgroundColor: const Color.fromARGB(255, 226, 217, 217),
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              backgroundColor: const Color.fromARGB(255, 119, 94, 94),
              leading: IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () => _scaffoldKey.currentState!.openDrawer(),
              ),
              title: Text(
                'Furniture Home',
                style: TextStyle(
                  color: appBarTextColor, // ✅ AppBar text color
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              centerTitle: true,
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                style: const TextStyle(
                  color: Color.fromARGB(255, 50, 50, 50),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search furniture...',
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Colors.deepPurple,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 100,
              child: TabBar(
                controller: _tabController,
                isScrollable: true,
                indicator: BoxDecoration(
                  color: tabButtonColor, // ✅ Tab button color
                  borderRadius: BorderRadius.circular(30),
                ),
                labelColor: Colors.white,
                unselectedLabelColor: const Color.fromARGB(179, 8, 8, 8),
                tabs: categories.map((category) {
                  final images =
                      category['images'] as List<Map<String, String>>;
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundImage: AssetImage(images[0]['path']!),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        category['name'] as String,
                        style: const TextStyle(fontSize: 12),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: categories.map((category) {
                  final images =
                      category['images'] as List<Map<String, String>>;
                  final filteredImages = images.where((item) {
                    return searchQuery.isEmpty ||
                        item['desc']!
                            .toLowerCase()
                            .contains(searchQuery.toLowerCase());
                  }).toList();

                  return Padding(
                    padding: const EdgeInsets.all(12),
                    child: GridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.8,
                      children: filteredImages.map((item) {
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => GalleryScreen(
                                  category: category['name'] as String,
                                ),
                              ),
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: const [
                                BoxShadow(
                                    color: Colors.black12, blurRadius: 4),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(12),
                                    ),
                                    child: Image.asset(
                                      item['path']!,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) =>
                                          const Icon(Icons.broken_image),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Text(
                                    item['desc']!,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: descriptionTextColor, // ✅ Description text color
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
