import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/app_pages.dart';
import 'package:handmark_customer_app/app_routes.dart';
import 'package:handmark_customer_app/modules/home/homeView/sections/home_app_bar.dart';
import 'package:handmark_customer_app/modules/product/reviewsList/view/review_list_card.dart';

import '../../../helpers/app_common_app_bar.dart';
import '../../../helpers/helper.dart';
import 'reviews_list_controller.dart';

class ReviewsListView extends GetView<ReviewsListController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonBackButtonAppBar(title: 'Review'),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: AppValues.p24, vertical: AppValues.p25),
            child: Row(
              children: [
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '245 Reviews',
                      style: AppTextStyle.interFont(
                        AppValues.f15,
                        color: AppColors.textPrimaryColor,
                      ),
                    ),
                    const SizedBox(height: AppValues.p3),
                    Row(
                      children: [
                        Text(
                          '4.8',
                          style: AppTextStyle.interFont(
                            AppValues.f14,
                            color: AppColors.text,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Row(
                          children: List.generate(5, (_) {
                            return Icon(Icons.star,
                                color: AppColors.hexF59E0B, size: 18);
                          }),
                        ),
                      ],
                    ),
                  ],
                )),

                //Change Button
                GestureDetector(
                  child: Container(
                    height: AppValues.p32,
                    padding: EdgeInsets.symmetric(horizontal: AppValues.p16),
                    decoration: BoxDecoration(
                      color: AppColors.primaryThemeColor,
                      borderRadius: BorderRadius.circular(AppValues.p5),
                      // border: Border.all(
                      //     color: AppColors.primaryThemeColor, width: 1)
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                              left: AppValues.p12, right: AppValues.p7),
                          child: AppSvg.addReview,
                        ),
                        Text(
                          'Add Review',
                          style: AppTextStyle.interFont(
                            AppValues.f13,
                            color: AppColors.whiteColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  onTap: () {
                    Get.toNamed(AppRoutes.writeReview);
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.vertical,
              physics: const BouncingScrollPhysics(),
              itemCount: 7, //productImages.length, // ✅ dynamic list
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
                  child: ReviewListCard(
                      avatar: AppAssets.manCategory,
                      name: 'Ronald Richards',
                      date: '13 Sep, 2020',
                      rating: 4.8,
                      review:
                          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pellentesque malesuada eget vitae amet...'),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
