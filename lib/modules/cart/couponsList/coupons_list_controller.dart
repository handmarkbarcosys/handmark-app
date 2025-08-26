import 'package:get/get.dart';
import 'package:handmark_customer_app/models/coupon.dart';
import '../../../base/base_controller.dart';

class CouponsListController extends BaseController {
  var coupons = <Coupon>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadCoupons();
  }

  void loadCoupons() {
    isLoading.value = true;

    Future.delayed(Duration(milliseconds: 2000), () {
      isLoading.value = false;
      // In your ApplyCouponController or a separate data file
      Future.delayed(Duration(milliseconds: 2000), () {
        coupons.assignAll([
          Coupon(
            code: 'FIRST30',
            description:
                'Get 30% Cashback on your first order Apply Code to Avail. Hurry up!\n\nTearms & conditions\ncoupons code can be only applied once in 2hrs\ncashback will be credited in the form of scrartch\ncard into bank account within 24 hrs',
          ),
          Coupon(
            code: 'NEW20',
            description:
                'Get 20% Cashback on your first order 200 Apply Code to Avail. Hurry up!\n\nTearms & conditions\ncoupons code can be only applied once in 2hrs\ncashback will be credited in the form of scrartch\ncard into bank account within 24 hrs',
          ),
          Coupon(
            code: 'ALL15',
            description:
                'Get 15% Cashback on the listed brands. Apply Code to Avail. Hurry up!\n\nTearms & conditions\ncoupons code can be only applied once in 2hrs\ncashback will be credited in the form of scrartch\ncard into bank account within 24 hrs',
          ),
          Coupon(
            code: 'FIRST40',
            description:
                'Get 40% Cashback on your first order Apply Code to Avail. Hurry up!\n\nTearms & conditions\ncoupons code can be only applied once in 2hrs\ncashback will be credited in the form of scrartch\ncard into bank account within 24 hrs',
          ),
          Coupon(
            code: 'NEW30',
            description:
                'Get 30% Cashback on your first order 200 Apply Code to Avail. Hurry up!\n\nTearms & conditions\ncoupons code can be only applied once in 2hrs\ncashback will be credited in the form of scrartch\ncard into bank account within 24 hrs',
          ),
        ]);
      });
    });
  }

  void applyCoupon(Coupon coupon) {
    Get.back(result: coupon);
  }
}
