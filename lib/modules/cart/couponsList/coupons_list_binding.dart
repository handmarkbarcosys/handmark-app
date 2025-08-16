import 'package:get/get.dart';

import 'coupons_list_controller.dart';

class CouponsListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CouponsListController>(() => CouponsListController());
  }
}
