import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../helpers/helper.dart';

class SortByBottomSheet extends StatelessWidget {
  final List<String> options = [
    'Price - High to Low',
    'Price - Low to High',
    'Popularity',
    'Discount',
    'Customer Rating',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: AppValues.p16, vertical: AppValues.p24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Sort By',
                style: AppTextStyle.interFont(
                  AppValues.f16,
                  color: AppColors.textPrimaryColor,
                  fontWeight: FontWeight.w600, // bold
                ),
              ),
              GestureDetector(
                onTap: () => Get.back(),
                child: const Icon(Icons.close, color: Colors.black),
              ),
            ],
          ),
          const SizedBox(height: AppValues.p16),

          /// Sort Options
          ...options.map(
            (option) => GestureDetector(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppValues.p12),
                child: Text(
                  option,
                  style: AppTextStyle.interFont(
                    AppValues.f14,
                    color: AppColors.textPrimaryColor,
                  ),
                ),
              ),
              onTap: () {
                Get.back();
              },
            ),
          ),
        ],
      ),
    );
  }
}
