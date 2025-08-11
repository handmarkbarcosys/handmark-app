import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:handmark_customer_app/helpers/app_color.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

class ProductRatingView extends StatelessWidget {
  const ProductRatingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: AppValues.p16, vertical: AppValues.p18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(5, (_) {
              return Icon(Icons.star, color: AppColors.hexF59E0B, size: 18);
            }),
          ),
          const SizedBox(height: AppValues.p8),
          Text(
            "Amazing!",
            style: AppTextStyle.interFont(
              AppValues.f14,
              color: AppColors.neutralGrey700,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: AppValues.p2),
          Text(
            "An amazing fit. I am somewhere around 6ft and ordered 40 size, It's a perfect fit and quality is worth the price...",
            style: AppTextStyle.interFont(
              AppValues.f12,
              color: AppColors.neutralGrey500,
            ),
          ),
          const SizedBox(height: AppValues.p8),
          SizedBox(
            height: AppValues.p42,
            child: Row(
              children: List.generate(4, (_) {
                return Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppValues.r4),
                    child: Image.asset(
                      AppAssets.productDetailsImage,
                      height: AppValues.p42,
                      width: AppValues.p42,
                      fit: BoxFit.cover,
                    ),
                  ),

                  // child: Image.network(
                  //   'https://via.placeholder.com/60',
                  //   width: 50,
                  //   height: 50,
                  //   fit: BoxFit.cover,
                  // ),
                );
              }),
            ),
          ),
          const SizedBox(height: AppValues.p12),
          Text(
            "David Johnson, 1st Jan 2020",
            style: AppTextStyle.interFont(
              AppValues.f14,
              color: AppColors.neutralGrey500,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
