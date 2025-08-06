import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

class HomeBanner extends StatelessWidget {
  HomeBanner({Key? key}) : super(key: key);
  var bannerCount = 5;
  final RxInt currentPage = 0.obs;
  final RxBool isLastPage = false.obs;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 188,
      padding: EdgeInsets.symmetric(horizontal: AppValues.p24),
      // decoration: BoxDecoration(
      //   borderRadius: BorderRadius.circular(AppValues.r8),
      //   color: Colors.brown[100],
      // ),
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppValues.r8),
              child: PageView.builder(
                itemCount: bannerCount,
                onPageChanged: onPageChanged,
                itemBuilder: (context, index) {
                  return Container(
                    // color: AppColors.primaryThemeColor.withOpacity(0.4),
                    decoration: BoxDecoration(
                      color: AppColors.primaryThemeColor.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(AppValues.r8),
                      image: DecorationImage(
                        image: AssetImage(AppAssets.splashBgImage),
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          Container(
            padding: EdgeInsets.symmetric(vertical: AppValues.p9),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                bannerCount,
                (index) => Obx(() => Container(
                      margin: EdgeInsets.symmetric(horizontal: AppValues.p4),
                      width: index == currentPage.value ? 35 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: index == currentPage.value
                            ? AppColors.primaryThemeColor
                            : AppColors.primaryThemeColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(AppValues.r4),
                      ),
                    )),
              ),
            ),
          ),

          // Container(
          //   padding: EdgeInsets.symmetric(vertical: AppValues.p9),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.center,
          //     children: List.generate(5, (index) {
          //       return Container(
          //         width: 8,
          //         height: 8,
          //         margin: EdgeInsets.symmetric(horizontal: AppValues.p4),
          //         decoration: BoxDecoration(
          //           shape: BoxShape.circle,
          //           color: index == 0 ? Colors.brown[400] : Colors.brown[200],
          //         ),
          //       );
          //     }),
          //   ),
          // ),
        ],
      ),
    );
  }

  void onPageChanged(int page) {
    currentPage.value = page;
    updateLastPageStatus();
  }

  void updateLastPageStatus() {
    isLastPage.value = currentPage.value == bannerCount - 1;
  }
}
