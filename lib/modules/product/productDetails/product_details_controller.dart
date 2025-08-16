import 'package:get/get.dart';
import 'package:handmark_customer_app/app_routes.dart';

class ProductDetailsController extends GetxController {
  // Controller logic here
  RxString selectedSize = 'L'.obs;

  void didTapAddToCart() {
    Get.toNamed(AppRoutes.myCart);
  }

  void didTapBuyNow() {
    Get.toNamed(AppRoutes.myCart);
  }
}
