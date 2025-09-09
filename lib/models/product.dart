class Product {
  final String id;
  final String name;
  final String sku;
  final ProductDescription? description;
  final PriceRange priceRange;
  final ProductImage? image;
  final bool stockStatus;

  Product({
    required this.id,
    required this.name,
    required this.sku,
    this.description,
    required this.priceRange,
    this.image,
    this.stockStatus = false, 
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      sku: json['sku'] ?? '',
      description: json['description'] != null
          ? ProductDescription.fromJson(json['description'])
          : null,
      priceRange: PriceRange.fromJson(json['price_range'] ?? {}),
      image:
          json['image'] != null ? ProductImage.fromJson(json['image']) : null,
      stockStatus: (json['stock_status'] ?? 'IN_STOCK') == 'IN_STOCK',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'sku': sku,
      'description': description?.toJson(),
      'price_range': priceRange.toJson(),
      'image': image?.toJson(),
      'stock_status': stockStatus,
    };
  }

  static Product mockProduct() {
    return Product(
      id: '1',
      name: 'Handicrafts Paradise Rajasthani Marble Mobile',
      sku: 'SKU1',
      description: ProductDescription(html: 'Description 1'),
      priceRange: PriceRange(
          minimumPrice: MinimumPrice(
              regularPrice: RegularPrice(value: 100.0, currency: 'USD'))),
      image: ProductImage(
          url:
              'https://m.media-amazon.com/images/I/71oQulSnm3L._AC_UF894,1000_QL80_.jpg'),
      stockStatus: true,
    );
  }

  //   imageUrl:
  //     "https://m.media-amazon.com/images/I/71oQulSnm3L._AC_UF894,1000_QL80_.jpg",
  // title: "Handicrafts Paradise Rajasthani Marble Mobile ",
  // sellingPrice: "589",
  // originalPrice: "98",
  // discount: "15%",
  // rating: "4.4",
  // reviews: "412",
}

class ProductDescription {
  final String html;

  ProductDescription({required this.html});

  factory ProductDescription.fromJson(Map<String, dynamic> json) {
    return ProductDescription(
      html: json['html'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'html': html,
    };
  }
}

class PriceRange {
  final MinimumPrice? minimumPrice;

  PriceRange({this.minimumPrice});

  factory PriceRange.fromJson(Map<String, dynamic> json) {
    return PriceRange(
      minimumPrice: json['minimum_price'] != null
          ? MinimumPrice.fromJson(json['minimum_price'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'minimum_price': minimumPrice?.toJson(),
    };
  }
}

class MinimumPrice {
  final RegularPrice? regularPrice;

  MinimumPrice({this.regularPrice});

  factory MinimumPrice.fromJson(Map<String, dynamic> json) {
    return MinimumPrice(
      regularPrice: json['regular_price'] != null
          ? RegularPrice.fromJson(json['regular_price'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'regular_price': regularPrice?.toJson(),
    };
  }
}

class RegularPrice {
  final double value;
  final String currency;

  RegularPrice({
    required this.value,
    required this.currency,
  });

  factory RegularPrice.fromJson(Map<String, dynamic> json) {
    return RegularPrice(
      value: (json['value'] ?? 0).toDouble(),
      currency: json['currency'] ?? 'USD',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'value': value,
      'currency': currency,
    };
  }
}

class ProductImage {
  final String url;
  final String? label;

  ProductImage({
    required this.url,
    this.label,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      url: json['url'] ?? '',
      label: json['label'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'label': label,
    };
  }
}

class ProductSearchResponse {
  final ProductsData products;

  ProductSearchResponse({required this.products});

  factory ProductSearchResponse.fromJson(Map<String, dynamic> json) {
    return ProductSearchResponse(
      products: ProductsData.fromJson(json['products'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'products': products.toJson(),
    };
  }
}

class ProductsData {
  final List<Product> items;

  ProductsData({required this.items});

  factory ProductsData.fromJson(Map<String, dynamic> json) {
    final List<dynamic>? itemsList = json['items'];
    final List<Product> products = itemsList != null
        ? itemsList
            .map((item) => Product.fromJson(item as Map<String, dynamic>))
            .toList()
        : [];

    return ProductsData(items: products);
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((product) => product.toJson()).toList(),
    };
  }
}
