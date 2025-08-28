import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';
import '../../../models/category.dart';
import 'category_controller.dart';

class CategoryView extends GetView<CategoryController> {
  const CategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonBackButtonAppBar(title: 'Categories'),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Obx(() => ListView.builder(
              itemCount: controller.categories.length,
              itemBuilder: (context, index) {
                return _buildCategoryTile(controller.categories[index], 0);
              },
            )),
      ),
    );
  }

  Widget _buildCategoryTile(Category category, int level) {
    final hasChildren = category.children.isNotEmpty;
    final isExpanded = controller.isCategoryExpanded(category.id);

    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(left: level * AppValues.p24),
          child: ListTile(
            // leading: hasChildren
            //     ? Icon(
            //         isExpanded ? Icons.expand_less : Icons.expand_more,
            //         color: AppColors.primaryThemeColor,
            //       )
            //     : Icon(
            //         Icons.category,
            //         color: AppColors.primaryThemeColor,
            //       ),
            title: Text(
              category.name,
              style: AppTextStyle.interFont(
                AppValues.f14,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
            trailing: hasChildren
                ? Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: AppColors.primaryThemeColor,
                  )
                : Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: AppColors.primaryThemeColor,
                  ),
            onTap: () => controller.navigateToCategory(category),
          ),
        ),
        if (hasChildren && isExpanded)
          ...category.children.map(
            (child) => _buildCategoryTile(child, level + 1),
          ),
        Divider(
          height: 1,
          color: AppColors.hexBDBDBD.withOpacity(0.2),
          indent: level * 20.0 + 16,
          endIndent: 16,
        ),
      ],
    );
  }
}
