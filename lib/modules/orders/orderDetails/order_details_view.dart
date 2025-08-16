import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/app_pages.dart';
import 'package:handmark_customer_app/app_routes.dart';
import 'package:handmark_customer_app/helpers/app_values.dart';

import '../../../helpers/helper.dart';
import '../../home/homeView/sections/home_trending.dart';
import '../orderList/view/order_card.dart';
import 'order_details_controller.dart';

class OrderDetailsView extends GetView<OrderDetailsController> {
  const OrderDetailsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.secondaryColour,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          padding: EdgeInsets.only(left: AppValues.p20),
          iconSize: AppValues.f36,
          icon: Image.asset(AppAssets.backArrow),
          onPressed: () => Get.back(),
        ),
        title: SizedBox(
          height: 30,
          child: Row(
            children: [
              SizedBox(
                width: 12,
              ),
              Text(
                'Order Details',
                style: AppTextStyle.interFont(
                  AppValues.f16,
                  color: AppColors.textPrimaryColor,
                  fontWeight: FontWeight.w600,
                ),
              )
            ],
          ),
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: AppValues.p24),
            child: Center(
              child: OutlinedButton(
                onPressed: () {
                  // Your onTap logic
                },
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: AppValues.p5),
                  minimumSize:
                      Size(0, AppValues.r27), // Sets the minimum height
                  side: BorderSide(color: AppColors.primaryThemeColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppValues.r5),
                  ),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: AppSvg.orderHelp,
                    ),
                    Text(
                      'Help',
                      style: AppTextStyle.interFont(
                        AppValues.f12,
                        color: AppColors.hex653B3B,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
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

      return _buildOrderDetailsPage();
    });
  }

  Widget _buildOrderDetailsPage() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppValues.p24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOrderId(),
            _buildOrderStatusWithDate(),
            const SizedBox(height: AppValues.p25),

            _buildRatingOrder(
              onTap: () {
                Get.toNamed(AppRoutes.writeReview);
              },
            ),
            const SizedBox(height: AppValues.p25),

            _buildOrderActions(
                labelName: 'Track Order',
                onTap: () {
                  Get.toNamed(AppRoutes.trackOrder);
                }),
            const SizedBox(height: AppValues.p25),

            _buildOrderActions(
                labelName: 'Return Order',
                onTap: () {
                  Get.toNamed(AppRoutes.trackOrder);
                }),

            const SizedBox(height: AppValues.p25),

            _buildOrderActions(
                labelName: 'Exchange Order',
                onTap: () {
                  Get.toNamed(AppRoutes.trackOrder);
                }),

            const SizedBox(height: AppValues.p25),

            HomeTrending(
              sectionTitle: "You may like",
            ),
            const SizedBox(height: AppValues.p25),

            // Expanded(
            //   child: ListView.builder(
            //     padding: const EdgeInsets.symmetric(horizontal: AppValues.p24),
            //     itemCount: 5,
            //     itemBuilder: (context, index) {
            //       return const OrderCard();
            //     },
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderId() {
    return Container(
      height: AppValues.p46,
      margin: EdgeInsets.symmetric(vertical: AppValues.p13),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'ORDER ID: 12336525965',
            style: AppTextStyle.interFont(
              AppValues.f14,
              color: AppColors.primaryThemeColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          // Spacer(),
          // Use TextButton for a cleaner and more flexible layout
          TextButton(
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero, // Remove default padding
              minimumSize: Size.zero, // Make button size fit content
              tapTargetSize:
                  MaterialTapTargetSize.shrinkWrap, // Shrink tap target
            ),
            onPressed: () {
              // Your copy logic
              Get.snackbar("Copied", "Order ID copied to clipboard");
            },
            child: Row(
              mainAxisSize: MainAxisSize.min, // Ensure Row takes minimal space
              children: [
                Icon(
                  Icons.copy,
                  size: 18,
                  color: AppColors.hexBDBDBD,
                ),
                SizedBox(
                  width: AppValues.p4,
                ),
                Text(
                  'Copy',
                  style: AppTextStyle.interFont(
                    AppValues.f12,
                    color: AppColors.hexBDBDBD,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderStatusWithDate() {
    return Container(
      // margin: EdgeInsets.symmetric(horizontal: AppValues.p15),
      // padding: const EdgeInsets.symmetric(
      // horizontal: AppValues.p12, vertical: AppValues.p10),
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
          Container(
            padding: EdgeInsets.symmetric(horizontal: AppValues.p17),
            height: AppValues.p51,
            decoration: BoxDecoration(
              color: AppColors.hexEFF6FF,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppValues.r8),
                  topRight: Radius.circular(AppValues.r8)),
              // boxShadow: [
              //   BoxShadow(
              //     color: AppColors.hex4B5563.withOpacity(0.06),
              //     blurRadius: AppValues.p16,
              //     offset: Offset(0, AppValues.p8),
              //   ),
              // ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order Received',
                  style: AppTextStyle.interFont(
                    AppValues.f16,
                    color: AppColors.text,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  '21 Apr 2025',
                  style: AppTextStyle.interFont(
                    AppValues.f14,
                    color: AppColors.text,
                  ),
                ),
              ],
            ),
          ),

          /// Product Info Row
          _buildOrderProduct(),
          _buildOrderProduct(),
        ],
      ),
    );
  }

  Widget _buildOrderProduct() {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppValues.p12, vertical: AppValues.p12),
      child: Row(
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
                          color: AppColors.text, fontWeight: FontWeight.w600),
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
                          color: AppColors.text, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
          ),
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
        // margin: EdgeInsets.symmetric(vertical: AppValues.p25),
        // height: AppValues.p55,
        padding: const EdgeInsets.symmetric(
          horizontal: AppValues.p12,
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
                const SizedBox(width: AppValues.p18),
                Image.asset(
                  AppAssets.orderReceivedLogo,
                  width: AppValues.p28,
                  fit: BoxFit.fitWidth,
                ),
                // const Icon(Icons.local_shipping, color: Colors.blue),
                const SizedBox(width: AppValues.p7),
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

  Widget _buildRatingOrder({required VoidCallback onTap}) {
    return GestureDetector(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppValues.p22,
          vertical: AppValues.p25,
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
            Text(
              'Rate Order',
              style: AppTextStyle.interFont(
                AppValues.f16,
                color: AppColors.text,
                fontWeight: FontWeight.w500,
              ),
            ),

            SizedBox(
              height: AppValues.p7,
            ),

            Row(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(5, (index) {
                    return Padding(
                      padding: EdgeInsets.only(right: AppValues.p11),
                      child: AppSvg.ratingStarUnfill,
                    );
                  }),
                ),
                Spacer()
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
}
