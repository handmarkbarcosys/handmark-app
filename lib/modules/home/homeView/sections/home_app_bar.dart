import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:handmark_customer_app/helpers/helper.dart';
import 'package:handmark_customer_app/app_routes.dart';
import 'side_menu.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onTap;

  const HomeAppBar({Key? key, this.onTap}) : super(key: key);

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
              onTap: onTap,
              // onTap: () {
              //   // Find the nearest Scaffold (which should be the main_tab's Scaffold)
              //   final scaffold = Scaffold.of(context);
              //   if (scaffold.hasDrawer) {
              //     scaffold.openDrawer();
              //   }
              // },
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
            onTap: () => Get.toNamed(AppRoutes.notifications),
            child: AppSvg.homeNotification,
          ),
        ),
        SizedBox(
          width: 12,
        ),
        GestureDetector(
          onTap: () {
            Get.toNamed(AppRoutes.myCart);
          },
          child: SizedBox(
            height: 30,
            width: 30,
            child: GestureDetector(
              child: AppSvg.homeCart,
            ),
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
