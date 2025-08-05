import 'package:get/get.dart';
import '../../../app_routes.dart';

class LoginController extends GetxController {
  var obscurePassword = true.obs;
  var rememberMe = false.obs;

  void toggleObscurePassword() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleRememberMe(bool value) {
    rememberMe.value = value;
  }

  void continueToLogin() {
    Get.toNamed(AppRoutes.otp);
  }
}
