import 'package:get/get.dart';

import 'reviews_list_controller.dart';

class ReviewsListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReviewsListController>(() => ReviewsListController());
  }
}
