import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/app_pages.dart';
import 'package:handmark_customer_app/app_routes.dart';
import 'package:handmark_customer_app/modules/orders/orderList/view/order_filter_view.dart';
import '../../../helpers/helper.dart';
import 'orders_controller.dart';
import 'view/order_card.dart';

class OrdersView extends GetView<OrdersController> {
  final VoidCallback? onTapMenu;

  const OrdersView({Key? key, this.onTapMenu}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.secondaryColour,
        elevation: 0,
        scrolledUnderElevation: 0,
        // leading: IconButton(
        //   padding: EdgeInsets.only(left: AppValues.p20),
        //   iconSize: AppValues.f36,
        //   icon: Image.asset(AppAssets.backArrow),
        //   onPressed: () => Get.back(),
        // ),
        title: SizedBox(
          height: 30,
          child: Row(
            children: [
              GestureDetector(
                onTap: onTapMenu,
                child: AppSvg.homeMenu,
              ),
              SizedBox(
                width: 12,
              ),
              Text(
                'Order',
                style: AppTextStyle.interFont(
                  AppValues.f16,
                  color: AppColors.textPrimaryColor,
                  fontWeight: FontWeight.w600,
                ),
              )
            ],
          ),
        ),
        // title: Text(
        //   'Order',
        //   style: AppTextStyle.interFont(
        //     AppValues.f16,
        //     color: AppColors.textPrimaryColor,
        //     fontWeight: FontWeight.w600,
        //   ),
        // ),
        centerTitle: false,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: AppValues.p24),
            child: Center(
              child: OutlinedButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => OrderFilterBottomSheet(),
                  );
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
                    Text(
                      'Filter',
                      style: AppTextStyle.interFont(
                        AppValues.f12,
                        color: AppColors.hex653B3B,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: AppSvg.orderFilter,
                    ),
                  ],
                ),
              ),
            ),
          ),
          // GestureDetector(
          //   child: Container(
          //     height: AppValues.r27,
          //     padding: EdgeInsets.only(left: AppValues.p5),
          //     margin: EdgeInsets.only(right: AppValues.p24),
          //     decoration: BoxDecoration(
          //       borderRadius: BorderRadius.circular(AppValues.r5),
          //       border: Border.all(color: AppColors.primaryThemeColor),
          //     ),
          //     child: Row(
          //       children: [
          //         Text(
          //           'Filter',
          //           style: AppTextStyle.interFont(
          //             AppValues.f12,
          //             color: AppColors.hex653B3B,
          //           ),
          //         ),
          //         SizedBox(
          //             width: AppValues.r27,
          //             child: Center(child: AppSvg.orderFilter)),
          //       ],
          //     ),
          //   ),
          //   onTap: () {
          //     showModalBottomSheet(
          //       context: context,
          //       isScrollControlled: true,
          //       backgroundColor: Colors.transparent,
          //       builder: (context) => OrderFilterBottomSheet(),
          //     );
          //   },
          // ),
          // Padding(
          //   padding: EdgeInsets.only(right: 12),
          //   child: Icon(Icons.shopping_cart_outlined, color: Colors.black),
          // )
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      if (controller.productCount.value == 0) {
        return _buildEmptyState();
      }

      return _buildOrderList();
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
              'No Orders Found!',
              style: AppTextStyle.interFont(
                AppValues.f24,
                color: AppColors.textPrimaryColor,
              ),
            ),
            SizedBox(height: AppValues.p11),
            Text(
              'Currently you do not have any orders. when you\norder something. It will appear here',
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
        onPressed: controller.exploreCategories,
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

  Widget _buildOrderList() {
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
            itemCount: 5,
            itemBuilder: (context, index) {
              return GestureDetector(
                child: OrderCard(),
                onTap: () {
                  Get.toNamed(AppRoutes.orderDetails);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
