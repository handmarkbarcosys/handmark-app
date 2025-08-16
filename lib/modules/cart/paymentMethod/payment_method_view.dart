import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../helpers/app_common_app_bar.dart';
import '../../../helpers/helper.dart';
import 'payment_method_controller.dart';

class PaymentMethodView extends GetView<PaymentMethodController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonBackButtonAppBar(title: 'Payment Method'),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
            horizontal: AppValues.p24, vertical: AppValues.p30),
        child: // In your PaymentMethodView's build method
            Column(
          children: [
            _buildOrderActions(
                image: AppAssets.creditPayment,
                labelName: 'Credit/Debit Card',
                onTap: () => controller
                    .didTapPaymentMethod(PaymentMethod.creditDebitCard),
                method: PaymentMethod.creditDebitCard),
            _buildOrderActions(
                image: AppAssets.netBankingPayment,
                labelName: 'NetBanking',
                onTap: () =>
                    controller.didTapPaymentMethod(PaymentMethod.netBanking),
                method: PaymentMethod.netBanking),
            _buildOrderActions(
                image: AppAssets.walletPayment,
                labelName: 'Wallet',
                walletBalance:
                    'Balance : ₹${controller.walletBalance.toStringAsFixed(2)}',
                onTap: () =>
                    controller.didTapPaymentMethod(PaymentMethod.wallet),
                method: PaymentMethod.wallet),
            _buildOrderActions(
                image: AppAssets.codPayment,
                labelName: 'Cash On Delivery',
                onTap: () => controller
                    .didTapPaymentMethod(PaymentMethod.cashOnDelivery),
                method: PaymentMethod.cashOnDelivery),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottoNavigationBar(),
    );
  }

  Widget _buildBottoNavigationBar() {
    // return Obx(() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppValues.p24,
        vertical: AppValues.p10,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 2,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Removed Expanded, used mainAxisSize.min
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total Amount',
                style: AppTextStyle.interFont(
                  AppValues.f14,
                  color: AppColors.hex696969,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: AppValues.p6),
              Obx(() => Text(
                    '₹${controller.totalAmountAfterDiscount.toStringAsFixed(2)}', // Use product data
                    style: AppTextStyle.interFont(
                      AppValues.f20,
                      color: AppColors.text,
                      fontWeight: FontWeight.w600,
                    ),
                  )),
            ],
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: controller.didTapMakePayment,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryThemeColor,
              padding: const EdgeInsets.symmetric(horizontal: 43),
              minimumSize: const Size(0, 48), // ✅ Fixed height
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Place Order',
              style: AppTextStyle.interFont(
                AppValues.f14,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
    // });
  }

// Add a parameter to the _buildOrderActions function to take the payment method
  Widget _buildOrderActions({
    required String image,
    required String labelName,
    String walletBalance = '',
    required VoidCallback onTap,
    required PaymentMethod method, // Pass the method here
  }) {
    return Obx(() {
      final isSelected = controller.selectedMethod.value == method;
      final isWalletSelected = controller.isWalletSelected.value;

      // Determine if this item should be highlighted
      bool isHighlighted = false;
      if (method == PaymentMethod.wallet) {
        isHighlighted = isWalletSelected;
      } else {
        isHighlighted = controller.selectedMethod.value == method;
      }

      return GestureDetector(
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.symmetric(vertical: AppValues.p8),
          padding: const EdgeInsets.symmetric(
            horizontal: AppValues.p15,
            vertical: AppValues.p20,
          ),
          decoration: BoxDecoration(
            // color: AppColors.whiteColor,
            color: !controller.isEnablePaymentMmethod(method)
                ? AppColors.primaryThemeColor.withOpacity(0.1)
                : Colors.white,
            borderRadius: BorderRadius.circular(AppValues.p8),
            border: Border.all(
              color: isHighlighted
                  ? AppColors.primaryThemeColor
                  : Colors.transparent,
              width: 0.5,
            ),
            boxShadow: [
              BoxShadow(
                // color: Colors.black.withOpacity(0.06),
                color: isHighlighted
                    ? AppColors.primaryThemeColor.withOpacity(0.1)
                    : Colors.black.withOpacity(0.06),
                blurRadius: 16,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(
                    image,
                    width: AppValues.p30,
                    fit: BoxFit.fitWidth,
                  ),
                  const SizedBox(width: AppValues.p11),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        labelName,
                        style: AppTextStyle.interFont(
                          AppValues.f16,
                          color: AppColors.text,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Visibility(
                        visible: walletBalance.isNotEmpty,
                        child: Text(
                          walletBalance,
                          style: AppTextStyle.interFont(
                            AppValues.f12,
                            color: AppColors.primaryThemeColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  if (isHighlighted)
                    Padding(
                      padding: EdgeInsets.only(right: AppValues.p12),
                      child: Icon(Icons.check_circle,
                          size: 24, color: AppColors.primaryThemeColor),
                    ),
                  if (!isHighlighted)
                    Padding(
                      padding: EdgeInsets.only(right: AppValues.p12),
                      child: Icon(Icons.radio_button_unchecked,
                          size: 24, color: AppColors.neutralGrey700),
                    ),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
}
