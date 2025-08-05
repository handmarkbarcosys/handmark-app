import 'package:flutter/material.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.secondaryColour,
      elevation: 0,
      scrolledUnderElevation: 0,
      title: SizedBox(
        height: 30,
        child: Row(
          children: [
            GestureDetector(
              child: AppSvg.homeMenu,
            ),
            SizedBox(
              width: 12,
            ),
            AppSvg.homeScreenLogo,
          ],
        ),
      ),
      titleSpacing: 24,
      actions: [
        SizedBox(
          height: 20,
          width: 20,
          child: GestureDetector(
            child: AppSvg.homeNotification,
          ),
        ),
        SizedBox(
          width: 12,
        ),
        SizedBox(
          height: 30,
          width: 30,
          child: GestureDetector(
            child: AppSvg.homeCart,
          ),
        ),
        SizedBox(
          width: 24,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
