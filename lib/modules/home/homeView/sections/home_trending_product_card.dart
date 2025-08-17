import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

import '../../../../app_routes.dart';

class HomeTrendingProductCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String sellingPrice;
  final String originalPrice;
  final String discount;
  final String rating;
  final String reviews;
  final bool isTopSeller;

  const HomeTrendingProductCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.sellingPrice,
    required this.originalPrice,
    required this.discount,
    required this.rating,
    required this.reviews,
    this.isTopSeller = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: SizedBox(
        width: AppValues.p148,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: AppValues.p104,
              width: AppValues.p148,
              decoration: BoxDecoration(
                color: AppColors.hex2E2E2E,
                borderRadius: BorderRadius.circular(AppValues.r5),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Image.asset(
                        'assets/placeholder_image.png', // Replace with your actual asset path
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  // Positioned.fill(
                  //   child: ClipRRect(
                  //     borderRadius: BorderRadius.circular(5),
                  //     child: Image.network(
                  //       imageUrl,
                  //       // height: AppValues.p104,
                  //       // width: AppValues.p148,
                  //       fit: BoxFit.cover,
                  //     ),
                  //   ),
                  // ),
                  if (isTopSeller)
                    Positioned(
                      top: AppValues.p4,
                      left: AppValues.p4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.primaryThemeColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Top Seller',
                          style: AppTextStyle.interFont(
                            10,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.interFont(
                12,
                color: AppColors.neutralGrey700,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '₹$sellingPrice',
                  style: AppTextStyle.interFont(AppValues.f14,
                      color: AppColors.neutralGrey700,
                      fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: AppValues.p4),
                Text(
                  '₹$originalPrice',
                  style: AppTextStyle.interFont(AppValues.f10,
                      color: AppColors.neutralGrey400),
                ),
                const SizedBox(width: AppValues.p4),
                Text(
                  '$discount OFF',
                  style: AppTextStyle.interFont(AppValues.f10,
                      color: AppColors.primaryThemeColor),
                ),
                Spacer(),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                AppSvg.productRatingIcon,

                // Icon(Icons.stars, color: AppColors.primaryThemeColor, size: 16),
                const SizedBox(width: 4),
                Text(
                  rating,
                  style: AppTextStyle.interFont(AppValues.f12,
                      color: AppColors.neutralGrey700),
                ),
                const SizedBox(width: 4),
                Text(
                  ' ($reviews)',
                  style: AppTextStyle.interFont(AppValues.f12,
                      color: AppColors.neutralGrey500),
                ),
              ],
            ),
          ],
        ),
      ),
      onTap: () {
        Get.toNamed(AppRoutes.productDetails);
      },
    );
  }
}
