import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:handmark_customer_app/helpers/app_values.dart';
import 'package:handmark_customer_app/helpers/helper.dart';
import 'package:handmark_customer_app/modules/home/homeView/sections/product_card.dart';

import '../../../../models/product.dart';
import 'home_trending_product_card.dart';

class HomeShopByOccasion extends StatelessWidget {
  HomeShopByOccasion({Key? key}) : super(key: key);

  final RxInt selectedIndex = 0.obs;

  void selectCategory(int index) {
    selectedIndex.value = index;
  }

  @override
  Widget build(BuildContext context) {
    final occasions = [
      {'label': 'Wedding Special'},
      {'label': 'Festive Items'},
      {'label': 'Corporate Gifting'},
      {'label': 'Interior'},
    ];
    return Container(
      color: AppColors.secondaryColour,
      padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: AppValues.p10),
            child: Text('Shop By Occasion',
                style: AppTextStyle.interFont(AppValues.f16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimaryColor)),
          ),
          Container(
            height: AppValues.p25,
            margin: EdgeInsets.only(top: AppValues.p8, bottom: AppValues.p22),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              // padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: occasions.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                // final isSelected = selectedIndex.value == index;
                return Obx(() => GestureDetector(
                      onTap: () => selectCategory(index),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppValues.p6, vertical: AppValues.p4),
                        decoration: BoxDecoration(
                          color: selectedIndex.value == index
                              ? AppColors.primaryThemeColor
                              : Colors.white,
                          borderRadius: BorderRadius.circular(AppValues.r4),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Text(
                          occasions[index]["label"] as String,
                          style: AppTextStyle.interFont(AppValues.f10,
                              fontWeight: FontWeight.w500,
                              color: selectedIndex.value == index
                                  ? AppColors.whiteColor
                                  : AppColors.primaryThemeColor),
                        ),
                      ),
                    ));
              },
            ),
          ),
          SizedBox(
            height: ProductCard.getListHeight(context),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              // padding: EdgeInsets.symmetric(horizontal: AppValues.p16),
              itemCount: occasions.length,
              separatorBuilder: (_, __) => SizedBox(width: AppValues.p25),
              itemBuilder: (context, index) {
                final occasion = occasions[index];

                return ProductCard(
                  product: Product.mockProduct(),
                  // imageUrl:
                  //     "https://m.media-amazon.com/images/I/71oQulSnm3L._AC_UF894,1000_QL80_.jpg",
                  // title: "Handicrafts Paradise Rajasthani Marble Mobile ",
                  // sellingPrice: "589",
                  // originalPrice: "98",
                  // discount: "15%",
                  // rating: "4.4",
                  // reviews: "412",
                  isTopSeller: true,
                );
              },
            ),
          ),
          SizedBox(
            height: AppValues.p19,
          )
        ],
      ),
    );
  }
}
