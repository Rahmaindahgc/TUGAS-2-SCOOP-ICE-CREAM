import 'package:flutter/material.dart';
import '../../data/cart_data.dart';

class DetailMenuScreen extends StatefulWidget {
  final String name;
  final String image;
  final String description;
  final double rating;
  final String price;

  const DetailMenuScreen({
    super.key,
    required this.name,
    required this.image,
    required this.description,
    required this.rating,
    required this.price,
  });

  @override
  State<DetailMenuScreen> createState() => _DetailMenuScreenState();
}

class _DetailMenuScreenState extends State<DetailMenuScreen> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ===== BACKGROUND IMAGE =====
          Positioned.fill(
            child: Image.asset(
              'assets/images/bg_icecream.png',
              fit: BoxFit.cover,
            ),
          ),

          // ===== OVERLAY PUTIH =====
          Positioned.fill(
            child: Container(color: Colors.white.withOpacity(0.85)),
          ),

          // ===== CONTENT =====
          SafeArea(
            child: Column(
              children: [
                // ===== IMAGE =====
                Stack(
                  children: [
                    Container(
                      height: 450,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(32),
                        ),
                      ),
                      child: Center(
                        child: Image.asset(
                          widget.image,
                          height: 300,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),

                    Positioned(
                      top: 16,
                      left: 16,
                      child: _circleButton(
                        icon: Icons.arrow_back,
                        onTap: () => Navigator.pop(context),
                      ),
                    ),

                    Positioned(
                      top: 16,
                      right: 16,
                      child: _circleButton(
                        icon: isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: isFavorite ? Colors.red : Colors.black,
                        onTap: () {
                          setState(() {
                            isFavorite = !isFavorite;
                          });
                        },
                      ),
                    ),
                  ],
                ),

                // ===== DETAIL =====
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Popular',
                          style: TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 8),

                        Text(
                          widget.name,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.orange,
                              size: 18,
                            ),
                            const SizedBox(width: 4),
                            Text('${widget.rating} Rating'),
                            const SizedBox(width: 16),
                            const Icon(Icons.shopping_bag_outlined, size: 18),
                            const SizedBox(width: 4),
                            const Text('2000+ Order'),
                          ],
                        ),

                        const SizedBox(height: 16),
                        Text(
                          widget.description,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            height: 1.4,
                          ),
                        ),

                        const Spacer(),

                        Row(
                          children: [
                            Text(
                              widget.price,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 16),

                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  final index = cartItems.indexWhere(
                                    (item) => item['name'] == widget.name,
                                  );

                                  if (index != -1) {
                                    cartItems[index]['qty'] += 1;
                                  } else {
                                    cartItems.add({
                                      'name': widget.name,
                                      'price': widget.price,
                                      'image': widget.image,
                                      'qty': 1,
                                    });
                                  }

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Added to cart'),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFBBAECA),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: const Text(
                                  'Add to Cart',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _circleButton({
    required IconData icon,
    required VoidCallback onTap,
    Color color = Colors.black,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        backgroundColor: Colors.white,
        child: Icon(icon, color: color),
      ),
    );
  }
}
