import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

import '../../../app_routes.dart';
import '../../product/productSearch/product_search_view.dart';

class CategoryController extends GetxController {
  var selectedIndex = 0.obs;

  final categories = [
    'Clothing',
    'Home & Living',
    'Jewellery',
    'Bags & Purses',
    'Accessories',
    'Art & Collectibles',
    'Pooja Essentials',
    'Bath & Beauty',
    'Craft Supplies & Tools',
    'Toys & Games',
    'Stationary',
    'Diy Kit',
    'Footware',
  ];

  final subcategories = {
    'Clothing': [
      {'title': 'Mens', 'image': AppAssets.manCategory},
      {'title': 'Womens', 'image': AppAssets.womanCategory},
      {'title': 'Kids', 'image': AppAssets.kidsCategory},
    ],
    'Home & Living': [
      {'title': 'Furniture', 'image': AppAssets.manCategory},
      {'title': 'Home Decor', 'image': AppAssets.womanCategory},
      {'title': 'Kitchen', 'image': AppAssets.kidsCategory},
    ],
    'Jewellery': [
      {'title': 'Necklaces', 'image': AppAssets.manCategory},
      {'title': 'Earrings', 'image': AppAssets.womanCategory},
      {'title': 'Bracelets', 'image': AppAssets.kidsCategory},
    ],
    'Bags & Purses': [
      {'title': 'Handbags', 'image': AppAssets.manCategory},
      {'title': 'Backpacks', 'image': AppAssets.womanCategory},
      {'title': 'Wallets', 'image': AppAssets.kidsCategory},
    ],
    'Accessories': [
      {'title': 'Watches', 'image': AppAssets.manCategory},
      {'title': 'Belts', 'image': AppAssets.womanCategory},
      {'title': 'Sunglasses', 'image': AppAssets.kidsCategory},
    ],
    'Art & Collectibles': [
      {'title': 'Paintings', 'image': AppAssets.manCategory},
      {'title': 'Sculptures', 'image': AppAssets.womanCategory},
      {'title': 'Handmade Crafts', 'image': AppAssets.kidsCategory},
    ],
    'Pooja Essentials': [
      {'title': 'Incense', 'image': AppAssets.manCategory},
      {'title': 'Diyas', 'image': AppAssets.womanCategory},
      {'title': 'God Idols', 'image': AppAssets.kidsCategory},
    ],
    'Bath & Beauty': [
      {'title': 'Soaps', 'image': AppAssets.manCategory},
      {'title': 'Skincare', 'image': AppAssets.womanCategory},
      {'title': 'Haircare', 'image': AppAssets.kidsCategory},
    ],
    'Craft Supplies & Tools': [
      {'title': 'Yarn', 'image': AppAssets.manCategory},
      {'title': 'Paints', 'image': AppAssets.womanCategory},
      {'title': 'Brushes', 'image': AppAssets.kidsCategory},
    ],
    'Toys & Games': [
      {'title': 'Soft Toys', 'image': AppAssets.manCategory},
      {'title': 'Puzzles', 'image': AppAssets.womanCategory},
      {'title': 'Educational', 'image': AppAssets.kidsCategory},
    ],
    'Stationary': [
      {'title': 'Notebooks', 'image': AppAssets.manCategory},
      {'title': 'Pens', 'image': AppAssets.womanCategory},
      {'title': 'Art Supplies', 'image': AppAssets.kidsCategory},
    ],
    'Diy Kit': [
      {'title': 'Craft Kits', 'image': AppAssets.manCategory},
      {'title': 'Science Kits', 'image': AppAssets.womanCategory},
      {'title': 'Paint Kits', 'image': AppAssets.kidsCategory},
    ],
    'Footware': [
      {'title': 'Mens Shoes', 'image': AppAssets.manCategory},
      {'title': 'Womens Shoes', 'image': AppAssets.womanCategory},
      {'title': 'Kids Shoes', 'image': AppAssets.kidsCategory},
    ],
  };

  List<Map<String, String>> get currentSubcategories =>
      subcategories[categories[selectedIndex.value]] ?? [];

  Future<void> didTapSubCategory(int index) async {
    final sub = currentSubcategories[index];
    Get.toNamed(AppRoutes.productSearch, arguments: sub['title']);
  }
}
