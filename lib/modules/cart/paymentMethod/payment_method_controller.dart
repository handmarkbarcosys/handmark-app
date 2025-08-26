import 'package:get/get.dart';
import 'package:handmark_customer_app/app_routes.dart';
import '../../../base/base_controller.dart';

enum PaymentMethod {
  creditDebitCard,
  netBanking,
  wallet,
  cashOnDelivery,
}

class PaymentMethodController extends BaseController {
  final RxBool isLoading = false.obs;
  RxDouble totalAmountAfterDiscount = 0.0.obs;
  RxDouble walletBalance = 0.0.obs;

  // Track the user's primary selected payment method
  final Rx<PaymentMethod?> selectedMethod = Rx<PaymentMethod?>(null);

  // Track if the wallet is also selected as a secondary method
  final RxBool isWalletSelected = false.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    final arg = Get.arguments;
    if (arg is double) {
      totalAmountAfterDiscount.value = arg;
      walletBalance.value = arg / 2;
    }
  }

  // A generic method to handle all taps
  void didTapPaymentMethod(PaymentMethod method) {
    if (method == PaymentMethod.wallet) {
      if (walletBalance.value > 0) {
        isWalletSelected.toggle();
      } else {
        isWalletSelected.value = false;
      }
    } else {
      if (selectedMethod.value == method) {
        selectedMethod.value = null;
      } else {
        if (isWalletSelected.value &&
            walletBalance.value >= totalAmountAfterDiscount.value) {
          isWalletSelected.value = false;
        }
        selectedMethod.value = method;
      }
      // if (isWalletSelected.value &&
      //     totalAmountAfterDiscount.value >= walletBalance.value) {
      //   selectedMethod.value = method;
      // } else {
      //     selectedMethod.value = method;
      //   isWalletSelected.value = false;
      // }
    }
    update(); // Force UI update
  }

  bool isEnablePaymentMmethod(PaymentMethod method) {
    if (method == PaymentMethod.wallet && walletBalance.value == 0) {
      return false;
    }
    return true;
  }

  void didTapMakePayment() {
    if (isWalletSelected.value) {
      if (totalAmountAfterDiscount.value <= walletBalance.value) {
        // Only wallet is selected, and it can cover the full amount
        print('Making full payment with Wallet');
      } else {
        // Wallet balance is less than total amount, so another payment method must be selected
        if (selectedMethod.value == null) {
          Get.snackbar('Error',
              'Wallet balance is not enough. Please select another payment method.');
          return;
        } else {
          print(
              'Making partial payment with Wallet and ${selectedMethod.value}');
        }
      }
    } else {
      if (selectedMethod.value == null) {
        Get.snackbar('Error', 'Please select a payment method.');
        return;
      } else {
        // Wallet is not selected, only one payment method should be chosen
        print('Making payment with ${selectedMethod.value}');
      }
    }
    Get.toNamed(AppRoutes.orderPlaced);
  }
}
