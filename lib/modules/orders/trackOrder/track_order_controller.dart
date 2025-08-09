import 'package:get/get.dart';

import 'package:get/get.dart';

class TrackOrderController extends GetxController {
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
}
