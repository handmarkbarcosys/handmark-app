import 'package:get/get.dart';

class OrderDetailsController extends GetxController {
  // Controller logic here

  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
  }

  void loadNotifications() {
    isLoading.value = true;

    Future.delayed(Duration(milliseconds: 2000), () {
      isLoading.value = false;
    });
  }

  Future<void> didTapSubCategory() async {}

  void exploreCategories() {
    // Navigate to categories screen
    Get.back(); // Go back to previous screen
  }
}
