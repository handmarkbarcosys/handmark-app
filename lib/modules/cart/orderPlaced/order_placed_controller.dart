import 'package:get/get.dart';
import 'package:handmark_customer_app/app_routes.dart';

import '../../../models/cart_product.dart';
import '../../../base/base_controller.dart';

class OrderPlacedController extends BaseController {
  var cartItems = <CartProduct>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  void loadCart() {
    // Future.delayed(Duration(milliseconds: 2000), () {
    cartItems.assignAll([
      CartProduct(
          id: '1',
          name: 'Men Block Print Regular Fit Shirt with Patch Pocket',
          imageUrl: '',
          price: 2699,
          originalPrice: 3699,
          size: 'L'),
      CartProduct(
          id: '22',
          name: 'Men Block Print Regular Fit Shirt with Patch Pocket',
          imageUrl: '',
          price: 1699,
          originalPrice: 2699,
          size: 'XL'),
      CartProduct(
          id: '3',
          name: 'Men Block Print Regular Fit Shirt with Patch Pocket',
          imageUrl: '',
          price: 699,
          originalPrice: 1699,
          size: 'M'),
    ]);
    // });
  }

  void didTapViewDetailsProduct(CartProduct product) {}

  void didTapTrackOrder() {
    Get.toNamed(AppRoutes.trackOrder);
  }

  void didTapContinueShopping() {
    Get.offAllNamed(AppRoutes.mainTab);
  }
}
