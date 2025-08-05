import 'package:get/get.dart';
import 'dart:async';
import 'package:handmark_customer_app/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    print('Timer cxalled');

    Timer(const Duration(seconds: 2), () {
      print('Timer cxalled');
      Get.offAllNamed(AppRoutes.tutorial);
    });
  }
}
