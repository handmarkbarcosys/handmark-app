import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../helpers/helper.dart';

class OrderFilterBottomSheet extends StatelessWidget {
  final List<String> statusType = [
    'Upcoming',
    'Cancelled',
    'Delivered',
  ];

  final List<String> filterTypes = [
    'Last 30 Days',
    'Last Month',
    '6 Months',
    '2024',
  ];

  RxString selectedStatusType = 'Upcoming'.obs;
  RxString selectedFilterType = 'Last 30 Days'.obs;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: AppValues.p34, vertical: AppValues.p24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        child: Column(
          // mainAxisSize: MainAxisSize.min,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: AppValues.p24,
                      child: Center(
                        child: Text(
                          'Filter',
                          style: AppTextStyle.interFont(
                            AppValues.f16,
                            color: AppColors.text,
                            fontWeight: FontWeight.w600, // bold
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: AppValues.p4,
                    ),
                    Text(
                      'Status type',
                      style: AppTextStyle.interFont(
                        AppValues.f14,
                        color: AppColors.hex696969,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: const Icon(Icons.close, color: Colors.black),
                ),
              ],
            ),
            const SizedBox(height: AppValues.p16),

            /// Status type
            ...statusType.map(
              (option) => GestureDetector(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppValues.p12),
                  child: Obx(
                    () => Row(
                      children: [
                        Container(
                          height: 18,
                          width: 18,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: selectedStatusType.value == option
                                  ? AppColors.primaryThemeColor
                                  : AppColors.hex696969,
                              width: selectedStatusType.value == option ? 3 : 2,
                            ),
                            color: Colors.transparent,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          option,
                          style: AppTextStyle.interFont(AppValues.f16,
                              color: AppColors.text,
                              fontWeight: selectedStatusType.value == option
                                  ? FontWeight.w600
                                  : FontWeight.normal),
                        )
                      ],
                    ),
                  ),
                ),
                onTap: () {
                  selectedStatusType.value = option;
                  // Get.back();
                },
              ),
            ),

            Container(
              padding: EdgeInsets.only(top: AppValues.p20, bottom: 0),
              child: Container(
                color: AppColors.neutralGrey200,
                height: 0.5,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: AppValues.p16),
              child: Row(
                children: [
                  Text(
                    'Filter Time',
                    style: AppTextStyle.interFont(AppValues.f14,
                        color: AppColors.hex696969),
                  ),
                  Spacer(),
                ],
              ),
            ),

            /// Filter Types
            ...filterTypes.map(
              (option) => GestureDetector(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppValues.p12),
                  child: Obx(
                    () => Row(
                      children: [
                        Container(
                          height: 18,
                          width: 18,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: selectedFilterType.value == option
                                  ? AppColors.primaryThemeColor
                                  : AppColors.hex696969,
                              width: selectedFilterType.value == option ? 3 : 2,
                            ),
                            color: Colors.transparent,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          option,
                          style: AppTextStyle.interFont(AppValues.f16,
                              color: AppColors.text,
                              fontWeight: selectedFilterType.value == option
                                  ? FontWeight.w600
                                  : FontWeight.normal),
                        )
                      ],
                    ),
                  ),
                ),
                onTap: () {
                  selectedFilterType.value = option;
                  // Get.back();
                },
              ),
            ),
            const SizedBox(height: AppValues.p15),
            SizedBox(
              width: double.infinity,
              height: AppValues.p48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryThemeColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppValues.r10),
                  ),
                ),
                onPressed: () {
                  Get.back();
                },
                child: Text(
                  'Apply Filter',
                  style: AppTextStyle.interFont(16,
                      color: Colors.white, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
