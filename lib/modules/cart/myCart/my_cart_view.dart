import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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

      return SingleChildScrollView(
        padding: EdgeInsets.symmetric(
            horizontal: AppValues.p24, vertical: AppValues.p7),
        child: Column(
          children: [
            _buildDeliverAddressCard(),
            _buildProductListCard(),
            _buildProductListCard(),
            _buildOrderActions(
              labelName: 'Apply Coupon',
              onTap: () {},
            ),
            _buildPriceDetails(),
            SizedBox(
              height: AppValues.p20,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildBottoNavigationBar() {
    return Obx(() {
      if (controller.isLoading.value) {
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
                Text(
                  '₹2,599',
                  style: AppTextStyle.interFont(
                    AppValues.f20,
                    color: AppColors.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                print("Buy Now tapped");
              },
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
                onTap: () {
                  print("Change Address Tapped");
                },
              ),
            ],
          ),
          const SizedBox(height: AppValues.p20),
        ],
      ),
    );
  }

  Widget _buildProductListCard() {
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
                      'Men Block Print Regular Fit Shirt with Patch Pocket',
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
                          '₹2,699.00',
                          style: AppTextStyle.interFont(
                            AppValues.f14,
                            color: AppColors.text,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: AppValues.p7),
                        Text(
                          '₹40.25',
                          style: AppTextStyle.interFont(
                            AppValues.f10,
                            color: AppColors.neutralGrey400,
                            fontWeight: FontWeight.w500,
                          ).copyWith(decoration: TextDecoration.lineThrough),
                        ),
                        const SizedBox(width: AppValues.p5),
                        Text(
                          '15% OFF',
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
                                'L',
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
                              SizedBox(
                                width: AppValues.p34,
                                child: Center(
                                  child: AppSvg.cartMminus,
                                ),
                              ),
                              Text(
                                '01',
                                style: AppTextStyle.interFont(
                                  AppValues.f12,
                                  color: AppColors.neutralGrey400,
                                ),
                              ),
                              SizedBox(
                                width: AppValues.p34,
                                child: Center(
                                  child: AppSvg.cartPlus,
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
            onTap: () {
              // Get.toNamed(AppRoutes.reviewsList);
            },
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
          _buildCartPriceWith(labelNamme: 'Total Price', price: '₹2,699.00'),
          _buildCartPriceWith(labelNamme: 'Discount ', price: '- ₹120'),
          _buildCartPriceWith(labelNamme: 'Delivery fee', price: '₹20'),
          Container(
            margin: EdgeInsets.symmetric(vertical: AppValues.p5),
            color: AppColors.neutralGrey200,
            height: 0.5,
          ),
          _buildCartPriceWith(
              labelNamme: 'Total Amount', price: '₹2,599.00', isTotal: true),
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
