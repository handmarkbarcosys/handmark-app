import 'package:get/get.dart';
import 'package:handmark_customer_app/app_routes.dart';
import '../../../base/base_controller.dart';
import '../../../manager/cart_manager.dart';
import '../../../models/product.dart';

class ProductDetailsController extends BaseController {
  // Controller logic here
  RxString selectedSize = 'L'.obs;
  Product? product;

  @override
  void onInit() {
    super.onInit();
    // Get category from arguments if passed
    final arguments = Get.arguments;
    if (arguments is Product) {
      product = arguments;
      update();
    } else {
      product = Product.mockProduct();
      update();
    }
  }

  void didTapAddToCart() async {
    String sku = product?.sku ?? "";
    if (sku.isEmpty) return;
    Map<String, dynamic>? dict =
        await CartManager.addProductToCart(sku: sku, quantity: 1);
    if (dict != null) {
      Get.toNamed(AppRoutes.myCart);
    } else {
      showSnackBar(message: "Failed to add to cart, Please try after sometime");
    }
  }

  void didTapBuyNow() {
    Get.toNamed(AppRoutes.myCart);
  }
}
