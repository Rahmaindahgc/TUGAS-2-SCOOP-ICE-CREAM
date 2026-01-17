import 'package:flutter/material.dart';
import '../detail/detail_menu_screen.dart';
import '../cart/cart_screen.dart';
import '../profile/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _bottomNav(context),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(context),
              const SizedBox(height: 16),
              _searchBar(),
              const SizedBox(height: 16),
              _promoBanner(),
              const SizedBox(height: 16),
              _categoryMenu(),
              const SizedBox(height: 16),
              _horizontalMenu(context),
              const SizedBox(height: 24),
              _popularMenu(context),
            ],
          ),
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget _header(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.menu),
        const Spacer(),
        const Icon(Icons.location_on, size: 18),
        const SizedBox(width: 4),
        const Text('Karawang, Jawa Barat'),
        const Spacer(),

        // ✅ ICON PROFILE (BISA DIKLIK)
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            );
          },
          child: const CircleAvatar(
            backgroundColor: Color(0xFFBBAECA),
            child: Icon(Icons.person, color: Colors.white),
          ),
        ),
      ],
    );
  }

  // ================= SEARCH =================
  Widget _searchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.pink.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const TextField(
        decoration: InputDecoration(
          icon: Icon(Icons.search),
          hintText: 'Search ice cream',
          border: InputBorder.none,
        ),
      ),
    );
  }

  // ================= PROMO =================
  Widget _promoBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFD6CCE8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'January Ice Cream Special',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Enjoy the best ice cream in town.',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Colors.black26,
                        blurRadius: 2,
                        offset: Offset(0, 1),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12),
                ElevatedButton(
                  onPressed: null,
                  style: ButtonStyle(
                    backgroundColor: MaterialStatePropertyAll(Colors.white),
                  ),
                  child: Text('Buy Now', style: TextStyle(color: Colors.black)),
                ),
              ],
            ),
          ),
          Image.asset('assets/images/icecream_promo.png', height: 100),
        ],
      ),
    );
  }

  // ================= CATEGORY =================
  Widget _categoryMenu() {
    final categories = [
      {'name': 'Sundae', 'image': 'assets/images/sundae_icecream.png'},
      {'name': 'Milkshake', 'image': 'assets/images/milkshake.png'},
      {'name': 'Cone', 'image': 'assets/images/cone.png'},
      {'name': 'Gelato', 'image': 'assets/images/gelato.png'},
    ];

    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final item = categories[index];
          final isActive = index == 0;

          return Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFFD6CCE8) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              children: [
                Image.asset(item['image'] as String, height: 32),
                const SizedBox(height: 6),
                Text(
                  item['name'] as String,
                  style: TextStyle(
                    color: isActive ? Colors.white : Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ================= MENU HORIZONTAL =================
  Widget _horizontalMenu(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {
        'name': 'Strawberry Sundae',
        'desc': 'Vanilla ice cream, strawberry topping',
        'price': '\$20.00',
        'rating': 4.8,
        'image': 'assets/images/strawberry_sundae.png',
      },
      {
        'name': 'Chocolate Sundae',
        'desc': 'Vanilla ice cream, chocolate topping',
        'price': '\$15.00',
        'rating': 4.6,
        'image': 'assets/images/chocolate_sundae.png',
      },
      {
        'name': 'Caramel Sundae',
        'desc': 'Vanilla ice cream, caramel sauce, whipped cream',
        'price': '\$18.00',
        'rating': 4.7,
        'image': 'assets/images/caramel_sundae.png',
      },
    ];

    return SizedBox(
      height: 260,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailMenuScreen(
                    name: item['name'] as String,
                    image: item['image'] as String,
                    price: item['price'] as String,
                    rating: item['rating'] as double,
                    description: item['desc'] as String,
                  ),
                ),
              );
            },
            child: Container(
              width: 180,
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.grey.shade200, blurRadius: 10),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.pink, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        (item['rating'] as double).toString(),
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: Center(
                      child: Image.asset(item['image'] as String, height: 90),
                    ),
                  ),
                  Text(
                    item['name'] as String,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item['desc'] as String,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        item['price'] as String,
                        style: const TextStyle(
                          color: Colors.purple,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const CircleAvatar(
                        radius: 14,
                        backgroundColor: Color(0xFFD6CCE8),
                        child: Icon(Icons.add, size: 16),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ================= POPULAR MENU =================
  Widget _popularMenu(BuildContext context) {
    final popularItems = [
      {
        'name': 'Oreo Milkshake',
        'desc': 'Vanilla ice cream, milk, oreo',
        'price': '\$15',
        'rating': 4.7,
        'image': 'assets/images/oreo_milkshake.png',
      },
      {
        'name': 'Mango Gelato',
        'desc': 'Mango puree, milk, sugar',
        'price': '\$12',
        'rating': 4.6,
        'image': 'assets/images/mango_gelato.png',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Popular Meal Menu',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),

        ...popularItems.map((item) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailMenuScreen(
                    name: item['name'] as String,
                    image: item['image'] as String,
                    description: item['desc'] as String,
                    price: item['price'] as String,
                    rating: item['rating'] as double,
                  ),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Image.asset(item['image'] as String, width: 55),
                title: Text(item['name'] as String),
                subtitle: Text(item['desc'] as String),
                trailing: Text(
                  item['price'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  // ================= BOTTOM NAV =================
  Widget _bottomNav(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      selectedItemColor: const Color(0xFFBBAECA),
      unselectedItemColor: Colors.grey,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });

        if (index == 1) {
          // 👉 PROFILE
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProfileScreen()),
          );
        }

        if (index == 2) {
          // 👉 CART
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CartScreen()),
          );
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
        BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: 'More'),
      ],
    );
  }
}
