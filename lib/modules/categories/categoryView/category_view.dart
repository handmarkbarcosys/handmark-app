import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';
import 'category_controller.dart';

class CategoryView extends GetView<CategoryController> {
  const CategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: const CommonBackButtonAppBar(title: 'Categories'),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Row(
          children: [
            // Left Panel
            Container(
                width: size.width * 0.2824,
                color: Colors.white,
                child: ListView.builder(
                  itemCount: controller.categories.length,
                  itemBuilder: (context, index) {
                    return Obx(() {
                      final isSelected =
                          index == controller.selectedIndex.value;

                      return GestureDetector(
                        onTap: () => controller.selectedIndex.value = index,
                        child: Container(
                          color: isSelected
                              ? AppColors.hexEDE0D4.withOpacity(0.51)
                              : Colors.transparent,
                          // margin: const EdgeInsets.symmetric(
                          //     vertical: AppValues.p10),
                          child: Column(
                            children: [
                              const SizedBox(height: AppValues.p11),
                              Container(
                                height: AppValues.p46,
                                width: AppValues.p46,
                                decoration: BoxDecoration(
                                    color: AppColors.hexEDE0D4,
                                    borderRadius:
                                        BorderRadius.circular(AppValues.p23),
                                    border: Border.all(
                                        color: isSelected
                                            ? AppColors.hex653B3B
                                            : AppColors.hexEDE0D4,
                                        width: 0.88)),
                                child: Icon(
                                  Icons.category,
                                  color: AppColors.primaryThemeColor,
                                  size: AppValues.p23,
                                ),
                              ),
                              // CircleAvatar(
                              //   radius: AppValues.p23,
                              //   backgroundColor: const Color(0xFFFFF2E4),
                              //   child:
                              //       Icon(Icons.category, color: Colors.black),
                              // ),
                              const SizedBox(height: AppValues.p2),
                              SizedBox(
                                height: AppValues.p20,
                                child: Center(
                                  child: Text(
                                    controller.categories[index],
                                    textAlign: TextAlign.center,
                                    style: AppTextStyle.interFont(
                                      AppValues.f10,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppValues.p9),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: AppValues.p6),
                                child: Container(
                                  height: 1,
                                  color: AppColors.hexBDBDBD.withOpacity(0.2),
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    });
                  },
                )),

            // Right Panel
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Obx(() {
                  final subcategories = controller.currentSubcategories;
                  return GridView.builder(
                    itemCount: subcategories.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 0.75,
                    ),
                    itemBuilder: (context, index) {
                      final item = subcategories[index];
                      return GestureDetector(
                        child: Column(
                          children: [
                            AspectRatio(
                              aspectRatio: 111 / 129,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  item['image']!,
                                  width: double.infinity,
                                  // height: 120,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            // ClipRRect(
                            //   borderRadius: BorderRadius.circular(12),
                            //   child: Image.asset(
                            //     item['image']!,
                            //     width: double.infinity,
                            //     height: 120,
                            //     fit: BoxFit.cover,
                            //   ),
                            // ),
                            const SizedBox(height: 6),
                            Text(
                              item['title']!,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600),
                            )
                          ],
                        ),
                        onTap: () => controller
                            .didTapSubCategory(index), // 👈 pass index
                      );
                    },
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.secondaryColour,
      elevation: 0,
      scrolledUnderElevation: 0,
      // leadingWidth: AppValues.p56,
      leading: IconButton(
        padding: EdgeInsets.only(left: AppValues.p20),
        iconSize: AppValues.f36,
        icon: Image.asset(AppAssets.backArrow),
        onPressed: () => Get.back(),
      ),
      title: Text(
        'Categories',
        style: AppTextStyle.interFont(
          AppValues.f16,
          color: AppColors.textPrimaryColor,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: false,
    );
  }
}
