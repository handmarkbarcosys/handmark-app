import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/models/cart_product.dart';

import '../../../helpers/app_common_app_bar.dart';
import '../../../helpers/helper.dart';
import 'my_cart_controller.dart';

class MyCartView extends GetView<MyCartController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const CommonBackButtonAppBar(title: 'My Cart'),
        body: _buildBody(),
        bottomNavigationBar: _buildBottoNavigationBar());
  }

  Widget _buildBody() {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(
          child: CircularProgressIndicator(
            color: AppColors.primaryThemeColor,
          ),
        );
      }

      if (controller.cartItems.isEmpty) {
        return _buildEmptyState();
      }

      return SingleChildScrollView(
        padding: EdgeInsets.symmetric(
            horizontal: AppValues.p24, vertical: AppValues.p7),
        child: Column(
          children: [
            _buildDeliverAddressCard(),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: controller.cartItems.length,
              itemBuilder: (context, index) {
                final product = controller.cartItems[index];
                return _buildProductListCard(product);
              },
            ),
            SizedBox(
              height: AppValues.p10,
            ),
            _buildCouponApplied(),
            // _buildOrderActions(
            //   labelName: 'Apply Coupon',
            //   onTap: controller.openCouponList,
            // ),
            _buildPriceDetails(),
            SizedBox(
              height: AppValues.p20,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppValues.p25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Bell icon with vibration lines
            // AppSvg.noNotifications,
            Image.asset(
              AppAssets.noOrdersFound,
              width: AppValues.p176,
              fit: BoxFit.fitWidth,
            ),
            SizedBox(height: AppValues.p24),
            Text(
              'No Products Found!',
              style: AppTextStyle.interFont(AppValues.f24,
                  color: AppColors.textPrimaryColor,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(height: AppValues.p11),
            Text(
              'Currently you do not have any products in cart. when you\nadd something. It will appear here',
              textAlign: TextAlign.center,
              style: AppTextStyle.interFont(
                AppValues.f14,
                color: AppColors.hex696969,
              ),
            ),
            SizedBox(height: AppValues.p56),
            _buildExploreButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildExploreButton() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
      // width: size.width * 0.5,
      height: AppValues.p50,
      child: ElevatedButton(
        onPressed: controller.exploreProducts,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryThemeColor,
          foregroundColor: AppColors.whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppValues.r25),
          ),
          elevation: 0,
        ),
        child: Text(
          'Start Shopping',
          style: AppTextStyle.interFont(
            AppValues.f16,
            color: AppColors.whiteColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildBottoNavigationBar() {
    return Obx(() {
      if (controller.isLoading.value || controller.cartItems.isEmpty) {
        return const SizedBox.shrink(); // Empty widget
      }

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
              onPressed: controller.continueToPaymentTapped,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryThemeColor,
                padding: const EdgeInsets.symmetric(horizontal: 43),
                minimumSize: const Size(0, 48), // ✅ Fixed height
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Continue',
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
    });
  }

  Widget _buildDeliverAddressCard() {
    return Container(
      margin: EdgeInsets.only(top: AppValues.p15, bottom: AppValues.p5),
      padding: const EdgeInsets.symmetric(horizontal: AppValues.p15),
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
          Padding(
            padding: EdgeInsets.symmetric(vertical: AppValues.p16),
            child: Text(
              'Deliver to',
              style: AppTextStyle.interFont(
                AppValues.f14,
                color: AppColors.textPrimaryColor,
              ),
            ),
          ),
          Container(
            color: AppColors.neutralGrey200,
            height: 0.5,
          ),
          const SizedBox(
            height: AppValues.p15,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nikhil Anand',
                    style: AppTextStyle.interFont(
                      AppValues.f16,
                      color: AppColors.text,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: AppValues.p3),
                  Text(
                    'B-9, Bussiness Park , Road New Ashok Nagar- 110096',
                    style: AppTextStyle.interFont(
                      AppValues.f14,
                      color: AppColors.hex696969,
                    ),
                  ),
                ],
              )),

              //Change Button
              GestureDetector(
                child: Container(
                  height: AppValues.p32,
                  padding: EdgeInsets.symmetric(horizontal: AppValues.p16),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppValues.p4),
                      border: Border.all(
                          color: AppColors.primaryThemeColor, width: 1)),
                  child: Center(
                    child: Text(
                      'Change',
                      style: AppTextStyle.interFont(
                        AppValues.f12,
                        color: AppColors.primaryThemeColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                onTap: () => controller.chooseAddressList(),
              ),
            ],
          ),
          const SizedBox(height: AppValues.p20),
        ],
      ),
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
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          height: AppValues.p25,
                          padding:
                              EdgeInsets.symmetric(horizontal: AppValues.p8),
                          decoration: BoxDecoration(
                            color: AppColors.hexF3F4F6,
                            borderRadius: BorderRadius.circular(AppValues.p4),
                          ),
                          child: Row(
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
                                product.size,
                                style: AppTextStyle.interFont(AppValues.f12,
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w600),
                              ),
                              SizedBox(
                                width: AppValues.p25,
                                child: Center(
                                  child: AppSvg.cartSizeDropDown,
                                ),
                              )
                            ],
                          ),
                        ),
                        const SizedBox(width: AppValues.p17),
                        Container(
                          height: AppValues.p25,
                          padding:
                              EdgeInsets.symmetric(horizontal: AppValues.p8),
                          decoration: BoxDecoration(
                            color: AppColors.hexF3F4F6,
                            borderRadius: BorderRadius.circular(AppValues.p4),
                          ),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () =>
                                    controller.decreaseQuantity(product),
                                child: Container(
                                  color: Colors.transparent,
                                  width: AppValues.p34,
                                  height: AppValues.p25,
                                  child: Center(
                                    child: AppSvg.cartMminus,
                                  ),
                                ),
                              ),
                              // Display quantity
                              // Set a fixed width for the quantity text to prevent jumping
                              SizedBox(
                                width: AppValues
                                    .p25, // Adjust this value as needed
                                child: Center(
                                  child: Obx(
                                    () => Text(
                                      '${product.quantity.value.toString().padLeft(2, '0')}',
                                      style: AppTextStyle.interFont(
                                        AppValues.f12,
                                        color: AppColors.text,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              // Text(
                              //   '01',
                              //   style: AppTextStyle.interFont(
                              //     AppValues.f12,
                              //     color: AppColors.neutralGrey400,
                              //   ),
                              // ),
                              GestureDetector(
                                onTap: () =>
                                    controller.increaseQuantity(product),
                                child: Container(
                                  color: Colors.transparent,
                                  width: AppValues.p34,
                                  height: AppValues.p25,
                                  child: Center(
                                    child: AppSvg.cartPlus,
                                  ),
                                ),
                              ),
                            ],
                          ),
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
          GestureDetector(
            onTap: () => controller.showRemoveProductDialog(product),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: AppValues.p10),
              height: AppValues.p50,
              child: Row(
                children: [
                  Row(
                    children: [
                      AppSvg.cartReomveProduct,
                      SizedBox(
                        width: 9.0,
                      ),
                      Text(
                        'Remove',
                        style: AppTextStyle.interFont(
                          AppValues.f14,
                          color: AppColors.hexEE4D2D,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      // Spacer()
                    ],
                  ),
                  Spacer()
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildOrderActions({
    required String labelName,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      child: Container(
        margin: EdgeInsets.symmetric(vertical: AppValues.p8),
        // height: AppValues.p55,
        padding: const EdgeInsets.symmetric(
          horizontal: AppValues.p15,
          vertical: AppValues.p13,
        ),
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
                // const SizedBox(width: AppValues.p18),
                Image.asset(
                  AppAssets.cartApplyCoupon,
                  width: AppValues.p30,
                  fit: BoxFit.fitWidth,
                ),
                // const Icon(Icons.local_shipping, color: Colors.blue),
                const SizedBox(width: AppValues.p11),
                Text(
                  labelName,
                  style: AppTextStyle.interFont(
                    AppValues.f16,
                    color: AppColors.text,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                Spacer(),
                const Padding(
                    padding: EdgeInsets.only(right: AppValues.p12),
                    child: Icon(Icons.arrow_forward_ios_rounded, size: 16)),
              ],
            ),
            // SizedBox(
            //   height: AppValues.p15,
            // )
          ],
        ),
      ),
      onTap: onTap,
    );
  }

  Widget _buildCouponApplied() {
    return Obx(() {
      if (controller.appliedCoupon.value == null) {
        return _buildOrderActions(
          labelName: 'Apply Coupon',
          onTap: controller.openCouponList,
        );
      }
      return Container(
        margin: EdgeInsets.symmetric(vertical: AppValues.p8),
        padding: const EdgeInsets.symmetric(horizontal: AppValues.p15),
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
            Padding(
              padding: EdgeInsets.symmetric(vertical: AppValues.p16),
              child: Text(
                'Coupon Applied',
                style: AppTextStyle.interFont(
                  AppValues.f16,
                  color: AppColors.text,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  controller.appliedCoupon.value?.code ?? '',
                  style: AppTextStyle.interFont(
                    AppValues.f14,
                    color: AppColors.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                IconButton(
                    onPressed: controller.removeCoupon,
                    iconSize: AppValues.p40,
                    icon: Icon(
                      Icons.cancel_outlined,
                      color: AppColors.hex696969,
                      size: AppValues.p18,
                    )),
              ],
            ),
            Text(
              controller.appliedCoupon.value?.description ?? '',
              maxLines: 2,
              overflow: TextOverflow.fade,
              style: AppTextStyle.interFont(
                AppValues.f12,
                color: AppColors.hex696969,
              ),
            ),
            const SizedBox(height: AppValues.p20),
          ],
        ),
      );
    });
  }

  Widget _buildPriceDetails() {
    return Container(
      margin: EdgeInsets.only(top: AppValues.p8, bottom: AppValues.p5),
      padding: const EdgeInsets.symmetric(horizontal: AppValues.p15),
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
          Padding(
            padding: EdgeInsets.symmetric(vertical: AppValues.p16),
            child: Text(
              'Price Details',
              style: AppTextStyle.interFont(
                AppValues.f16,
                color: AppColors.text,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          _buildCartPriceWith(
              labelNamme: 'Total Price',
              price: '₹${controller.totalPrice.toStringAsFixed(2)}'),
          _buildCartPriceWith(
              labelNamme: 'Discount',
              price: '- ₹${controller.discount.toStringAsFixed(2)}'),
          _buildCartPriceWith(
              labelNamme: 'Delivery fee',
              price: '₹${controller.deliveryCharges.toStringAsFixed(2)}'),
          Container(
            margin: EdgeInsets.symmetric(vertical: AppValues.p5),
            color: AppColors.neutralGrey200,
            height: 0.5,
          ),
          _buildCartPriceWith(
              labelNamme: 'Total Amount',
              price:
                  '₹${controller.totalAmountAfterDiscount.toStringAsFixed(2)}',
              isTotal: true),
          const SizedBox(height: AppValues.p20),
        ],
      ),
    );
  }

  Widget _buildCartPriceWith(
      {required String labelNamme,
      required String price,
      bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppValues.p3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            labelNamme,
            style: AppTextStyle.interFont(
              AppValues.f14,
              color: AppColors.text,
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
          Text(
            price,
            style: AppTextStyle.interFont(
              AppValues.f14,
              color: AppColors.text,
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
            ),
          )
        ],
      ),
    );
  }
}
