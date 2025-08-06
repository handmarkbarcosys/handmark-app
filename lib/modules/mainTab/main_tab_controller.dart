import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainTabController extends GetxController {
  RxInt currentIndex = 0.obs;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  void changeTab(int index) {
    currentIndex.value = index;
  }

  void openDrawer() {
    scaffoldKey.currentState?.openDrawer();

    // final scaffold = Scaffold.of(Get.context!);
    // if (scaffold.hasDrawer) {
    //   scaffold.openDrawer();
    // }
  }
}
