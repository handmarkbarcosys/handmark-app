import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

import '../../../app_routes.dart';
import '../../../base/base_controller.dart';
import '../../../models/category.dart';

class CategoryController extends BaseController {
  var selectedIndex = 0.obs;
  RxList<Category> categories = <Category>[].obs;
  RxSet<int> expandedCategories = <int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    // fetchCategories();
  }

  @override
  void onReady() {
    super.onReady();
    fetchCategories();
  }

  List<Category> get currentSubcategories {
    if (selectedIndex.value < 0 || selectedIndex.value >= categories.length) {
      // If selectedIndex is -1 or out of bounds, return an empty list.
      return [];
    }

    // Return the children of the selected category.
    return categories[selectedIndex.value].children;
  }

  Future<void> didTapSubCategory(int index) async {
    final sub = currentSubcategories[index];
    Get.toNamed(AppRoutes.productSearch, arguments: sub.name);
  }

  void toggleCategoryExpansion(int categoryId) {
    if (expandedCategories.contains(categoryId)) {
      expandedCategories.remove(categoryId);
    } else {
      expandedCategories.add(categoryId);
    }
  }

  bool isCategoryExpanded(int categoryId) {
    return expandedCategories.contains(categoryId);
  }

  void navigateToCategory(Category category) {
    if (category.children.isEmpty) {
      // Navigate to product search for leaf categories
      Get.toNamed(AppRoutes.productSearch, arguments: category.name);
    } else {
      // Toggle expansion for categories with children
      toggleCategoryExpansion(category.id);
    }
  }

  Future<void> fetchCategories() async {
    Get.focusScope?.unfocus();
    showLoader();

    try {
      const String categoryQuery = r'''
        query {
          categoryList {
            id
            name
            url_key
            description
            children {
              id
              name
              url_key
              description
              children {
                id
                name
                url_key
                description
                children {
                  id
                  name
                  url_key
                }
              }
            }
          }
        }
      ''';

      // Clear existing categories before fetching new ones
      categories.clear();

      final result = await graphQLService.query(categoryQuery);

      final Map<String, dynamic>? responseData = result.data;

      // Check if data is not null before proceeding
      if (responseData != null && !result.hasException) {
        // Use the fromJson factory constructor to parse the data
        final categoryResponse = CategoryListResponse.fromJson(responseData);

        if (categoryResponse.categoryList.first.children.isNotEmpty) {
          categories.assignAll(categoryResponse.categoryList.first.children);

          // Reset selected index if it's out of bounds
          if (selectedIndex.value >= categories.length) {
            selectedIndex.value = 0;
          }

          // Log category information
          print('Categories refreshed successfully');
          print('First category name: ${categories[0].name}');
          print('Number of top-level categories: ${categories.length}');
        } else {
          showSnackBar(message: "No categories found");
        }
      } else {
        String errorMessage = "Failed to load categories";
        if (result.hasException) {
          errorMessage = result.exception?.graphqlErrors.isNotEmpty == true
              ? result.exception!.graphqlErrors.first.message
              : "Network error occurred";
        }
        showSnackBar(message: errorMessage);
      }
    } catch (e) {
      print('Error fetching categories: $e');
      showSnackBar(message: "Error loading categories: ${e.toString()}");
    } finally {
      hideLoader();
    }
  }

  Future<void> refreshCategories() async {
    // Force refresh by clearing cache and refetching
    selectedIndex.value = 0;
    await fetchCategories();
  }

  void clearCategories() {
    categories.clear();
    selectedIndex.value = 0;
    update();
  }
}
