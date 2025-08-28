class Category {
  final int id;
  final String name;
  final String? urlKey;
  final String? description;
  final List<Category> children;

  Category({
    required this.id,
    required this.name,
    this.urlKey,
    this.description,
    this.children = const [],
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    // Safely cast children to a list of maps, default to an empty list
    final List<dynamic>? childrenList = json['children'];
    final List<Category> children = childrenList != null
        ? childrenList
            .map((i) => Category.fromJson(i as Map<String, dynamic>))
            .toList()
        : [];

    return Category(
      id: json['id'],
      name: json['name'],
      urlKey: json['url_key'],
      description: json['description'],
      children: children,
    );
  }
}

class CategoryListResponse {
  final List<Category> categoryList;

  CategoryListResponse({required this.categoryList});

  factory CategoryListResponse.fromJson(Map<String, dynamic> json) {
    // Access the 'data' key, then the 'categoryList' key
    // final Map<String, dynamic> data = json['data'] as Map<String, dynamic>;
    final List<dynamic> categoryListData =
        json['categoryList'] as List<dynamic>;

    final List<Category> categories = categoryListData
        .map((item) => Category.fromJson(item as Map<String, dynamic>))
        .toList();

    return CategoryListResponse(
      categoryList: categories,
    );
  }
}
