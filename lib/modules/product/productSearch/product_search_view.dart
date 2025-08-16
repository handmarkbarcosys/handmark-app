import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/app_text_style.dart';
import '../../../app_routes.dart';
import '../../../helpers/helper.dart';
import '../../home/homeView/sections/product_card.dart';
import 'product_search_controller.dart';
import 'view/sort_by_bottom_sheet.dart';

class ProductSearchView extends GetView<ProductSearchController> {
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
        title: Container(
          height: AppValues.p40,
          child: TextField(
            style: AppTextStyle.interFont(AppValues.f12,
                color: AppColors.primaryThemeColor),
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              prefixIcon: const Icon(Icons.search),
              hintText: 'Mens',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(50),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        // title: Text(
        //   'Product',
        //   style: AppTextStyle.interFont(
        //     AppValues.f16,
        //     color: AppColors.textPrimaryColor,
        //     fontWeight: FontWeight.w600,
        //   ),
        // ),
        centerTitle: false,
        actions: [
          GestureDetector(
            onTap: () {
              Get.toNamed(AppRoutes.myCart);
            },
            child: Padding(
              padding: EdgeInsets.only(right: 12),
              child: Icon(Icons.shopping_cart_outlined, color: Colors.black),
            ),
          )
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: Container(
        color: Colors.white,
        child: SafeArea(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Colors.grey.shade300)),
              color: Colors.white,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppSvg.filterProduct,
                    SizedBox(height: 4),
                    Text(
                      'Filter',
                      style: AppTextStyle.interFont(AppValues.f14,
                          color: AppColors.textPrimaryColor),
                    ),
                  ],
                ),
                GestureDetector(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppSvg.sortProduct,
                      SizedBox(height: 4),
                      Text('Sort By',
                          style: AppTextStyle.interFont(AppValues.f14,
                              color: AppColors.textPrimaryColor,
                              fontWeight: FontWeight.normal)),
                    ],
                  ),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (context) => SortByBottomSheet(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      // if (controller.isLoading.value) {
      //   return Center(
      //     child: CircularProgressIndicator(
      //       color: AppColors.primaryThemeColor,
      //     ),
      //   );
      // }

      if (controller.productCount.value == 0) {
        return _buildEmptyState();
      }

      return _buildProductsList();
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
              AppAssets.searchProductEmpty,
              width: AppValues.p100,
              fit: BoxFit.fitWidth,
            ),
            SizedBox(height: AppValues.p24),
            Text(
              'Sorry, we couldn\'t find any matching result for your Search.',
              style: AppTextStyle.interFont(
                AppValues.f20,
                color: AppColors.black100,
              ),
            ),
            SizedBox(height: AppValues.p24),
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
          'Explore Categories',
          style: AppTextStyle.interFont(
            AppValues.f16,
            color: AppColors.whiteColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildProductsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
              horizontal: AppValues.p22, vertical: AppValues.p15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Search result for “Mens”',
                style: AppTextStyle.interFont(AppValues.f14,
                    color: AppColors.text, fontWeight: FontWeight.w500),
              ),
              Text(
                '15400 Items',
                style: AppTextStyle.interFont(AppValues.f10,
                    color: AppColors.hex653B3B),
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppValues.p24),
            child: GridView.builder(
              itemCount: 6,
              padding: const EdgeInsets.only(bottom: 80),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppValues.p25,
                mainAxisSpacing: AppValues.p25,
                childAspectRatio: 0.6,
              ),
              itemBuilder: (context, index) {
                return ProductCard(
                  imageUrl:
                      "https://m.media-amazon.com/images/I/71oQulSnm3L._AC_UF894,1000_QL80_.jpg",
                  title: "Handicrafts Paradise Rajasthani Marble Mobile ",
                  sellingPrice: "589",
                  originalPrice: "98",
                  discount: "15%",
                  rating: "4.4",
                  reviews: "412",
                  isTopSeller: true,
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
