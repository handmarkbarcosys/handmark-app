import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../base/base_controller.dart';
import '../../../models/product.dart';
import '../../../models/category.dart';
import '../../../models/search_filter.dart';

class ProductSearchController extends BaseController {
  // RxList<Product> products = <Product>[].obs;
  var products = <Product>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isApiCalled = false.obs;
  final RxString searchQuery = ''.obs;
  Category? selectedCategory;
  // final focusNode = FocusNode();

  // Array of active filters
  final RxList<SearchFilter> activeFilters = <SearchFilter>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Get category from arguments if passed
    final arguments = Get.arguments;
    if (arguments is Category) {
      selectedCategory = arguments;
      searchQuery.value = arguments.name;
      // Add category to filters
      addFilter(SearchFilter.category(arguments.id.toString(), arguments.name));
    }
    // if (activeFilters.isEmpty) {
    //   Future.delayed(Duration(milliseconds: 300), () {
    //     focusNode.requestFocus();
    //   });
    // }
    searchProducts();
  }

  // @override
  // void onClose() {
  //   focusNode.dispose();
  //   super.onClose();
  // }

  Future<void> searchProducts({String? sku}) async {
    // Get.focusScope?.unfocus();
    // showLoader();
    // isLoading.value = true;

    try {
      String filterCondition = '';
      List<String> filters = [];

      if (sku != null && sku.isNotEmpty) {
        filters.add('sku: { eq: "$sku" }');
      }

      // Add filters from activeFilters array
      for (SearchFilter filter in activeFilters) {
        switch (filter.type) {
          case FilterType.category:
            filters.add('category_id: { eq: ${filter.value} }');
            break;
          case FilterType.priceRange:
            final priceRange = filter.value as Map<String, double>;
            filters.add(
                'price: { from: "${priceRange['min']}", to: "${priceRange['max']}" }');
            break;
          case FilterType.brand:
            filters.add('brand: { eq: "${filter.value}" }');
            break;
          case FilterType.rating:
            filters.add('rating: { gteq: ${filter.value} }');
            break;
        }
      }

// Join filters if any
      if (filters.isNotEmpty) {
        isApiCalled.value = false;
        filterCondition = 'filter: { ${filters.join(', ')} }';
      } else {
        products.clear();
        isApiCalled.value = false;
        update();

        print('No need to call filter api');
        return;
      }
      if (sku == null || sku.isEmpty) {
        // showLoader();
        isLoading.value = true;
      }

      print('Products filterCondition: $filterCondition');

      // // Build the GraphQL query with dynamic filter
      // String filterCondition = '';
      // if (sku != null && sku.isNotEmpty) {
      //   filterCondition = 'filter: { sku: { eq: "$sku" } }';
      // } else if (selectedCategory != null) {
      //   // If we have a category, we could filter by category_id
      //   // For now, we'll search without specific filters
      //   filterCondition = '';
      // }

      final String productQuery = '''
        query {
          products($filterCondition) {
            items {
              id
              name
              sku
              description {
                html
              }
              price_range {
                minimum_price {
                  regular_price {
                    value
                    currency
                  }
                }
              }
              image {
                url
                label
              }
            }
          }
        }
      ''';

      final result = await graphQLService.query(productQuery);
      final Map<String, dynamic>? responseData = result.data;

      if (responseData != null && !result.hasException) {
        final productResponse = ProductSearchResponse.fromJson(responseData);
        products.assignAll(productResponse.products.items);
        isApiCalled.value = true;
        update();

        print('Products loaded successfully: ${products.length} items');
      } else {
        String errorMessage = "Failed to load products";
        if (result.hasException) {
          errorMessage = result.exception?.graphqlErrors.isNotEmpty == true
              ? result.exception!.graphqlErrors.first.message
              : "Network error occurred";
        }
        showSnackBar(message: errorMessage);
        products.clear();
      }
    } catch (e) {
      print('Error fetching products: $e');
      showSnackBar(message: "Error loading products: ${e.toString()}");
      products.clear();
    } finally {
      isLoading.value = false;
      // hideLoader();
    }
  }

  Future<void> searchProductsBySku(String sku) async {
    searchQuery.value = sku;
    await searchProducts(sku: sku);
  }

  Future<void> refreshProducts() async {
    await searchProducts();
  }

  void exploreCategories() {
    Get.back(); // Go back to previous screen
  }

  void clearProducts() {
    products.clear();
    update();
  }

  // Filter management methods
  void addFilter(SearchFilter filter) {
    // Remove existing filter of the same type and id to avoid duplicates
    activeFilters
        .removeWhere((f) => f.type == filter.type && f.id == filter.id);
    activeFilters.add(filter);
    update();
  }

  void removeFilter(SearchFilter filter) {
    activeFilters.removeWhere((f) => f.id == filter.id);
    searchProducts(); // Refresh search results after removing filter
  }

  void removeFilterById(String filterId) {
    activeFilters.removeWhere((f) => f.id == filterId);
    searchProducts(); // Refresh search results after removing filter
  }

  void clearAllFilters() {
    activeFilters.clear();
    selectedCategory = null;
    searchQuery.value = '';
    searchProducts(); // Refresh search results after clearing all filters
  }

  bool hasActiveFilters() {
    return activeFilters.isNotEmpty;
  }

  List<SearchFilter> getActiveFilters() {
    return activeFilters.toList();
  }

  // Computed getter for UI state to avoid multiple Obx warnings
  String get uiState {
    if (isLoading.value) return 'loading';
    if (products.isNotEmpty) return 'hasProducts';
    if (products.isEmpty && isApiCalled.value) return 'empty';
    return 'initial';
  }
}
