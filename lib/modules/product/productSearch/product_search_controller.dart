import 'package:get/get.dart';
import '../../../base/base_controller.dart';

class ProductSearchController extends BaseController {
  // Controller logic here

  RxInt productCount = 0.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
  }

  void loadNotifications() {
    isLoading.value = true;

    Future.delayed(Duration(milliseconds: 2000), () {
      productCount.value = 6;
      isLoading.value = false;
    });
  }

  Future<void> didTapSubCategory() async {}

  void exploreCategories() {
    // Navigate to categories screen
    Get.back(); // Go back to previous screen
  }
}
