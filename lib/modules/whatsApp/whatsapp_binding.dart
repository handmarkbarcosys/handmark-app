import 'package:get/get.dart';

import 'whatsapp_controller.dart';

class WhatsAppTabBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WhatsAppTabController>(() => WhatsAppTabController());
  }
}
