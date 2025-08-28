import 'package:get/get.dart';
import 'dart:async';
import 'package:handmark_customer_app/app_routes.dart';
import 'package:handmark_customer_app/helpers/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../base/base_controller.dart';

class SplashController extends BaseController {
  @override
  void onInit() {
    super.onInit();
    checkIsLogin();
  }

  void checkIsLogin() async {
    UserPreferences.setToken("ajay 123");
    Timer(const Duration(seconds: 2), () async {
      var token = UserPreferences.getToken() ?? "";
      if (token.isNotEmpty) {
        Get.offNamed(AppRoutes.mainTab);
      } else {
        Get.offNamed(AppRoutes.tutorial);
      }
    });
  }
}
