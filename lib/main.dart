import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const CoffeeApp());
}

class CoffeeApp extends StatelessWidget {
  const CoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coffee Shop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0C0F14),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedCategoryIndex = 0;
  int _selectedBottomNavIndex = 0;

  final List<String> categories = [
    'Cappuccino',
    'Espresso',
    'Latte',
    'Flat White',
    'Mocha',
  ];

  final List<Map<String, dynamic>> coffeeItems = [
    {
      'name': 'Cappuccino',
      'subtitle': 'With Oat Milk',
      'price': '4.30',
      'rating': '4.5',
      'image': 'cappuccino1',
    },
    {
      'name': 'Cappuccino',
      'subtitle': 'With Chocolate',
      'price': '3.14',
      'rating': '4.2',
      'image': 'cappuccino2',
    },
    {
      'name': 'Espresso',
      'subtitle': 'Classic Shot',
      'price': '3.50',
      'rating': '4.7',
      'image': 'espresso1',
    },
    {
      'name': 'Latte',
      'subtitle': 'Vanilla Latte',
      'price': '4.10',
      'rating': '4.3',
      'image': 'latte1',
    },
  ];

  final List<Map<String, dynamic>> specialItems = [
    {
      'title': '5 Coffee Beans You Must Try!',
      'subtitle': 'Top Picks',
      'image': 'special1',
    },
    {
      'title': 'Best Brewing Methods',
      'subtitle': 'Expert Tips',
      'image': 'special2',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0C0F14),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                // Top Bar
                _buildTopBar(),
                const SizedBox(height: 28),
                // Title
                _buildTitle(),
                const SizedBox(height: 24),
                // Search Bar
                _buildSearchBar(),
                const SizedBox(height: 24),
                // Category Tabs
                _buildCategoryTabs(),
                const SizedBox(height: 20),
                // Coffee Cards
                _buildCoffeeCards(),
                const SizedBox(height: 28),
                // Special For You
                _buildSpecialSection(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFF1A1D26),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.grid_view_rounded,
            color: Color(0xFF52555A),
            size: 22,
          ),
        ),
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF262B33), Color(0xFF1A1D26)],
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFD17842), width: 2),
              ),
              child: const Icon(
                Icons.person,
                color: Color(0xFFD17842),
                size: 22,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTitle() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Find the best',
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.w600,
            height: 1.2,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'coffee for you',
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.w600,
            height: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFF141921),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),
          const Icon(Icons.search, color: Color(0xFF52555A), size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              style: const TextStyle(color: Colors.white, fontSize: 14),
              decoration: const InputDecoration(
                hintText: 'Find Your Coffee...',
                hintStyle: TextStyle(color: Color(0xFF52555A), fontSize: 14),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return SizedBox(
      height: 36,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          final isSelected = _selectedCategoryIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategoryIndex = index;
              });
            },
            child: Container(
              margin: EdgeInsets.only(
                right: index < categories.length - 1 ? 20 : 0,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    categories[index],
                    style: TextStyle(
                      color: isSelected
                          ? const Color(0xFFD17842)
                          : const Color(0xFF52555A),
                      fontSize: 14,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (isSelected)
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFFD17842),
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCoffeeCards() {
    // Filter items based on selected category
    List<Map<String, dynamic>> filteredItems = coffeeItems;
    if (_selectedCategoryIndex == 0) {
      filteredItems = coffeeItems
          .where((item) => item['name'] == 'Cappuccino')
          .toList();
    } else if (_selectedCategoryIndex == 1) {
      filteredItems = coffeeItems
          .where((item) => item['name'] == 'Espresso')
          .toList();
    } else if (_selectedCategoryIndex == 2) {
      filteredItems = coffeeItems
          .where((item) => item['name'] == 'Latte')
          .toList();
    }

    if (filteredItems.isEmpty) {
      filteredItems = coffeeItems.take(2).toList();
    }

    return SizedBox(
      height: 260,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filteredItems.length,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return _buildCoffeeCard(filteredItems[index], index);
        },
      ),
    );
  }

  Widget _buildCoffeeCard(Map<String, dynamic> item, int index) {
    // Different gradient colors for each card
    final List<List<Color>> cardGradients = [
      [const Color(0xFF262B33), const Color(0xFF1A1D26)],
      [const Color(0xFF262B33), const Color(0xFF1A1D26)],
    ];

    // Different coffee images using icons/containers as placeholders
    final List<List<Color>> coffeeImageGradients = [
      [const Color(0xFF3E2723), const Color(0xFF5D4037)],
      [const Color(0xFF4E342E), const Color(0xFF6D4C41)],
      [const Color(0xFF3E2723), const Color(0xFF5D4037)],
      [const Color(0xFF4E342E), const Color(0xFF795548)],
    ];

    return Container(
      width: 155,
      margin: EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: cardGradients[index % cardGradients.length],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Coffee Image
            Stack(
              children: [
                Container(
                  height: 132,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors:
                          coffeeImageGradients[index %
                              coffeeImageGradients.length],
                    ),
                  ),
                  child: Center(child: _buildCoffeeImage(index)),
                ),
                // Rating badge
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(16),
                        bottomLeft: Radius.circular(16),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star,
                          color: Color(0xFFD17842),
                          size: 13,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          item['rating'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Coffee Name
            Text(
              item['name'],
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            // Subtitle
            Text(
              item['subtitle'],
              style: const TextStyle(color: Color(0xFF52555A), fontSize: 11),
            ),
            const Spacer(),
            // Price and Add Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Text(
                      '\$ ',
                      style: TextStyle(
                        color: Color(0xFFD17842),
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      item['price'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD17842),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 18),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCoffeeImage(int index) {
    // Create different coffee cup visuals
    if (index % 2 == 0) {
      // Cup with saucer style
      return Stack(
        alignment: Alignment.center,
        children: [
          // Saucer
          Positioned(
            bottom: 15,
            child: Container(
              width: 90,
              height: 14,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
            ),
          ),
          // Cup
          Positioned(
            bottom: 20,
            child: Container(
              width: 65,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  topRight: Radius.circular(4),
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const SizedBox(height: 6),
                  // Coffee liquid
                  Container(
                    width: 55,
                    height: 35,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFF8D6E63), Color(0xFFC4A882)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Container(
                        width: 30,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Handle
          Positioned(
            right: 22,
            bottom: 30,
            child: Container(
              width: 18,
              height: 28,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 4),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      );
    } else {
      // Top-down latte art view
      return Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 95,
            height: 95,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.9),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
          ),
          Container(
            width: 82,
            height: 82,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF6D4C41),
                  Color(0xFF8D6E63),
                  Color(0xFF5D4037),
                ],
              ),
            ),
          ),
          // Latte art pattern
          Container(
            width: 40,
            height: 55,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white.withOpacity(0.5),
            ),
          ),
          Positioned(
            top: 20,
            child: Container(
              width: 25,
              height: 25,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.4),
              ),
            ),
          ),
          Positioned(
            bottom: 22,
            child: Container(
              width: 15,
              height: 18,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.white.withOpacity(0.3),
              ),
            ),
          ),
        ],
      );
    }
  }

  Widget _buildSpecialSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Special for you',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        _buildSpecialCard(
          title: '5 Coffee Beans You\nMust Try!',
          subtitle: 'Top Picks',
        ),
        const SizedBox(height: 14),
        _buildSpecialCard(
          title: 'Best Latte Art\nTechniques',
          subtitle: 'Barista Tips',
        ),
      ],
    );
  }

  Widget _buildSpecialCard({required String title, required String subtitle}) {
    return Container(
      height: 140,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFF262B33), Color(0xFF1A1D26)],
        ),
      ),
      child: Row(
        children: [
          // Image section
          Container(
            width: 140,
            height: 140,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                bottomLeft: Radius.circular(20),
              ),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF4E342E), Color(0xFF3E2723)],
              ),
            ),
            child: Stack(
              children: [
                // Coffee beans illustration
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildCoffeeBean(-0.3),
                          const SizedBox(width: 6),
                          _buildCoffeeBean(0.2),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildCoffeeBean(0.1),
                          const SizedBox(width: 6),
                          _buildCoffeeBean(-0.2),
                          const SizedBox(width: 6),
                          _buildCoffeeBean(0.3),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Text section
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCoffeeBean(double rotationAngle) {
    return Transform.rotate(
      angle: rotationAngle,
      child: Container(
        width: 22,
        height: 30,
        decoration: BoxDecoration(
          color: const Color(0xFF6D4C41),
          borderRadius: BorderRadius.circular(11),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 3,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Container(
            width: 2,
            height: 20,
            decoration: BoxDecoration(
              color: const Color(0xFF3E2723),
              borderRadius: BorderRadius.circular(1),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      height: 70,
      decoration: const BoxDecoration(
        color: Color(0xFF0C0F14),
        border: Border(top: BorderSide(color: Color(0xFF1A1D26), width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home_filled, 0),
          _buildNavItem(Icons.shopping_bag_outlined, 1),
          _buildNavItem(Icons.favorite_border, 2),
          _buildNavItem(Icons.notifications_none_rounded, 3),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    final isSelected = _selectedBottomNavIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedBottomNavIndex = index;
        });
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected
                ? const Color(0xFFD17842)
                : const Color(0xFF52555A),
            size: 26,
          ),
          const SizedBox(height: 5),
          if (isSelected)
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Color(0xFFD17842),
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}
