import 'package:get/get.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import '../helpers/user_preferences.dart';
import '../network/graph_ql_service.dart';

class CartManager {
  static late CartManager _shared;
  static final GraphQLService _graphQLService = Get.find();

  static Future init() async => _shared = CartManager();

  static void clearCart() {
    UserPreferences.clearCartId();
  }

  static void setCartId(String cartId) => UserPreferences.setCartId(cartId);

  /// Get cart ID from local storage or fetch from API if not available
  static Future<String?> getCartId() async {
    String? cartId = UserPreferences.getCartId();

    if (cartId == null || cartId.isEmpty) {
      cartId = await _fetchCartIdFromAPI();
      if (cartId != null) {
        UserPreferences.setCartId(cartId);
      }
    }

    return cartId;
  }

  /// Fetch cart ID from GraphQL API
  static Future<String?> _fetchCartIdFromAPI() async {
    const String customerCartQuery = r'''
      {
        customerCart {
          id
        }
      }
    ''';

    try {
      final result = await _graphQLService.query(customerCartQuery);

      if (result.hasException) {
        final exception = result.exception;

        // Check for network/HTTP related issues
        if (exception!.linkException is ServerException) {
          final serverException = exception.linkException as ServerException;

          final statusCode = serverException.statusCode;
          final body = serverException.parsedResponse?.data;

          print("HTTP Status Code: $statusCode");
          print("Response Body: $body");
        }
        // exception.graphqlErrors
        print("Error fetching cart ID: ${result.exception}");
        return null;
      }

      return result.data?['customerCart']?['id'];
    } catch (e) {
      print("Exception fetching cart ID: $e");
      return null;
    }
  }

  /// Add product to cart or update quantity if product already exists
  static Future<Map<String, dynamic>?> addProductToCart({
    required String sku,
    required int quantity,
  }) async {
    final cartId = await getCartId();
    if (cartId == null) {
      print("Error: Could not get cart ID");
      return null;
    }

    const String addProductMutation = r'''
      mutation addSimpleProductsToCart($cartId: String!, $cartItems: [SimpleProductCartItemInput!]!) {
        addSimpleProductsToCart(
          input: {
            cart_id: $cartId
            cart_items: $cartItems
          }
        ) {
          cart {
            itemsV2 {
              items {
                id
                product {
                  sku
                  stock_status
                }
                quantity
              }
            }
          }
        }
      }
    ''';

    try {
      final result = await _graphQLService.mutate(
        addProductMutation,
        variables: {
          "cartId": cartId,
          "cartItems": [
            {
              "data": {
                "quantity": quantity,
                "sku": sku,
              }
            }
          ]
        },
      );

      if (result.hasException) {
        print("Error adding product to cart: ${result.exception}");
        return {"success": false, "error": result.exception.toString()};
      }

      return {
        "success": true,
        "cart": result.data?['addSimpleProductsToCart']?['cart']
      };
    } catch (e) {
      print("Exception adding product to cart: $e");
      return {"success": false, "error": e.toString()};
    }
  }

  /// Update product quantity in cart
  static Future<Map<String, dynamic>?> updateProductQuantity({
    required String sku,
    required int quantity,
  }) async {
    // Use the same mutation as add product - it handles both add and update
    return await addProductToCart(sku: sku, quantity: quantity);
  }

  /// Remove product from cart by setting quantity to 0
  static Future<Map<String, dynamic>?> removeProductFromCart({
    required String sku,
  }) async {
    // Setting quantity to 0 removes the product from cart
    return await addProductToCart(sku: sku, quantity: 0);
  }

  /// Get current cart items
  static Future<Map<String, dynamic>?> getCartItems() async {
    final cartId = await getCartId();
    if (cartId == null) {
      print("Error: Could not get cart ID");
      return null;
    }

    const String getCartQuery = r'''
      query getCart($cartId: String!) {
        cart(cart_id: $cartId) {
          itemsV2 {
            items {
              id
              product {
                sku
                stock_status
                name
              }
              quantity
            }
          }
        }
      }
    ''';

    try {
      final result = await _graphQLService.query(
        getCartQuery,
        variables: {"cartId": cartId},
      );

      if (result.hasException) {
        print("Error fetching cart items: ${result.exception}");
        return {"success": false, "error": result.exception.toString()};
      }

      return {
        "success": true,
        "items": result.data?['cart']?['itemsV2']?['items'] ?? []
      };
    } catch (e) {
      print("Exception fetching cart items: $e");
      return {"success": false, "error": e.toString()};
    }
  }
}
