import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/models/coupon.dart';

import '../../../helpers/app_common_app_bar.dart';
import '../../../helpers/helper.dart';
import '../../orders/orderList/view/order_card.dart';
import 'coupons_list_controller.dart';

class CouponsListView extends GetView<CouponsListController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonBackButtonAppBar(title: 'Apply Coupon'),
      body: _buildBody(),
    );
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

      if (controller.coupons.isEmpty) {
        return _buildEmptyState();
      }

      return _buildCouponsList();
    });
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppValues.p25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AppAssets.noCoupons,
              width: AppValues.p176,
              fit: BoxFit.fitWidth,
            ),
            SizedBox(height: AppValues.p64),
            Text(
              'No coupons found !',
              style: AppTextStyle.interFont(AppValues.f24,
                  color: AppColors.textPrimaryColor,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(height: AppValues.p10),
          ],
        ),
      ),
    );
  }

  Widget _buildCouponsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: AppValues.p46,
          margin: EdgeInsets.symmetric(
              horizontal: AppValues.p24, vertical: AppValues.p15),
          // color: AppColors.hexF4F4F4,
          child: TextField(
            style: AppTextStyle.interFont(AppValues.f12,
                color: AppColors.primaryThemeColor),
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.hexF4F4F4,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              prefixIcon: const SizedBox(
                  width: AppValues.p46,
                  child: Center(child: Icon(Icons.search))),
              // prefixIconConstraints:
              //     BoxConstraints.expand(width: AppValues.p46),
              hintText: 'Search',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppValues.p23),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: AppValues.p24),
            itemCount: controller.coupons.length,
            itemBuilder: (context, index) {
              return _buildCouponCard(controller.coupons[index]);
            },
          ),
        ),
      ],
    );
  }

  // Widget _buildSearchBar() {
  //   return Container(
  //     decoration: BoxDecoration(
  //       color: AppColors.lightGrey,
  //       borderRadius: BorderRadius.circular(AppValues.p8),
  //     ),
  //     padding: const EdgeInsets.symmetric(horizontal: AppValues.p16),
  //     child: const TextField(
  //       decoration: InputDecoration(
  //         hintText: 'Search Coupon',
  //         hintStyle: TextStyle(color: AppColors.neutralGrey400),
  //         prefixIcon: Icon(Icons.search, color: AppColors.neutralGrey400),
  //         border: InputBorder.none,
  //         contentPadding: EdgeInsets.symmetric(vertical: AppValues.p12),
  //       ),
  //     ),
  //   );
  // }

  Widget _buildCouponCard(Coupon coupon) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppValues.p16),
      padding: const EdgeInsets.symmetric(
          horizontal: AppValues.p24, vertical: AppValues.p24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppValues.p12),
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
            padding: const EdgeInsets.symmetric(vertical: AppValues.p12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  coupon.code,
                  style: AppTextStyle.interFont(
                    AppValues.f16,
                    color: AppColors.primaryThemeColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                OutlinedButton(
                  onPressed: () => controller.applyCoupon(coupon),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                        color: AppColors.primaryThemeColor, width: 1.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppValues.p4),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: AppValues.p16),
                  ),
                  child: Text(
                    'Apply',
                    style: AppTextStyle.interFont(
                      AppValues.f12,
                      color: AppColors.primaryThemeColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                // GestureDetector(
                //   child: Container(
                //     height: AppValues.p32,
                //     padding: EdgeInsets.symmetric(horizontal: AppValues.p16),
                //     decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(AppValues.p4),
                //         border: Border.all(
                //             color: AppColors.primaryThemeColor, width: 1)),
                //     child: Center(
                //       child: Text(
                //         'Apply',
                //         style: AppTextStyle.interFont(
                //           AppValues.f12,
                //           color: AppColors.primaryThemeColor,
                //           fontWeight: FontWeight.w500,
                //         ),
                //       ),
                //     ),
                //   ),
                //   onTap: () {
                //     print("Change Address Tapped");
                //   },
                // ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(vertical: AppValues.p10),
            color: AppColors.neutralGrey200,
            height: 0.5,
          ),
          const SizedBox(height: AppValues.p16),
          Obx(() => Text(
                coupon.description,
                maxLines: coupon.isExpanded.value ? null : 2,
                overflow: TextOverflow.fade,
                style: AppTextStyle.interFont(
                  AppValues.f12,
                  color: AppColors.hex696969,
                ),
              )),
          // Text(
          //   coupon.description,
          //   maxLines: coupon.isExpanded.value ? null : 2,
          //   overflow: TextOverflow.fade,
          //   style: AppTextStyle.interFont(
          //     AppValues.f12,
          //     color: AppColors.hex696969,
          //   ),
          // ),
          const SizedBox(height: AppValues.p8),
          if (coupon.description.split('\n').length > 2)
            Obx(
              () => TextButton(
                onPressed: () {
                  coupon.isExpanded.toggle();
                },
                child: Text(
                  coupon.isExpanded.value ? 'View Less' : 'View More',
                  style: AppTextStyle.interFont(
                    AppValues.f12,
                    color: AppColors.primaryThemeColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
