import 'package:flutter/material.dart';
import '../detail/detail_menu_screen.dart';
import '../cart/cart_screen.dart';
import '../profile/profile_screen.dart';
import 'history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'Sundae';

  List<Map<String, dynamic>> _orderHistory = [];

  // Data Master
  final List<Map<String, dynamic>> _allMenu = [
    {
      'name': 'Strawberry Sundae',
      'desc': 'Vanilla ice cream, strawberry topping',
      'price': '\$20.00',
      'rating': 4.8,
      'image': 'assets/images/strawberry_sundae.png',
      'category': 'Sundae',
    },
    {
      'name': 'Chocolate Sundae',
      'desc': 'Vanilla ice cream, chocolate topping',
      'price': '\$15.00',
      'rating': 4.6,
      'image': 'assets/images/chocolate_sundae.png',
      'category': 'Sundae',
    },
    {
      'name': 'Caramel Sundae',
      'desc': 'Vanilla ice cream, caramel sauce',
      'price': '\$18.00',
      'rating': 4.7,
      'image': 'assets/images/caramel_sundae.png',
      'category': 'Sundae',
    },
    {
      'name': 'Mix Berry Sundae',
      'desc': 'Vanilla ice cream, Mixed berry sauce',
      'price': '\$18.00',
      'rating': 4.8,
      'image': 'assets/images/mix_berry_sundae.png',
      'category': 'Sundae',
    },
    {
      'name': 'Vanilla Crunch Sundae',
      'desc': 'Vanilla ice cream, Crunch topping',
      'price': '\$18.00',
      'rating': 4.7,
      'image': 'assets/images/vanilla_crunch_sundae.png',
      'category': 'Sundae',
    },
    {
      'name': 'Chocolate Milkshake',
      'desc': 'Milk, Chocolate ice cream',
      'price': '\$12.00',
      'rating': 4.5,
      'image': 'assets/images/milkshake.png',
      'category': 'Milkshake',
    },
    {
      'name': 'Oreo Milkshake',
      'desc': 'Vanilla ice cream, milk, oreo',
      'price': '\$15.00',
      'rating': 4.7,
      'image': 'assets/images/oreo_milkshake.png',
      'category': 'Milkshake',
    },
    {
      'name': 'Strawberry Milkshake',
      'desc': 'Milk, Strawberry ice cream',
      'price': '\$14.00',
      'rating': 4.7,
      'image': 'assets/images/milkshake1.png',
      'category': 'Milkshake',
    },
    {
      'name': 'Boba Milkshake',
      'desc': 'Milkshake with brown sugar boba',
      'price': '\$18.00',
      'rating': 4.9,
      'image': 'assets/images/boba_milkshake.png',
      'category': 'Milkshake',
    },
    {
      'name': 'Vanilla Milkshake',
      'desc': 'Milk, Vanilla ice cream',
      'price': '\$15.00',
      'rating': 4.5,
      'image': 'assets/images/vanilla_milkshake.png',
      'category': 'Milkshake',
    },
    {
      'name': 'Rainbow Cone',
      'desc': 'Mixed flavor ice cream, Sprinkles',
      'price': '\$10.00',
      'rating': 4.8,
      'image': 'assets/images/cone.png',
      'category': 'Cone',
    },
    {
      'name': 'Vanilla Cone',
      'desc': 'Vanilla ice cream, Cone wafer',
      'price': '\$8.00',
      'rating': 4.3,
      'image': 'assets/images/vanilla_cone.png',
      'category': 'Cone',
    },
    {
      'name': 'Chocolate Cone',
      'desc': 'Chocolate ice cream, Cone wafer',
      'price': '\$8.00',
      'rating': 4.3,
      'image': 'assets/images/chocolate_cone.png',
      'category': 'Cone',
    },
    {
      'name': 'Strawberry Cone',
      'desc': 'Strawberry ice cream, Cone wafer',
      'price': '\$8.00',
      'rating': 4.3,
      'image': 'assets/images/strawberry_cone.png',
      'category': 'Cone',
    },
    {
      'name': 'Matcha Cone',
      'desc': 'Matcha ice cream, Cone wafer',
      'price': '\$10.00',
      'rating': 4.7,
      'image': 'assets/images/matcha_cone.png',
      'category': 'Cone',
    },
    {
      'name': 'Mango Gelato',
      'desc': 'Fresh mango, Milk, Sugar',
      'price': '\$15.00',
      'rating': 4.6,
      'image': 'assets/images/mango_gelato.png',
      'category': 'Gelato',
    },
    {
      'name': 'Chocolate Gelato',
      'desc': 'Cocoa, Milk, Sugar',
      'price': '\$12.00',
      'rating': 4.3,
      'image': 'assets/images/chocolate_gelato.png',
      'category': 'Gelato',
    },
    {
      'name': 'Vanilla Gelato',
      'desc': 'Vanilla, Milk, Sugar',
      'price': '\$12.00',
      'rating': 4.2,
      'image': 'assets/images/vanilla_gelato.png',
      'category': 'Gelato',
    },
    {
      'name': 'Pistachio Gelato',
      'desc': 'Pistachio, Milk, Sugar',
      'price': '\$12.00',
      'rating': 4.3,
      'image': 'assets/images/pistachio_gelato.png',
      'category': 'Gelato',
    },
    {
      'name': 'Strawberry Gelato',
      'desc': 'Strawberry, Milk, Sugar',
      'price': '\$12.00',
      'rating': 4.3,
      'image': 'assets/images/strawberry_gelato.png',
      'category': 'Gelato',
    },
    {
      'name': 'Oreo Milkshake',
      'desc': 'Vanilla ice cream, milk, oreo',
      'price': '\$15',
      'rating': 4.5,
      'image': 'assets/images/oreo_milkshake.png',
      'category': 'Popular',
    },
    {
      'name': 'Mango Gelato',
      'desc': 'Fresh mango, Milk, Sugar',
      'price': '\$15',
      'rating': 4.8,
      'image': 'assets/images/mango_gelato.png',
      'category': 'Popular',
    },
    {
      'name': 'Strawberry Sundae',
      'desc': 'Vanilla ice cream, strawberry topping',
      'price': '\$20',
      'rating': 4.6,
      'image': 'assets/images/strawberry_sundae.png',
      'category': 'Popular',
    },
    {
      'name': 'Rainbow Cone',
      'desc': 'Mixed flavor ice cream, Sprinkles',
      'price': '\$10',
      'rating': 4.8,
      'image': 'assets/images/cone.png',
      'category': 'Popular',
    },
  ];

  List<Map<String, dynamic>> _filteredSearch = [];

  @override
  void initState() {
    super.initState();
    _filteredSearch = _allMenu;
  }

  void _runFilter(String enteredKeyword) {
    setState(() {
      if (enteredKeyword.isEmpty) {
        _filteredSearch = _allMenu;
      } else {
        _filteredSearch = _allMenu
            .where(
              (item) => item["name"].toLowerCase().contains(
                enteredKeyword.toLowerCase(),
              ),
            )
            .toList();
      }
    });
  }

  void _showMoreMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.history),
                title: const Text('Order History'),
                onTap: () {
                  Navigator.pop(context); // Tutup menu
                  // Navigasi ke halaman History
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HistoryScreen(historyList: _orderHistory),
                    ),
                  );
                },
              ),
              // Menu Voucher sudah dihapus di sini
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('Settings'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text(
                  'Logout',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _bottomNav(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(context),
              const SizedBox(height: 16),
              _searchBar(),
              const SizedBox(height: 16),
              if (_searchController.text.isNotEmpty)
                _searchResultsView()
              else ...[
                _promoBanner(),
                const SizedBox(height: 16),
                _categoryMenu(),
                const SizedBox(height: 16),
                _horizontalMenu(),
                const SizedBox(height: 24),
                _popularMenu(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // --- REVISI HEADER: TITIK 3 ATAS ---
  Widget _header(BuildContext context) {
    return Row(
      children: [
        PopupMenuButton<String>(
          icon: const Icon(Icons.menu),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          onSelected: (value) => print(value),
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'gallery',
              child: ListTile(
                leading: Icon(Icons.grid_view, size: 20),
                title: Text('View as Gallery'),
                contentPadding: EdgeInsets.zero,
              ),
            ),
            const PopupMenuItem(
              value: 'sort',
              child: ListTile(
                leading: Icon(Icons.sort, size: 20),
                title: Text('Sort By'),
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ],
        ),
        const Spacer(),
        const Icon(Icons.location_on, size: 16),
        const Text(' Karawang, Jawa Barat'),
        const Spacer(),
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProfileScreen()),
          ),
          child: const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFFBBAECA),
            child: Icon(Icons.person, color: Colors.white, size: 20),
          ),
        ),
      ],
    );
  }

  Widget _searchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.pink.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: _runFilter,
        decoration: const InputDecoration(
          icon: Icon(Icons.search, color: Colors.pink),
          hintText: 'Search ice cream',
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _searchResultsView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Results (${_filteredSearch.length})',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ..._filteredSearch
            .map(
              (item) => ListTile(
                leading: Image.asset(item['image'], width: 40),
                title: Text(item['name']),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailMenuScreen(
                      name: item['name'],
                      image: item['image'],
                      price: item['price'],
                      rating: item['rating'],
                      description: item['desc'],
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ],
    );
  }

  Widget _promoBanner() {
    return Container(
      width: double.infinity,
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
                Text(
                  'Enjoy the best ice cream in town.',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          Image.asset('assets/images/icecream_promo.png', height: 70),
        ],
      ),
    );
  }

  Widget _categoryMenu() {
    final categories = [
      {'name': 'Sundae', 'image': 'assets/images/sundae_icecream.png'},
      {'name': 'Milkshake', 'image': 'assets/images/milkshake.png'},
      {'name': 'Cone', 'image': 'assets/images/cone.png'},
      {'name': 'Gelato', 'image': 'assets/images/gelato.png'},
    ];
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          final bool isActive = _selectedCategory == cat['name'];
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: InkWell(
              onTap: () =>
                  setState(() => _selectedCategory = cat['name'] as String),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: 90,
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isActive ? const Color(0xFFD6CCE8) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isActive ? Colors.transparent : Colors.grey.shade200,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(cat['image'] as String, height: 35),
                    const SizedBox(height: 8),
                    Text(
                      cat['name'] as String,
                      style: TextStyle(
                        fontSize: 12,
                        color: isActive ? Colors.white : Colors.black,
                        fontWeight: isActive
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _horizontalMenu() {
    final filteredItems = _allMenu
        .where((item) => item['category'] == _selectedCategory)
        .toList();
    return SizedBox(
      height: 260,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filteredItems.length,
        itemBuilder: (context, index) =>
            _buildProductCard(filteredItems[index]),
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> item) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DetailMenuScreen(
            name: item['name'],
            image: item['image'],
            price: item['price'],
            rating: item['rating'],
            description: item['desc'],
          ),
        ),
      ),
      child: Container(
        width: 170,
        margin: const EdgeInsets.only(right: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.star, color: Colors.pink, size: 14),
                const SizedBox(width: 4),
                Text(
                  item['rating'].toString(),
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
            Expanded(
              child: Center(child: Image.asset(item['image'], height: 80)),
            ),
            const SizedBox(height: 8),
            Text(
              item['name'],
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              maxLines: 1,
            ),
            Text(
              item['desc'],
              style: TextStyle(fontSize: 10, color: Colors.grey.shade500),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item['price'],
                  style: const TextStyle(
                    color: Colors.purple,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const CircleAvatar(
                  radius: 12,
                  backgroundColor: Color(0xFFD6CCE8),
                  child: Icon(Icons.add, size: 14, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _popularMenu() {
    final populars = _allMenu.where((e) => e['category'] == 'Popular').toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Popular Menu',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 12),
        ...populars
            .map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailMenuScreen(
                        name: item['name'],
                        image: item['image'],
                        price: item['price'],
                        rating: item['rating'],
                        description: item['desc'],
                      ),
                    ),
                  ),
                  borderRadius: BorderRadius.circular(15),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey.shade100),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            item['image'],
                            width: 35,
                            height: 38,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['name'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item['desc'],
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        Text(
                          item['price'],
                          style: const TextStyle(
                            color: Colors.purple,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ],
    );
  }

  // --- REVISI BOTTOM NAV: TOMBOL MORE AKTIF ---
  Widget _bottomNav() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      selectedItemColor: const Color(0xFFBBAECA),
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      onTap: (index) {
        if (index == 3) {
          _showMoreMenu(context);
        } else {
          setState(() => _currentIndex = index);
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            );
          }
          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CartScreen(
                  onOrderSuccess: (orderedItems) {
                    setState(() {
                      // REVISI LOGIKA: Simpan sebagai satu paket order
                      _orderHistory.insert(0, {
                        'orderId': 'ORD-${DateTime.now().millisecondsSinceEpoch}',
                        'date': DateTime.now(),
                        'items': orderedItems, // Menyimpan list item (termasuk qty-nya)
                        'totalPrice': orderedItems.fold(0, (sum, item) {
                          // Menghitung total harga otomatis
                          final price = int.parse(item['price'].replaceAll(RegExp(r'[^0-9]'), ''));
                          return sum + (price * (item['qty'] as int));
                        }),
                      });
                    });
                  },
                ),
              ),
            );
          }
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
