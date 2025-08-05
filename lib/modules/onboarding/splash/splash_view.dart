import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';
import 'splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SplashController>(); // <--- triggers onInit()

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            bottom: 0,
            child: Image.asset(
              AppAssets.splashBgImage,
              fit: BoxFit.fill,
            ),
          ),
          Center(
            child: AppSvg.splashLogo,
          ),
        ],
      ),
    );
  }
}
