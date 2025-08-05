import 'package:get/get.dart';
import 'app_routes.dart';
import 'modules/onboarding/splash/splash_binding.dart';
import 'modules/onboarding/splash/splash_view.dart';
import 'modules/onboarding/tutorial/tutorial_binding.dart';
import 'modules/onboarding/tutorial/tutorial_view.dart';
import 'modules/onboarding/login/login_binding.dart';
import 'modules/onboarding/login/login_view.dart';
import 'modules/onboarding/otp/otp_binding.dart';
import 'modules/onboarding/otp/otp_view.dart';
import 'home/home_binding.dart';
import 'home/home_view.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.tutorial,
      page: () => const TutorialView(),
      binding: TutorialBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.otp,
      page: () => OtpView(),
      binding: OtpBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
  ];
}
