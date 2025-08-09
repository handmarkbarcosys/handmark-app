import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:handmark_customer_app/helpers/app_color.dart';

import '../../../../helpers/helper.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppValues.p15),
      // margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(
          horizontal: AppValues.p12, vertical: AppValues.p10),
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
          /// Top Row: Icon, Status & Date
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          Row(
            children: [
              const SizedBox(width: AppValues.p18),
              Image.asset(
                AppAssets.orderReceivedLogo,
                width: AppValues.p28,
                fit: BoxFit.fitWidth,
              ),
              // const Icon(Icons.local_shipping, color: Colors.blue),
              const SizedBox(width: AppValues.p7),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order Received',
                    style: AppTextStyle.interFont(
                      AppValues.f14,
                      color: AppColors.text,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    '21 March 2025',
                    style: AppTextStyle.interFont(
                      AppValues.f10,
                      color: AppColors.hex696969,
                    ),
                  ),
                ],
              ),
              Spacer(),
              const Padding(
                  padding: EdgeInsets.only(right: AppValues.p12),
                  child: Icon(Icons.arrow_forward_ios_rounded, size: 16)),
              //   ],
              // ),
              // const Padding(
              //     padding: EdgeInsets.only(right: AppValues.p12),
              //     child: Icon(Icons.arrow_forward_ios_rounded, size: 16)),
            ],
          ),
          Container(
            padding: EdgeInsets.only(top: AppValues.p10, bottom: AppValues.p10),
            child: Container(
              color: AppColors.neutralGrey200,
              height: 0.5,
            ),
          ),

          // const Divider(height: 24),

          /// Product Info Row
          Row(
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
                              color: AppColors.text,
                              fontWeight: FontWeight.w600),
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
                              color: AppColors.text,
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          // const SizedBox(height: 16),
          Container(
            padding: EdgeInsets.only(top: AppValues.p13, bottom: AppValues.p12),
            child: Container(
              color: AppColors.neutralGrey200,
              height: 0.5,
            ),
          ),

          /// Action Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    side: BorderSide(color: AppColors.hexBDBDBD),
                  ),
                  child: Text(
                    'Cancel',
                    style: AppTextStyle.interFont(
                      AppValues.f14,
                      color: AppColors.text,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppValues.p45),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    side: BorderSide(color: AppColors.hexBDBDBD),
                  ),
                  child: Text(
                    'Track',
                    style: AppTextStyle.interFont(
                      AppValues.f14,
                      color: AppColors.text,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // SizedBox(
          //   height: AppValues.p15,
          // )
        ],
      ),
    );
  }
}
