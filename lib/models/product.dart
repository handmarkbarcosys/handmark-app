import 'package:get/get.dart';

class CartProduct {
  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final double originalPrice;
  final String size;
  var quantity = 1.obs; // Use RxInt for reactive quantity

  CartProduct({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.originalPrice,
    required this.size,
    int initialQuantity = 1,
  }) {
    quantity.value = initialQuantity;
  }
}
