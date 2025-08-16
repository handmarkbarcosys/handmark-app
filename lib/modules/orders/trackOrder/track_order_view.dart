import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/modules/orders/trackOrder/view/track_order_status_widget.dart';
import '../../../helpers/helper.dart';
import '../../home/homeView/sections/home_trending.dart';
import 'track_order_controller.dart';

class TrackOrderView extends GetView<TrackOrderController> {
  const TrackOrderView({Key? key}) : super(key: key);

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
                'Track Order',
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

      return _buildTrackOrderDetailsPage();
    });
  }

  Widget _buildTrackOrderDetailsPage() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppValues.p24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOrderProductCard(),
            _buildOrderDetailsCard(),
            const SizedBox(height: AppValues.p5),
            _buildOrderStatusCard(),
            const SizedBox(height: AppValues.p25),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderProductCard() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppValues.p20),
      padding: const EdgeInsets.symmetric(vertical: AppValues.p15),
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
          _buildOrderProduct(),
        ],
      ),
    );
  }

  Widget _buildOrderDetailsCard() {
    return Container(
        // margin: EdgeInsets.symmetric(vertical: AppValues.p13),
        child: Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: AppValues.p8),
          child: Container(
            color: AppColors.neutralGrey200,
            height: 0.5,
          ),
        ),
        const SizedBox(height: AppValues.p10),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Order Details',
            style: AppTextStyle.interFont(
              AppValues.f16,
              color: AppColors.text,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: AppValues.p9),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Expected Delivery Date',
              style: AppTextStyle.interFont(
                AppValues.f14,
                color: AppColors.hex653B3B,
              ),
            ),
            Text(
              '03 Jun 2025',
              style: AppTextStyle.interFont(
                AppValues.f14,
                color: AppColors.text,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppValues.p5),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Tracking ID',
              style: AppTextStyle.interFont(
                AppValues.f14,
                color: AppColors.hex653B3B,
              ),
            ),
            Text(
              'TRK45215556',
              style: AppTextStyle.interFont(
                AppValues.f14,
                color: AppColors.text,
              ),
            ),
          ],
        ),
        Container(
          padding: EdgeInsets.symmetric(vertical: AppValues.p8),
          child: Container(
            color: AppColors.neutralGrey200,
            height: 0.5,
          ),
        ),
      ],
    ));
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

  Widget _buildOrderStatusCard() {
    return Container(

        // margin: EdgeInsets.symmetric(vertical: AppValues.p13),
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Align(
        //   alignment: Alignment.centerLeft,
        //   child:
        Text(
          'Order Status',
          style: AppTextStyle.interFont(
            AppValues.f16,
            color: AppColors.text,
            fontWeight: FontWeight.w600,
          ),
        ),
        // ),

        TrackOrderStatusScreen(),
      ],
    ));
  }
}
