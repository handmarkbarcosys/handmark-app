import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../app_routes.dart';
import '../../../base/base_controller.dart';

class TutorialController extends BaseController {
  final PageController pageController = PageController();
  final RxInt currentPage = 0.obs;
  final RxBool isLastPage = false.obs;

  final List<Map<String, String>> tutorialSlides = [
    {
      'title': 'Discover the artistry of skilled\nartisans at your fingertips',
      'description':
          'Join us in celebrating the craftsmanship that\ngoes into every product and support artisans\nin preserving their tradition and livelihoods.',
      'image': 'assets/onboarding/tutorial_bg.png',
    },
    {
      'title': 'Connect with local artisans\nand discover unique products',
      'description':
          'Browse through a curated collection of\nhandcrafted items made with passion\nand traditional techniques.',
      'image': 'assets/onboarding/tutorial_bg.png',
    },
    {
      'title': 'Support local communities\nand sustainable practices',
      'description':
          'Every purchase helps preserve cultural\nheritage and supports fair trade\npractices in local communities.',
      'image': 'assets/onboarding/tutorial_bg.png',
    },
  ];

  @override
  void onInit() {
    super.onInit();
    updateLastPageStatus();
  }

  void onPageChanged(int page) {
    currentPage.value = page;
    updateLastPageStatus();
  }

  void updateLastPageStatus() {
    isLastPage.value = currentPage.value == tutorialSlides.length - 1;
  }

  void nextPage() {
    if (currentPage.value < tutorialSlides.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Navigate to login screen
      Get.offAllNamed(AppRoutes.login);
    }
  }

  void skipTutorial() {
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
