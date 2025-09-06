enum FilterType {
  category,
  priceRange,
  brand,
  rating,
}

class SearchFilter {
  final FilterType type;
  final String id;
  final String displayName;
  final dynamic value;

  SearchFilter({
    required this.type,
    required this.id,
    required this.displayName,
    required this.value,
  });

  // Create a category filter
  static SearchFilter category(String categoryId, String categoryName) {
    return SearchFilter(
      type: FilterType.category,
      id: categoryId,
      displayName: categoryName,
      value: categoryId,
    );
  }

  // Create a price range filter
  static SearchFilter priceRange(double minPrice, double maxPrice) {
    return SearchFilter(
      type: FilterType.priceRange,
      id: 'price_${minPrice}_$maxPrice',
      displayName: '\$${minPrice.toInt()} - \$${maxPrice.toInt()}',
      value: {'min': minPrice, 'max': maxPrice},
    );
  }

  // Create a brand filter
  static SearchFilter brand(String brandId, String brandName) {
    return SearchFilter(
      type: FilterType.brand,
      id: brandId,
      displayName: brandName,
      value: brandId,
    );
  }

  // Create a rating filter
  static SearchFilter rating(double minRating) {
    return SearchFilter(
      type: FilterType.rating,
      id: 'rating_$minRating',
      displayName: '$minRating+ Stars',
      value: minRating,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchFilter &&
          runtimeType == other.runtimeType &&
          type == other.type &&
          id == other.id;

  @override
  int get hashCode => type.hashCode ^ id.hashCode;

  @override
  String toString() {
    return 'SearchFilter{type: $type, id: $id, displayName: $displayName}';
  }
}
