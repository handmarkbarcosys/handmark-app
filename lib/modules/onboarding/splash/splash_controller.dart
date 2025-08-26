import 'package:get/get.dart';
import 'dart:async';
import 'package:handmark_customer_app/app_routes.dart';
import '../../../base/base_controller.dart';

class SplashController extends BaseController {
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
