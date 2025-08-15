import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../helpers/helper.dart';

class AddressAddedSuccessfully extends StatelessWidget {
  final VoidCallback? onContinue;

  const AddressAddedSuccessfully({
    super.key,
    this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          SizedBox(
            height: AppValues.p60,
          ),
          Center(
            child: Image.asset(
              AppAssets.addressAddedSuccessfully,
              width: AppValues.p94,
              fit: BoxFit.fitWidth,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: AppValues.p27),
            child: Text(
              'Address Added\nsuccesfully !',
              style: AppTextStyle.interFont(
                AppValues.f24,
                color: AppColors.textPrimaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
            width: double.infinity,
            height: AppValues.p48,
            child: ElevatedButton(
              onPressed: () {
                Get.back();
                onContinue?.call();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryThemeColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppValues.p8),
                ),
              ),
              child: Text(
                'Continue',
                style: AppTextStyle.interFont(
                  AppValues.f16,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          SizedBox(
            height: AppValues.p20,
          ),
        ],
      ),
    );
  }
}
