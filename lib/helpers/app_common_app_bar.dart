import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'helper.dart';

class CommonBackButtonAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;

  const CommonBackButtonAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.secondaryColour,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        padding: EdgeInsets.only(left: AppValues.p20),
        iconSize: AppValues.f36,
        icon: Image.asset(AppAssets.backArrow),
        onPressed: () => Get.back(),
      ),
      title: title.isNotEmpty
          ? Text(
              title,
              style: AppTextStyle.interFont(
                AppValues.f16,
                color: AppColors.textPrimaryColor,
                fontWeight: FontWeight.w600,
              ),
            )
          : null,
      centerTitle: false,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
