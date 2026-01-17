import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';

final productProvider = Provider<List<Product>>((ref) {
  return [
    Product(
      id: '1',
      name: 'Strawberry Sundae',
      image: 'assets/images/ice_cream.png',
      price: 20,
      rating: 4.8,
      description:
          'A smooth blend of fresh strawberries and creamy vanilla.',
    ),
    Product(
      id: '2',
      name: 'Chocolate Sundae',
      image: 'assets/images/chocolate.png',
      price: 15,
      rating: 4.5,
      description: 'Rich chocolate flavor with smooth vanilla ice cream.',
    ),
    Product(
      id: '3',
      name: 'Oreo Milkshake',
      image: 'assets/images/milkshake.png',
      price: 15,
      rating: 4.6,
      description: 'Crunchy Oreo blended with creamy milk.',
    ),
  ];
});
