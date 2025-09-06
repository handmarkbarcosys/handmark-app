import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

import '../../../models/cart_product.dart';
import 'order_placed_controller.dart';

class OrderPlacedView extends GetView<OrderPlacedController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: SafeArea(
          child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
              child: Column(
                children: [
                  _buildThankYouCard(),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(vertical: AppValues.p28),
                    itemCount: controller.cartItems.length,
                    itemBuilder: (context, index) {
                      final product = controller.cartItems[index];
                      return _buildProductListCard(product);
                    },
                  ),
                  _buildDeliverAddressCard(),
                  _buildTotalPaymmentCard(),
                  SizedBox(
                    height: AppValues.p10,
                  ),
                ],
              ),
            ),
          ),
          _buildBottommNavigationBar()
        ],
      )),
      // bottomNavigationBar: _buildBottommNavigationBar(),
    );
  }

  // Your button widget remains the same
  Widget _buildBottommNavigationBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Column(
        // mainAxisSize:
        //     MainAxisSize.min, // Prevents the column from taking full height
        children: [
          // Track Order Button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: controller.didTapTrackOrder,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8B6C3F),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Track Order',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Continue shopping Button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton(
              onPressed: controller.didTapContinueShopping,
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF8B6C3F),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                side: const BorderSide(
                  color: Color(0xFF8B6C3F),
                  width: 1,
                ),
                elevation: 0,
              ),
              child: const Text(
                'Continue shopping',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThankYouCard() {
    return Column(
      children: [
        SizedBox(
          height: AppValues.p10,
        ),
        Image.asset(
          AppAssets.orderPlacedThankYou,
          width: AppValues.p75,
          fit: BoxFit.fitWidth,
        ),
        SizedBox(
          height: AppValues.p14,
        ),
        Text(
          'Thank You!',
          style: AppTextStyle.interFont(AppValues.f25,
              color: AppColors.primaryThemeColor, fontWeight: FontWeight.bold),
        ),
        SizedBox(
          height: AppValues.p5,
        ),
        Text(
          'Your order has been successfully placed. ',
          style:
              AppTextStyle.interFont(AppValues.f16, color: AppColors.hex696969),
        ),
      ],
    );
  }

  Widget _buildProductListCard(CartProduct product) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppValues.p8),
      padding: const EdgeInsets.symmetric(horizontal: AppValues.p12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppValues.p8),
        boxShadow: [
          BoxShadow(
            color: AppColors.hex4B5563.withOpacity(0.06),
            blurRadius: AppValues.p16,
            offset: Offset(0, AppValues.p8),
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            height: AppValues.p20,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: AppValues.p84,
                height: AppValues.p108,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    AppAssets.manCategory,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: AppValues.p14),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: AppTextStyle.interFont(
                        AppValues.f14,
                        color: AppColors.primaryThemeColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: AppValues.p11),
                    Row(
                      children: [
                        Text(
                          '₹${product.price.toStringAsFixed(2)}', // Use product data
                          style: AppTextStyle.interFont(
                            AppValues.f14,
                            color: AppColors.text,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: AppValues.p7),
                        Text(
                          '₹${product.originalPrice.toStringAsFixed(2)}', // Use product data
                          style: AppTextStyle.interFont(
                            AppValues.f10,
                            color: AppColors.neutralGrey400,
                            fontWeight: FontWeight.w500,
                          ).copyWith(decoration: TextDecoration.lineThrough),
                        ),
                        const SizedBox(width: AppValues.p5),
                        Text(
                          '${((1 - (product.price / product.originalPrice)) * 100).toStringAsFixed(0)}% OFF',
                          style: AppTextStyle.interFont(
                            AppValues.f10,
                            color: AppColors.primaryThemeColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppValues.p10),
                    Row(
                      children: [
                        Text(
                          'Size',
                          style: AppTextStyle.interFont(
                            AppValues.f12,
                            color: AppColors.neutralGrey400,
                          ),
                        ),
                        const SizedBox(width: AppValues.p7),
                        Text(
                          'L',
                          style: AppTextStyle.interFont(AppValues.f12,
                              color: AppColors.text,
                              fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(width: AppValues.p25),
                        Text(
                          'Qty',
                          style: AppTextStyle.interFont(
                            AppValues.f12,
                            color: AppColors.neutralGrey400,
                          ),
                        ),
                        const SizedBox(width: AppValues.p7),
                        Text(
                          '01',
                          style: AppTextStyle.interFont(AppValues.f12,
                              color: AppColors.text,
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(
            height: AppValues.p15,
          ),
          Container(
            color: AppColors.neutralGrey200,
            height: 0.5,
          ),
          SizedBox(
            height: AppValues.p40,
            width: double.infinity,
            child: TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              onPressed: () => controller.didTapViewDetailsProduct(product),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppValues.p15),
                child: Row(
                  children: [
                    Text(
                      'View Details',
                      style: AppTextStyle.interFont(
                        AppValues.f14,
                        color: AppColors.primaryThemeColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Spacer(),
                    Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliverAddressCard() {
    return Container(
      // margin: EdgeInsets.symmetric(horizontal: AppValues.p24),
      padding: const EdgeInsets.symmetric(
          vertical: AppValues.p10, horizontal: AppValues.p15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppValues.p8),
        boxShadow: [
          BoxShadow(
            color: AppColors.hex4B5563.withOpacity(0.06),
            blurRadius: AppValues.p16,
            offset: Offset(0, AppValues.p8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Deliver to',
                    style: AppTextStyle.interFont(
                      AppValues.f14,
                      color: AppColors.textPrimaryColor,
                    ),
                  ),
                  const SizedBox(height: AppValues.p3),
                  Text(
                    'New Ashok Nagar - 110096',
                    style: AppTextStyle.interFont(
                      AppValues.f14,
                      color: AppColors.text,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              )),
            ],
          ),
          const SizedBox(height: AppValues.p20),

          //Delivery Information
          _deliverInfoTile(
              AppSvg.productDetailGetItBuy, "Get it by Wed, May 06"),
          const SizedBox(height: AppValues.p15),

          _deliverInfoTile(AppSvg.productDetailCodAvailable, "COD Available"),
          const SizedBox(height: AppValues.p15),

          _deliverInfoTile(AppSvg.productDetailExchangeReturn,
              "30 Days Exchange / Return Available"),
        ],
      ),
    );
  }

  static Widget _deliverInfoTile(Widget icon, String title) {
    return Row(
      children: [
        icon,
        SizedBox(
          width: AppValues.p10,
        ),
        Text(
          title,
          style: AppTextStyle.interFont(
            AppValues.f14,
            color: AppColors.text,
          ),
        ),
      ],
    );
  }

  Widget _buildTotalPaymmentCard() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppValues.p27),
      padding: const EdgeInsets.symmetric(
          vertical: AppValues.p15, horizontal: AppValues.p15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppValues.p8),
        boxShadow: [
          BoxShadow(
            color: AppColors.hex4B5563.withOpacity(0.06),
            blurRadius: AppValues.p16,
            offset: Offset(0, AppValues.p8),
          ),
        ],
      ),
      child: Row(
        children: [
          Text(
            'Total Payable Amount',
            style: AppTextStyle.interFont(AppValues.f16,
                color: AppColors.textPrimaryColor, fontWeight: FontWeight.w500),
          ),
          Spacer(),
          Text(
            '₹2,699',
            style: AppTextStyle.interFont(
              AppValues.f16,
              color: AppColors.textPrimaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
