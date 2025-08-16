import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/modules/home/homeView/home_binding.dart';
import 'package:handmark_customer_app/modules/mainTab/main_tab_controller.dart';
import 'package:handmark_customer_app/modules/profile/profile_binding.dart';
import 'package:handmark_customer_app/modules/whatsApp/whatsapp_binding.dart';

import '../categories/categoryView/category_binding.dart';
import '../orders/orderList/orders_binding.dart';

class MainTabBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainTabController>(() => MainTabController());

    // Initialize individual tab bindings
    HomeBinding().dependencies();
    CategoryBinding().dependencies();
    OrdersBinding().dependencies();
    WhatsAppTabBinding().dependencies();
    ProfileBinding().dependencies();
  }
}
