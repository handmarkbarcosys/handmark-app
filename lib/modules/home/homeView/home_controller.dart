import 'package:get/get.dart';
import '../../../base/base_controller.dart';

class HomeController extends BaseController {
  var counter = 0.obs;

  void increment() {
    counter++;
  }
}
