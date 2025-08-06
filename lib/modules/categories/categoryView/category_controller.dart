import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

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
    // Add subcategories for other categories...
  };

  List<Map<String, String>> get currentSubcategories =>
      subcategories[categories[selectedIndex.value]] ?? [];
}
