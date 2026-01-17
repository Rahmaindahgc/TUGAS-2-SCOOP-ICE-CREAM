import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/menu_item.dart';

final cartProvider = StateNotifierProvider<CartNotifier, List<MenuItem>>((ref) {
  return CartNotifier();
});

class CartNotifier extends StateNotifier<List<MenuItem>> {
  CartNotifier() : super([]);

  void addToCart(MenuItem item) {
    state = [...state, item];
  }
}
