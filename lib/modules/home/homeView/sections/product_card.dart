import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:handmark_customer_app/app_routes.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

import '../../../../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool isTopSeller;

  ProductCard({
    super.key,
    required this.product,
    this.isTopSeller = false,
  });

  RxBool likedStatus = false.obs;

  static double getListHeight(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cellWidth =
        ((size.width - ((AppValues.p24 * 2) + AppValues.p25)) / 2);
    final height = cellWidth * 1.05128;
    return height + 100;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cellWidth =
        ((size.width - ((AppValues.p24 * 2) + (AppValues.p25))) / 2);

    final price = product.priceRange.minimumPrice?.regularPrice?.value ?? 0.0;

    return GestureDetector(
      child: SizedBox(
        width: cellWidth,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: cellWidth * 1.05128,
              width: cellWidth,
              decoration: BoxDecoration(
                color: AppColors.hex2E2E2E,
                borderRadius: BorderRadius.circular(AppValues.r5),
              ),
              child: Stack(
                children: [
                  // Positioned.fill(
                  //   child: ClipRRect(
                  //     borderRadius: BorderRadius.circular(5),
                  //     child: Image.asset(
                  //       AppAssets
                  //           .womanCategory, // Replace with your actual asset path
                  //       fit: BoxFit.cover,
                  //     ),
                  //   ),
                  // ),
                  Positioned.fill(
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child:
                            // imageUrl.isNotEmpty
                            //     ?
                            CachedNetworkImage(
                          imageUrl: product.image?.url ?? "",
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: Colors.grey[200],
                            child: Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primaryThemeColor,
                                strokeWidth: 2,
                              ),
                            ),
                          ),
                          // progressIndicatorBuilder:
                          //     (context, url, downloadProgress) =>
                          //         CircularProgressIndicator(
                          //             value: downloadProgress.progress),
                          errorWidget: (context, url, error) {
                            print('Image loading error: $error for URL: $url');
                            return Container(
                              color: Colors.grey[200],
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.image_not_supported,
                                      color: Colors.grey[400], size: 30),
                                  SizedBox(height: 4),
                                  Text('No Image',
                                      style: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 10)),
                                ],
                              ),
                            );
                          },
                        )
                        // : Container(
                        //     color: Colors.grey[200],
                        //     child: Column(
                        //       mainAxisAlignment: MainAxisAlignment.center,
                        //       children: [
                        //         Icon(Icons.image_outlined,
                        //              color: Colors.grey[400], size: 30),
                        //         SizedBox(height: 4),
                        //         Text('No Image',
                        //              style: TextStyle(
                        //                color: Colors.grey[600],
                        //                fontSize: 10
                        //              )),
                        //       ],
                        //     ),
                        //   ),
                        ),
                  ),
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
                  Positioned(
                    top: AppValues.p4,
                    right: AppValues.p12,
                    child: Obx(
                      () => GestureDetector(
                        onTap: () => toggleLike(0),
                        child: Container(
                          height: 24,
                          width: 24,
                          decoration: BoxDecoration(
                            color: Colors.grey.withOpacity(0.2),
                            shape: BoxShape.circle,
                            // border: Border.all(color: Colors.grey.shade300),
                            // boxShadow: [
                            //   BoxShadow(
                            //       blurRadius: 2,
                            //       color: Colors.grey.withOpacity(0.2))
                            // ],
                          ),
                          child: Center(
                            child: Icon(
                              Icons.favorite,
                              size: 16,
                              color:
                                  likedStatus.value ? Colors.red : Colors.white,
                              // shadows: [BoxShadow(blurRadius: 4)],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppValues.p8),
            Text(
              product.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.interFont(
                12,
                color: AppColors.neutralGrey700,
              ),
            ),
            const SizedBox(height: AppValues.p8),
            Row(
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '₹${price.toStringAsFixed(0)}',
                  style: AppTextStyle.interFont(AppValues.f14,
                      color: AppColors.neutralGrey700,
                      fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: AppValues.p4),
                Text(
                  '₹${(price * 1.2).toStringAsFixed(0)}',
                  style: AppTextStyle.interFont(AppValues.f10,
                      color: AppColors.neutralGrey400),
                ),
                const SizedBox(width: AppValues.p4),
                Text(
                  '${'20%'} OFF',
                  style: AppTextStyle.interFont(AppValues.f10,
                      color: AppColors.primaryThemeColor),
                ),
                Spacer(),
              ],
            ),
            const SizedBox(height: AppValues.p8),
            Row(
              children: [
                AppSvg.productRatingIcon,
                // Icon(Icons.stars, color: AppColors.primaryThemeColor, size: 16),
                const SizedBox(width: 4),
                Text(
                  "4.0",
                  style: AppTextStyle.interFont(AppValues.f12,
                      color: AppColors.neutralGrey700),
                ),
                const SizedBox(width: 4),
                Text(
                  ' (${'100'})',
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

  void toggleLike(int index) {
    likedStatus.toggle();
  }
}
