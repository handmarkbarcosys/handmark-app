import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

import '../../../../app_routes.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      color: AppColors.secondaryColour,
      padding: EdgeInsets.only(
          left: AppValues.p24,
          top: 0,
          right: AppValues.p24,
          bottom: AppValues.p12),
      child: GestureDetector(
        child: Container(
          decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(AppValues.r16))),
          padding: EdgeInsets.symmetric(horizontal: AppValues.p18),
          child: Row(
            children: [
              SizedBox(
                  width: AppValues.p16,
                  height: AppValues.p16,
                  child: Center(child: AppSvg.homeSearch)),
              const SizedBox(
                width: AppValues.p12,
              ),
              Text(
                "Search",
                style: AppTextStyle.interFont(12,
                    color: AppColors.primaryThemeColor),
              ),
              const Spacer(),
              SizedBox(
                  width: AppValues.p16,
                  height: AppValues.p16,
                  child: Center(child: AppSvg.homeSearchSort)),
            ],
          ),
        ),
        onTap: () {
          Get.toNamed(AppRoutes.productSearch, arguments: "");
        },
      ),
      // child: TextField(
      //   decoration: InputDecoration(
      //     hintText: 'Search',
      //     contentPadding: EdgeInsets.symmetric(vertical: 12),
      //     prefixIcon: Padding(
      //       padding: const EdgeInsets.all(12),
      //       child: AppSvg.homeSearch,
      //     ),
      //     suffixIcon: Padding(
      //       padding: const EdgeInsets.all(12),
      //       child: AppSvg.homeSearchSort,
      //     ),
      //     prefixIconConstraints: BoxConstraints(
      //       minWidth: 32,
      //       minHeight: 32,
      //     ),
      //     suffixIconConstraints: BoxConstraints(
      //       minWidth: 32,
      //       minHeight: 32,
      //     ),
      //     border: OutlineInputBorder(
      //       borderRadius: BorderRadius.circular(12),
      //       borderSide: BorderSide.none,
      //     ),
      //     filled: true,
      //     fillColor: Colors.white,
      //   ),
      // ),
    );
  }
}
