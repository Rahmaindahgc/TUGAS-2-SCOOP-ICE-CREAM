List<Map<String, dynamic>> cartItems = [];

void addToCart(Map<String, dynamic> item) {
  final index = cartItems.indexWhere((e) => e['name'] == item['name']);

  if (index >= 0) {
    cartItems[index]['qty']++;
  } else {
    cartItems.add({...item, 'qty': 1});
  }
}

void increaseQty(int index) {
  cartItems[index]['qty']++;
}

void decreaseQty(int index) {
  cartItems[index]['qty']--;
  if (cartItems[index]['qty'] <= 0) {
    cartItems.removeAt(index);
  }
}
